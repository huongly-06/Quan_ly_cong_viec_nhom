<?php

namespace Kanboard\Model;

/**
 * Task File Model
 *
 * @package  Kanboard\Model
 * @author   Frederic Guillot
 */
class TaskFileModel extends FileModel
{
    /**
     * Table name
     *
     * @var string
     */
    const TABLE = 'task_has_files';

    /**
     * Events
     *
     * @var string
     */
    const EVENT_CREATE = 'task.file.create';
    const EVENT_DESTROY = 'task.file.destroy';


    // BEGIN: Quy dinh tep dinh kem cong viec

    const MAX_ATTACHMENT_SIZE = 10 * 1024 * 1024;

    const ALLOWED_EXTENSIONS = array(
        'pdf',
        'doc', 'docx',
        'xls', 'xlsx',
        'ppt', 'pptx',
        'jpg', 'jpeg', 'png',
        'txt', 'zip'
    );

    /**
     * Kiem tra danh sach tep truoc khi tai len.
     */
    public function validateAttachments(array $files)
    {
        if (empty($files['name']) || empty($files['error'])) {
            return 'Vui lòng chọn tệp đính kèm.';
        }

        foreach ($files['name'] as $key => $name) {
            $error = $files['error'][$key] ?? UPLOAD_ERR_NO_FILE;
            $size = (int) ($files['size'][$key] ?? 0);
            $tmpName = $files['tmp_name'][$key] ?? '';

            if ($error !== UPLOAD_ERR_OK) {
                return 'Tệp tải lên bị lỗi hoặc vượt giới hạn máy chủ.';
            }

            if ($size <= 0 || !is_uploaded_file($tmpName)) {
                return 'Tệp đính kèm không hợp lệ hoặc không có nội dung.';
            }

            if ($size > self::MAX_ATTACHMENT_SIZE) {
                return 'Dung lượng mỗi tệp không được vượt quá 10 MB.';
            }

            $extension = strtolower(
                pathinfo($name, PATHINFO_EXTENSION)
            );

            if (!in_array(
                $extension,
                self::ALLOWED_EXTENSIONS,
                true
            )) {
                return 'Định dạng tệp không được hỗ trợ.';
            }
        }

        return null;
    }

    /**
     * Ap dung kiem tra truoc khi luu danh sach tep.
     */
    public function uploadFiles($id, array $files)
    {
        if ($this->validateAttachments($files) !== null) {
            return false;
        }

        return parent::uploadFiles($id, $files);
    }

    // END: Quy dinh tep dinh kem cong viec


    /**
     * Get the table
     *
     * @abstract
     * @access protected
     * @return string
     */
    protected function getTable()
    {
        return self::TABLE;
    }

    /**
     * Define the foreign key
     *
     * @abstract
     * @access protected
     * @return string
     */
    protected function getForeignKey()
    {
        return 'task_id';
    }

    /**
     * Define the path prefix
     *
     * @abstract
     * @access protected
     * @return string
     */
    protected function getPathPrefix()
    {
        return 'tasks';
    }

    /**
     * Get projectId from fileId
     *
     * @access public
     * @param  integer $file_id
     * @return integer
     */
    public function getProjectId($file_id)
    {
        return $this->db
            ->table(self::TABLE)
            ->eq(self::TABLE.'.id', $file_id)
            ->join(TaskModel::TABLE, 'id', 'task_id')
            ->findOneColumn(TaskModel::TABLE . '.project_id') ?: 0;
    }

    /**
     * Handle screenshot upload
     *
     * @access public
     * @param  integer  $task_id      Task id
     * @param  string   $blob         Base64 encoded image
     * @return bool|integer
     */
    public function uploadScreenshot($task_id, $blob)
    {
        $original_filename = e('Screenshot taken %s', $this->helper->dt->datetime(time())).'.png';
        return $this->uploadContent($task_id, $original_filename, $blob);
    }

    /**
     * Fire file creation event
     *
     * @access protected
     * @param  integer $file_id
     */
    protected function fireCreationEvent($file_id)
    {
        $this->queueManager->push($this->taskFileEventJob->withParams($file_id, self::EVENT_CREATE));
    }

    /**
     * Fire file destruction event
     *
     * @access protected
     * @param  integer $file_id
     */
    protected function fireDestructionEvent($file_id)
    {
        $this->queueManager->push($this->taskFileEventJob->withParams($file_id, self::EVENT_DESTROY));
    }
}
