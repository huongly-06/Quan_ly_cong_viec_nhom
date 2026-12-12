<?php
namespace Kanboard\Plugin\ThongKeThanhVien\Model;

use Kanboard\Core\Base;
use Kanboard\Model\SubtaskModel;
use PDO;

/**
 * Thống kê tiến độ & hiệu suất theo thành viên của một dự án (M1–M12 theo thiết kế Bước 1).
 * tasks.owner_id, subtasks.user_id là quan hệ logic (không có khóa ngoại vật lý).
 * Bộ lọc thời gian: task theo date_creation; chuyển cột theo transitions.date; bấm giờ theo start.
 */
class ThongKeModel extends Base
{
    const TRONG_SO_HOAN_THANH = 0.6; // M12
    const TRONG_SO_DUNG_HAN   = 0.4;

    public function getThongKe($project_id, $from = null, $to = null, $only_user_id = null)
    {
        $project_id = (int) $project_id;
        $tasks   = $this->thongKeTask($project_id, $from, $to);
        $subs    = $this->thongKeViecCon($project_id);
        $times   = $this->thongKeBamGio($project_id, $from, $to);
        $moves   = $this->thongKeChuyenCot($project_id, $from, $to);

        $sql = 'SELECT u.id, u.username, u.name, phu.role
                FROM project_has_users phu
                INNER JOIN users u ON u.id = phu.user_id
                WHERE phu.project_id = ?';
        $params = array($project_id);
        if ($only_user_id) {
            $sql .= ' AND u.id = ?';
            $params[] = (int) $only_user_id;
        }
        $sql .= ' ORDER BY u.name, u.username';

        $result = array();
        foreach ($this->fetchAll($sql, $params) as $u) {
            $id = (int) $u['id'];
            $t = isset($tasks[$id]) ? $tasks[$id] : array();
            $s = isset($subs[$id]) ? $subs[$id] : array();
            $m = isset($moves[$id]) ? $moves[$id] : array();

            $tong    = (int) ($t['tong'] ?? 0);
            $xong    = (int) ($t['hoan_thanh'] ?? 0);
            $dungHan = (int) ($t['dung_han'] ?? 0);
            $uocTinh = (float) ($t['gio_uoc_tinh'] ?? 0);
            $thucTe  = (float) ($t['gio_thuc_te'] ?? 0);
            $tongCvCon = (int) ($s['tong_cv_con'] ?? 0);
            $cvConXong = (int) ($s['cv_con_xong'] ?? 0);

            $tyLeHT = $tong > 0 ? round($xong * 100 / $tong, 1) : 0.0;
            $tyLeDH = $xong > 0 ? round($dungHan * 100 / $xong, 1) : 0.0;

            $result[] = array(
                'user_id'          => $id,
                'ten'              => ($u['name'] !== null && $u['name'] !== '') ? $u['name'] : $u['username'],
                'username'         => $u['username'],
                'vai_tro'          => $u['role'],
                'tong'             => $tong,                                  // M1
                'can_lam'          => (int) ($t['can_lam'] ?? 0),             // M2
                'dang_lam'         => (int) ($t['dang_lam'] ?? 0),            // M2
                'hoan_thanh'       => $xong,                                  // M3
                'ty_le_hoan_thanh' => $tyLeHT,                                // M4
                'qua_han'          => (int) ($t['qua_han'] ?? 0),             // M5
                'ty_le_dung_han'   => $tyLeDH,                                // M6
                'gio_uoc_tinh'     => $uocTinh,                               // M7
                'gio_thuc_te'      => $thucTe,                                // M7
                'ty_le_gio'        => $uocTinh > 0 ? round($thucTe * 100 / $uocTinh, 1) : null,
                'gio_bam_gio'      => round((float) ($times[$id] ?? 0), 2),   // M8
                'tong_cv_con'      => $tongCvCon,
                'cv_con_xong'      => $cvConXong,
                'ty_le_cv_con'     => $tongCvCon > 0 ? round($cvConXong * 100 / $tongCvCon, 1) : null, // M9
                'so_lan_chuyen'    => (int) ($m['tong'] ?? 0),                // M10
                'chuyen_tien'      => (int) ($m['tien'] ?? 0),
                'chuyen_lui'       => (int) ($m['lui'] ?? 0),
                'tb_gio_o_cot'     => isset($m['tb_giay']) && $m['tb_giay'] !== null
                                        ? round($m['tb_giay'] / 3600, 2) : null, // M11 (transitions.time_spent: giây)
                'hieu_suat'        => $tong > 0
                                        ? round(self::TRONG_SO_HOAN_THANH * $tyLeHT + self::TRONG_SO_DUNG_HAN * $tyLeDH, 1)
                                        : 0.0,                                // M12
            );
        }

        usort($result, function ($a, $b) { return $b['hieu_suat'] <=> $a['hieu_suat']; });
        return $result;
    }

    /** Số công việc chưa giao (owner_id = 0) */
    public function countChuaGiao($project_id)
    {
        return (int) $this->db->table('tasks')->eq('project_id', (int) $project_id)->eq('owner_id', 0)->count();
    }

