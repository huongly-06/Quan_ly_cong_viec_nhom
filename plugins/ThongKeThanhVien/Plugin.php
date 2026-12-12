<?php
namespace Kanboard\Plugin\ThongKeThanhVien;

use Kanboard\Core\Plugin\Base;
use Kanboard\Core\Security\Role;

class Plugin extends Base
{
    public function initialize()
    {
        // Thành viên dự án trở lên được vào; Controller tự giới hạn phạm vi dữ liệu theo vai trò
        $this->projectAccessMap->add('ThongKeController', '*', Role::PROJECT_MEMBER);

        $this->route->addRoute('/project/:project_id/thong-ke-thanh-vien', 'ThongKeController', 'index', 'ThongKeThanhVien');
        $this->route->addRoute('/project/:project_id/thong-ke-thanh-vien/export', 'ThongKeController', 'export', 'ThongKeThanhVien');

        $this->template->hook->attach('template:project:sidebar', 'ThongKeThanhVien:thong_ke/sidebar_link');
        $this->template->hook->attach('template:analytic:sidebar', 'ThongKeThanhVien:thong_ke/sidebar_link');
    }

    public function getClasses()
    {
        return array(
            'Plugin\ThongKeThanhVien\Model' => array('ThongKeModel'),
        );
    }

    public function getPluginName()        { return 'ThongKeThanhVien'; }
    public function getPluginDescription() { return 'Thống kê tiến độ và hiệu suất từng thành viên trong dự án'; }
    public function getPluginAuthor()      { return 'Nhóm BTL Mã nguồn mở'; }
    public function getPluginVersion()     { return '1.1.0'; }
    public function getPluginHomepage()    { return 'http://localhost/kanboard'; }
    public function getCompatibleVersion() { return '>=1.2.0'; }
}
