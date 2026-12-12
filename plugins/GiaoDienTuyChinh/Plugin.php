<?php
namespace Kanboard\Plugin\GiaoDienTuyChinh;

use Kanboard\Core\Plugin\Base;

class Plugin extends Base
{
    public function initialize()
    {
        $this->hook->on('template:layout:css', array(
            'template' => 'plugins/GiaoDienTuyChinh/Assets/css/custom.css'
        ));
    }

    public function getPluginName()        { return 'GiaoDienTuyChinh'; }
    public function getPluginDescription() { return 'Tùy biến giao diện Đăng nhập và Dashboard'; }
    public function getPluginAuthor()      { return 'Nhóm BTL Mã nguồn mở'; }
    public function getPluginVersion()     { return '1.0.0'; }
    public function getPluginHomepage()    { return 'http://localhost/kanboard'; }
}