    /** Người dùng có phải thành viên trực tiếp của dự án không */
    public function laThanhVien($project_id, $user_id)
    {
        return $this->db->table('project_has_users')->eq('project_id', (int) $project_id)->eq('user_id', (int) $user_id)->exists();
    }

    // ---------------------------------------------------------------- M1–M7
    private function thongKeTask($project_id, $from, $to)
    {
        // Hoàn thành = đã đóng HOẶC ở cột cuối; ngày hoàn thành = date_completed, nếu trống thì date_moved
        $done = '(t.is_active = 0 OR c.position = cm.max_pos)';
        $doneDate = 'COALESCE(NULLIF(t.date_completed, 0), t.date_moved)';

        $sql = "SELECT t.owner_id AS user_id,
                COUNT(*) AS tong,
                SUM(CASE WHEN $done THEN 1 ELSE 0 END) AS hoan_thanh,
                SUM(CASE WHEN $done AND (t.date_due IS NULL OR t.date_due = 0 OR $doneDate IS NULL OR $doneDate <= t.date_due) THEN 1 ELSE 0 END) AS dung_han,
                SUM(CASE WHEN NOT $done AND t.date_due > 0 AND t.date_due < ? THEN 1 ELSE 0 END) AS qua_han,
                SUM(CASE WHEN NOT $done AND c.position = cm.min_pos THEN 1 ELSE 0 END) AS can_lam,
                SUM(CASE WHEN NOT $done AND c.position > cm.min_pos THEN 1 ELSE 0 END) AS dang_lam,
                COALESCE(SUM(t.time_spent), 0) AS gio_thuc_te,
                COALESCE(SUM(t.time_estimated), 0) AS gio_uoc_tinh
            FROM tasks t
            INNER JOIN columns c ON c.id = t.column_id
            INNER JOIN (SELECT project_id, MAX(position) AS max_pos, MIN(position) AS min_pos
                        FROM columns GROUP BY project_id) cm ON cm.project_id = t.project_id
            WHERE t.project_id = ? AND t.owner_id > 0";
        $params = array(time(), $project_id);
        if ($from) { $sql .= ' AND t.date_creation >= ?'; $params[] = (int) $from; }
        if ($to)   { $sql .= ' AND t.date_creation <= ?'; $params[] = (int) $to; }
        $sql .= ' GROUP BY t.owner_id';

        return $this->indexByUser($this->fetchAll($sql, $params));
    }

    // ---------------------------------------------------------------- M9
    private function thongKeViecCon($project_id)
    {
        $sql = 'SELECT s.user_id, COUNT(*) AS tong_cv_con,
                       SUM(CASE WHEN s.status = ? THEN 1 ELSE 0 END) AS cv_con_xong
                FROM subtasks s
                INNER JOIN tasks t ON t.id = s.task_id
                WHERE t.project_id = ? AND s.user_id > 0
                GROUP BY s.user_id';
        return $this->indexByUser($this->fetchAll($sql, array(SubtaskModel::STATUS_DONE, $project_id)));
    }

    // ---------------------------------------------------------------- M8
    private function thongKeBamGio($project_id, $from, $to)
    {
        $sql = 'SELECT stt.user_id, COALESCE(SUM(stt.time_spent), 0) AS gio
                FROM subtask_time_tracking stt
                INNER JOIN subtasks s ON s.id = stt.subtask_id
                INNER JOIN tasks t ON t.id = s.task_id
                WHERE t.project_id = ?';
        $params = array($project_id);
        if ($from) { $sql .= ' AND stt.start >= ?'; $params[] = (int) $from; }
        if ($to)   { $sql .= ' AND stt.start <= ?'; $params[] = (int) $to; }
        $sql .= ' GROUP BY stt.user_id';

        $out = array();
        foreach ($this->fetchAll($sql, $params) as $row) {
            $out[(int) $row['user_id']] = (float) $row['gio'];
        }
        return $out;
    }

    // ---------------------------------------------------------------- M10, M11
    private function thongKeChuyenCot($project_id, $from, $to)
    {
        $sql = 'SELECT tr.user_id, COUNT(*) AS tong,
                       SUM(CASE WHEN dst.position > src.position THEN 1 ELSE 0 END) AS tien,
                       SUM(CASE WHEN dst.position < src.position THEN 1 ELSE 0 END) AS lui,
                       AVG(tr.time_spent) AS tb_giay
                FROM transitions tr
                INNER JOIN columns src ON src.id = tr.src_column_id
                INNER JOIN columns dst ON dst.id = tr.dst_column_id
                WHERE tr.project_id = ?';
        $params = array($project_id);
        if ($from) { $sql .= ' AND tr.date >= ?'; $params[] = (int) $from; }
        if ($to)   { $sql .= ' AND tr.date <= ?'; $params[] = (int) $to; }
        $sql .= ' GROUP BY tr.user_id';
        return $this->indexByUser($this->fetchAll($sql, $params));
    }

    // ---------------------------------------------------------------- tiện ích
    private function fetchAll($sql, array $params)
    {
        $stmt = $this->db->execute($sql, $params);
        return $stmt ? $stmt->fetchAll(PDO::FETCH_ASSOC) : array();
    }

    private function indexByUser(array $rows)
    {
        $out = array();
        foreach ($rows as $row) {
            $out[(int) $row['user_id']] = $row;
        }
        return $out;
    }
}
