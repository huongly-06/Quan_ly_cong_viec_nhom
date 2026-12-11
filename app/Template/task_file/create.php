<div class="page-header">
    <h2><?= t('Attach a document') ?></h2>
</div>


<div style="
    background-color: #eff6ff;
    border-left: 4px solid #2563eb;
    padding: 12px 16px;
    margin-bottom: 15px;
    border-radius: 4px;
    color: #1e40af;
">
    <strong>Quy định tệp đính kèm</strong>

    <ul style="margin: 8px 0;">
        <li>Dung lượng tối đa: 10 MB/tệp.</li>
        <li>
            Định dạng hỗ trợ: PDF, Word, Excel,
            PowerPoint, JPG, PNG, TXT, ZIP.
        </li>
        <li>Không chấp nhận tệp rỗng.</li>
        <li>Chỉ tải lên tài liệu liên quan đến công việc.</li>
    </ul>
</div>


<?= $this->app->component('file-upload', array(
    'csrf'              => $this->app->getToken()->getReusableCSRFToken(),
    'maxSize'           => $max_size,
    'url'               => $this->url->to('TaskFileController', 'save', array('task_id' => $task['id'])),
    'labelDropzone'     => t('Drag and drop your files here'),
    'labelOr'           => t('or'),
    'labelChooseFiles'  => t('choose files'),
    'labelOversize'     => $max_size > 0 ? t('The maximum allowed file size is %sB.', $this->text->bytes($max_size)) : null,
    'labelSuccess'      => t('All files have been uploaded successfully.'),
    'labelCloseSuccess' => t('Close this window'),
    'labelUploadError'  => t('Unable to upload this file.'),
)) ?>

<?= $this->modal->submitButtons(array(
   'submitLabel' => t('Upload files'),
   'disabled'    => true,
)) ?>
