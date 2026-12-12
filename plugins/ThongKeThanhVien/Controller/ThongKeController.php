<?php
namespace Kanboard\Plugin\ThongKeThanhVien\Controller;

use Kanboard\Controller\BaseController;
use Kanboard\Core\Security\Role;

class ThongKeController extends BaseController
{
    /** Trang thống kê */
    public function index()
    {
        $project = $this->getProject();
        list($rows, $xemTatCa) = $this->layDuLieu($project);

        $tong = array('tong' => 0, 'hoan_thanh' => 0, 'qua_han' => 0);
        foreach ($rows as $r) {
            $tong['tong']       += $r['tong'];
            $tong['hoan_thanh'] += $r['hoan_thanh'];
            $tong['qua_han']    += $r['qua_han'];
        }

        $this->response->html($this->helper->layout->analytic('ThongKeThanhVien:thong_ke/index', array(
            'project'    => $project,
            'rows'       => $rows,
            'tong'       => $tong,
            'chua_giao'  => $xemTatCa ? $this->thongKeModel->countChuaGiao($project['id']) : null,
            'xem_tat_ca' => $xemTatCa,
            'values'     => array(
                'from' => $this->request->getStringParam('from'),
                'to'   => $this->request->getStringParam('to'),
            ),
            'title'      => 'Thống kê tiến độ và hiệu suất thành viên',
        )));
    }

    /** Xuất CSV (dùng Csv core qua Response::csv, có BOM để Excel đọc đúng tiếng Việt) */
    public function export()
    {
        $project = $this->getProject();
        list($rows) = $this->layDuLieu($project);

        $data = array(array(
            'Thành viên', 'Tên đăng nhập', 'Tổng việc', 'Cần làm', 'Đang làm', 'Hoàn thành', 'Quá hạn',
            '% hoàn thành', '% đúng hạn', 'Giờ ước tính', 'Giờ thực tế (task)', 'Giờ bấm giờ (việc con)',
            'Việc con xong', 'Tổng việc con', 'Số lần chuyển cột', 'Chuyển tiến', 'Chuyển lùi',
            'TB giờ ở cột', 'Hiệu suất',
        ));
        foreach ($rows as $r) {
            $data[] = array(
                $r['ten'], $r['username'], $r['tong'], $r['can_lam'], $r['dang_lam'], $r['hoan_thanh'], $r['qua_han'],
                $r['ty_le_hoan_thanh'], $r['hoan_thanh'] > 0 ? $r['ty_le_dung_han'] : '',
                $r['gio_uoc_tinh'], $r['gio_thuc_te'], $r['gio_bam_gio'],
                $r['cv_con_xong'], $r['tong_cv_con'], $r['so_lan_chuyen'], $r['chuyen_tien'], $r['chuyen_lui'],
                $r['tb_gio_o_cot'] === null ? '' : $r['tb_gio_o_cot'], $r['hieu_suat'],
            );
        }

        $this->response->withFileDownload('thong_ke_thanh_vien_du_an_'.$project['id'].'.csv');
        $this->response->csv($data, true);
    }

    /**
     * Kiểm tra quyền & lấy dữ liệu.
     * Admin / app-manager / project-manager: toàn nhóm. Thành viên khác: chỉ dòng của mình.
     */
    private function layDuLieu(array $project)
    {
        $userId = $this->userSession->getId();
        $role = $this->projectUserRoleModel->getUserRole($project['id'], $userId);
        $xemTatCa = $this->userSession->isAdmin()
            || $this->userSession->getRole() === Role::APP_MANAGER
            || $role === Role::PROJECT_MANAGER;

        $from = $this->parseDate($this->request->getStringParam('from'), false);
        $to   = $this->parseDate($this->request->getStringParam('to'), true);

        $rows = $this->thongKeModel->getThongKe($project['id'], $from, $to, $xemTatCa ? null : $userId);
        return array($rows, $xemTatCa);
    }

    private function parseDate($value, $endOfDay)
    {
        if (! preg_match('/^\d{4}-\d{2}-\d{2}$/', $value)) {
            return null;
        }
        $ts = strtotime($value.($endOfDay ? ' 23:59:59' : ' 00:00:00'));
        return $ts === false ? null : $ts;
    }
}
