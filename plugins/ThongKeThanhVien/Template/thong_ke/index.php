<div class="page-header">
    <h2><?= $this->text->e($title) ?></h2>
    <ul>
        <li>
            <?= $this->url->link('Xuất CSV', 'ThongKeController', 'export', array(
                'project_id' => $project['id'], 'plugin' => 'ThongKeThanhVien',
                'from' => $values['from'], 'to' => $values['to'],
            )) ?>
        </li>
    </ul>
</div>

<form method="get" action="<?= $this->url->dir() ?>" class="form-inline">
    <input type="hidden" name="controller" value="ThongKeController">
    <input type="hidden" name="action" value="index">
    <input type="hidden" name="plugin" value="ThongKeThanhVien">
    <input type="hidden" name="project_id" value="<?= $project['id'] ?>">
    Từ ngày <input type="date" name="from" value="<?= $this->text->e($values['from']) ?>">
    đến <input type="date" name="to" value="<?= $this->text->e($values['to']) ?>">
    <button type="submit" class="btn btn-blue">Lọc</button>
</form>

<?php if (empty($rows)): ?>
    <p class="alert">Chưa có thành viên hoặc dữ liệu để thống kê trong dự án này.</p>
<?php else: ?>
    <p>
        Tổng việc đã giao: <strong><?= $tong['tong'] ?></strong> —
        hoàn thành: <strong><?= $tong['hoan_thanh'] ?></strong> —
        quá hạn: <strong><?= $tong['qua_han'] ?></strong>
        <?php if ($chua_giao !== null): ?> — chưa giao: <strong><?= $chua_giao ?></strong><?php endif ?>
        <?php if (! $xem_tat_ca): ?><br><em>Bạn chỉ xem được số liệu của chính mình.</em><?php endif ?>
    </p>

    <table class="table-striped table-scrolling">
        <tr>
            <th>Thành viên</th>
            <th>Tổng</th>
            <th>Cần làm</th>
            <th>Đang làm</th>
            <th>Hoàn thành</th>
            <th>Quá hạn</th>
            <th>Tiến độ</th>
            <th>% đúng hạn</th>
            <th>Giờ TT / ƯT (task)</th>
            <th>Giờ bấm giờ</th>
            <th>Việc con</th>
            <th>Chuyển cột (tiến/lùi)</th>
            <th>TB giờ ở cột</th>
            <th>Hiệu suất</th>
        </tr>
        <?php foreach ($rows as $r): ?>
        <tr>
            <td><?= $this->text->e($r['ten']) ?></td>
            <td><?= $r['tong'] ?></td>
            <td><?= $r['can_lam'] ?></td>
            <td><?= $r['dang_lam'] ?></td>
            <td><?= $r['hoan_thanh'] ?></td>
            <td><?= $r['qua_han'] ?></td>
            <td>
                <progress value="<?= $r['ty_le_hoan_thanh'] ?>" max="100"></progress>
                <?= $r['ty_le_hoan_thanh'] ?>%
            </td>
            <td><?= $r['hoan_thanh'] > 0 ? $r['ty_le_dung_han'].'%' : '—' ?></td>
            <td>
                <?= $r['gio_thuc_te'] ?> / <?= $r['gio_uoc_tinh'] ?>
                <?= $r['ty_le_gio'] !== null ? '('.$r['ty_le_gio'].'%)' : '' ?>
            </td>
            <td><?= $r['gio_bam_gio'] ?></td>
            <td>
                <?= $r['cv_con_xong'] ?>/<?= $r['tong_cv_con'] ?>
                <?= $r['ty_le_cv_con'] !== null ? '('.$r['ty_le_cv_con'].'%)' : '' ?>
            </td>
            <td><?= $r['so_lan_chuyen'] ?> (<?= $r['chuyen_tien'] ?>/<?= $r['chuyen_lui'] ?>)</td>
            <td><?= $r['tb_gio_o_cot'] !== null ? $r['tb_gio_o_cot'] : '—' ?></td>
            <td><strong><?= $r['hieu_suat'] ?></strong></td>
        </tr>
        <?php endforeach ?>
    </table>

    <p class="form-help">
        Hoàn thành = việc đã đóng hoặc ở cột cuối. Quá hạn = chưa hoàn thành và đã qua hạn.
        Hiệu suất = 60% × % hoàn thành + 40% × % đúng hạn (trên số việc đã hoàn thành).
        Bộ lọc ngày: việc theo ngày tạo, chuyển cột theo ngày chuyển, giờ bấm giờ theo ngày bắt đầu.
    </p>
<?php endif ?>
