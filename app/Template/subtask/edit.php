<div class="page-header">
    <h2><?= t('Edit a sub-task') ?></h2>
</div>


<!-- BEGIN: Huong dan cong viec con -->
<div style="
    background-color: #eff6ff;
    border-left: 4px solid #2563eb;
    padding: 12px 16px;
    margin: 12px 0;
    border-radius: 4px;
    color: #1e40af;
">
    <strong>Phân chia công việc nhóm</strong>

    <p style="margin: 6px 0;">
        Chia công việc chính thành các nhiệm vụ nhỏ
        để dễ dàng phân công và theo dõi tiến độ.
    </p>

    <ul style="margin: 6px 0;">
        <li>Bắt buộc chọn người thực hiện.</li>
        <li>Thời gian ước tính không được âm.</li>
        <li>Cập nhật trạng thái khi hoàn thành.</li>
    </ul>
</div>
<!-- END: Huong dan cong viec con -->


<form method="post" action="<?= $this->url->href('SubtaskController', 'update', array('task_id' => $task['id'], 'subtask_id' => $subtask['id'])) ?>" autocomplete="off">
    <?= $this->form->csrf() ?>

    <?= $this->subtask->renderTitleField($values, $errors, array('autofocus')) ?>
    <?= $this->subtask->renderAssigneeField($users_list, $values, $errors) ?>
    <?= $this->subtask->renderTimeEstimatedField($values, $errors) ?>
    <?= $this->subtask->renderTimeSpentField($values, $errors) ?>

    <?= $this->hook->render('template:subtask:form:edit', array('values' => $values, 'errors' => $errors)) ?>

    <?= $this->modal->submitButtons() ?>
</form>
