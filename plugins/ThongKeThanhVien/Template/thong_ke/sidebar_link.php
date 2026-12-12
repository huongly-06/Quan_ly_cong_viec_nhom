<li <?= $this->app->checkMenuSelection('ThongKeController') ?>>
    <?= $this->url->link('Thống kê thành viên', 'ThongKeController', 'index', array('project_id' => $project['id'], 'plugin' => 'ThongKeThanhVien')) ?>
</li>
