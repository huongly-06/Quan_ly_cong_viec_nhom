<?php if (! empty($subtasks)): ?>

    <!-- BEGIN: Thong ke tien do cong viec con -->
    <?php
    $subtaskTotal = count($subtasks);

    $subtaskTodo = 0;
    $subtaskInProgress = 0;
    $subtaskDone = 0;

    foreach ($subtasks as $item) {

        $status = (int) $item['status'];

        if ($status === 0) {
            $subtaskTodo++;

        } elseif ($status === 1) {
            $subtaskInProgress++;

        } elseif ($status === 2) {
            $subtaskDone++;
        }
    }

    $subtaskPercent = $subtaskTotal > 0
        ? round($subtaskDone / $subtaskTotal * 100)
        : 0;

    $subtaskRemaining = $subtaskTotal - $subtaskDone;
    ?>

    <div style="
        border: 1px solid #dbeafe;
        border-radius: 6px;
        background-color: #f8fafc;
        padding: 16px;
        margin: 12px 0;
    ">

        <strong style="font-size: 16px; color: #1e293b;">
            Tiến độ công việc con
        </strong>

        <div style="
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin: 12px 0;
            color: #334155;
        ">
            <span>
                Tổng số:
                <strong><?= $subtaskTotal ?></strong>
            </span>

            <span style="color: #64748b;">
                Cần làm:
                <strong><?= $subtaskTodo ?></strong>
            </span>

            <span style="color: #2563eb;">
                Đang làm:
                <strong><?= $subtaskInProgress ?></strong>
            </span>

            <span style="color: #15803d;">
                Hoàn thành:
                <strong><?= $subtaskDone ?></strong>
            </span>
        </div>

        <div style="
            display: flex;
            justify-content: space-between;
            color: #334155;
            margin-bottom: 6px;
        ">
            <span>Mức độ hoàn thành</span>

            <strong><?= $subtaskPercent ?>%</strong>
        </div>

        <div style="
            background-color: #e2e8f0;
            height: 12px;
            border-radius: 6px;
            overflow: hidden;
        ">
            <div style="
                background-color: #16a34a;
                height: 100%;
                width: <?= $subtaskPercent ?>%;
                border-radius: 6px;
            "></div>
        </div>

        <?php if ($subtaskRemaining > 0): ?>

            <p style="
                color: #a16207;
                background-color: #fefce8;
                padding: 8px;
                border-radius: 4px;
                margin-top: 12px;
            ">
                <i class="fa fa-exclamation-triangle"></i>

                Còn <?= $subtaskRemaining ?>
                công việc con chưa hoàn thành.
            </p>

        <?php else: ?>

            <p style="
                color: #15803d;
                background-color: #f0fdf4;
                padding: 8px;
                border-radius: 4px;
                margin-top: 12px;
            ">
                <i class="fa fa-check-circle"></i>

                Tất cả công việc con đã hoàn thành.
            </p>

        <?php endif ?>

    </div>
    <!-- END: Thong ke tien do cong viec con -->

    <table
        class="subtasks-table table-striped table-scrolling"
        data-save-position-url="<?= $this->url->href('SubtaskController', 'movePosition', array('task_id' => $task['id'])) ?>"
    >
    <thead>
        <tr>
            <th><?= t('Title') ?></th>
            <th class="column-10"><?= t('Assignee') ?></th>
            <?= $this->hook->render('template:subtask:table:header:before-timetracking') ?>
            <th class="column-30"><?= t('Time tracking') ?></th>
        </tr>
    </thead>
    <tbody>
        <?php foreach ($subtasks as $subtask): ?>
        <tr data-subtask-id="<?= $subtask['id'] ?>">
            <td>
              <div class="subtask-table-td">
                <?php if ($editable): ?>
                      <i class="fa fa-arrows-alt draggable-row-handle" title="<?= t('Change subtask position') ?>" role="button" aria-label="<?= t('Change subtask position') ?>"></i>&nbsp;
                      <?= $this->render('subtask/menu', array(
                          'task' => $task,
                          'subtask' => $subtask,
                      )) ?>
                    <?= $this->subtask->renderToggleStatus($task, $subtask, 'table') ?>
                <?php else: ?>
                    <?= $this->subtask->renderTitle($subtask) ?>
                <?php endif ?>
              </div>
            </td>
            <td>
                <?php if (! empty($subtask['username'])): ?>
                    <?= $this->text->e($subtask['name'] ?: $subtask['username']) ?>
                <?php endif ?>
            </td>
            <?= $this->hook->render('template:subtask:table:rows', array('subtask' => $subtask)) ?>
            <td>
                <?= $this->render('subtask/timer', array(
                    'task'    => $task,
                    'subtask' => $subtask,
                )) ?>
            </td>
        </tr>
        <?php endforeach ?>
    </tbody>
    </table>
<?php endif ?>
