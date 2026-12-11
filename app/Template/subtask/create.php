<div class="page-header">
    <h2><?= t('Add a sub-task') ?></h2>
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


<?php if (isset($values['subtasks_added']) && $values['subtasks_added'] > 0): ?>
    <p class="alert alert-success">
    <?php if ($values['subtasks_added'] == 1): ?>
        <?= t('Subtask added successfully.') ?>
    <?php else: ?>
        <?= t('%d subtasks added successfully.', $values['subtasks_added']) ?>
    <?php endif ?>
    </p>
<?php endif ?>

<form method="post" action="<?= $this->url->href('SubtaskController', 'save', array('task_id' => $task['id'])) ?>" autocomplete="off">
    <?= $this->form->csrf() ?>

    <?= $this->subtask->renderBulkTitleField($values, $errors, array('autofocus')) ?>
    <?= $this->subtask->renderAssigneeField($users_list, $values, $errors) ?>
    <?= $this->subtask->renderTimeEstimatedField($values, $errors) ?>

    <?= $this->hook->render('template:subtask:form:create', array('values' => $values, 'errors' => $errors)) ?>

    <?= $this->form->checkbox('another_subtask', t('Create another sub-task'), 1, isset($values['another_subtask']) && $values['another_subtask'] == 1) ?>

    <?= $this->modal->submitButtons() ?>
</form>
