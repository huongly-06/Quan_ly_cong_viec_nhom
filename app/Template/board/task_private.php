<div class="
        task-board
        <?= $task['is_draggable'] ? 'draggable-item ' : '' ?>
        <?= $task['is_active'] == 1 ? 'task-board-status-open '.($task['date_modification'] > (time() - $board_highlight_period) ? 'task-board-recent' : '') : 'task-board-status-closed' ?>
        color-<?= $this->text->e($task['color_id']) ?>"
     data-task-id="<?= $task['id'] ?>"
     data-column-id="<?= $task['column_id'] ?>"
     data-swimlane-id="<?= $task['swimlane_id'] ?>"
     data-position="<?= $task['position'] ?>"
     data-owner-id="<?= $task['owner_id'] ?>"
     data-category-id="<?= $task['category_id'] ?>"
     data-due-date="<?= $task['date_due'] ?>"
     data-task-url="<?= $this->url->href('TaskViewController', 'show', array('task_id' => $task['id'])) ?>">

    <div class="task-board-sort-handle" style="display: none;"><i class="fa fa-arrows-alt"></i></div>

    <?php if ($this->board->isCollapsed($task['project_id'])): ?>
        <div class="task-board-collapsed">
            <div class="task-board-saving-icon" style="display: none;"><i class="fa fa-spinner fa-pulse"></i></div>
            <?php if ($this->user->hasProjectAccess('TaskModificationController', 'edit', $task['project_id'])): ?>
                <?= $this->render('task/dropdown', array('task' => $task, 'redirect' => 'board')) ?>
                <?php if ($this->projectRole->canUpdateTask($task)): ?>
                    <?= $this->modal->large('edit', '', 'TaskModificationController', 'edit', array('task_id' => $task['id'])) ?>
                <?php endif ?>
            <?php else: ?>
                <strong><?= '#'.$task['id'] ?></strong>
            <?php endif ?>

            <?php if (! empty($task['assignee_username'])): ?>
                <span title="<?= $this->text->e($task['assignee_name'] ?: $task['assignee_username']) ?>">
                    <?= $this->text->e($this->user->getInitials($task['assignee_name'] ?: $task['assignee_username'])) ?>
                </span> -
            <?php endif ?>
            <?= $this->url->link($this->text->e($task['title']), 'TaskViewController', 'show', array('task_id' => $task['id']), false, '', $this->text->e($task['title'])) ?>
        </div>
    <?php else: ?>
        <div class="task-board-expanded">
            <div class="task-board-saving-icon" style="display: none;"><i class="fa fa-spinner fa-pulse fa-2x"></i></div>
            <div class="task-board-header">
                <?php if ($this->user->hasProjectAccess('TaskModificationController', 'edit', $task['project_id'])): ?>
                    <?= $this->render('task/dropdown', array('task' => $task, 'redirect' => 'board')) ?>
                    <?php if ($this->projectRole->canUpdateTask($task)): ?>
                        <?= $this->modal->large('edit', '', 'TaskModificationController', 'edit', array('task_id' => $task['id'])) ?>
                    <?php endif ?>
                <?php else: ?>
                    <strong><?= '#'.$task['id'] ?></strong>
                <?php endif ?>

                <?php if (! empty($task['owner_id'])): ?>
                    <span class="task-board-assignee">
                        <?= $this->text->e($task['assignee_name'] ?: $task['assignee_username']) ?>
                    </span>
                <?php endif ?>

                <?= $this->render('board/task_avatar', array('task' => $task)) ?>
            </div>

            <?= $this->hook->render('template:board:private:task:before-title', array('task' => $task)) ?>
            <div class="task-board-title">
                <?= $this->url->link($this->text->e($task['title']), 'TaskViewController', 'show', array('task_id' => $task['id'])) ?>
            </div>

            <!-- BEGIN: Canh bao deadline tren bang Kanban -->
            <?php
            $dueDate = (int) ($task['date_due'] ?? 0);
            $remainingTime = $dueDate - time();

            if ((int) $task['is_active'] === 0) {
                $deadlineText = 'Đã đóng công việc';
                $deadlineColor = '#1d4ed8';
                $deadlineBg = '#eff6ff';
                $deadlineIcon = 'fa-check-circle';

            } elseif ($dueDate <= 0) {
                $deadlineText = 'Chưa có hạn hoàn thành';
                $deadlineColor = '#475569';
                $deadlineBg = '#f1f5f9';
                $deadlineIcon = 'fa-calendar';

            } elseif ($remainingTime < 0) {
                $days = max(1, ceil(abs($remainingTime) / 86400));
                $deadlineText = 'Quá hạn ' . $days . ' ngày';
                $deadlineColor = '#b91c1c';
                $deadlineBg = '#fef2f2';
                $deadlineIcon = 'fa-exclamation-circle';

            } elseif ($remainingTime <= 3 * 86400) {
                $days = ceil($remainingTime / 86400);
                $deadlineText = 'Sắp đến hạn: ' . $days . ' ngày';
                $deadlineColor = '#a16207';
                $deadlineBg = '#fefce8';
                $deadlineIcon = 'fa-clock-o';

            } else {
                $days = ceil($remainingTime / 86400);
                $deadlineText = 'Còn ' . $days . ' ngày';
                $deadlineColor = '#15803d';
                $deadlineBg = '#f0fdf4';
                $deadlineIcon = 'fa-check-circle';
            }
            ?>

            <div style="
                margin: 6px 0;
                padding: 5px 8px;
                font-size: 12px;
                font-weight: 600;
                border-radius: 4px;
                border-left: 3px solid <?= $deadlineColor ?>;
                background-color: <?= $deadlineBg ?>;
                color: <?= $deadlineColor ?>;
            ">
                <i class="fa <?= $deadlineIcon ?>" aria-hidden="true"></i>
                <?= $this->text->e($deadlineText) ?>
            </div>
            <!-- END: Canh bao deadline tren bang Kanban -->

            <?= $this->hook->render('template:board:private:task:after-title', array('task' => $task)) ?>

            <?= $this->render('board/task_footer', array(
                'task' => $task,
                'not_editable' => $not_editable,
                'project' => $project,
            )) ?>
        </div>
    <?php endif ?>
</div>
