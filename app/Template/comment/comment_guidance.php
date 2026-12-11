
<div style="
    background-color: #eff6ff;
    border-left: 4px solid #2563eb;
    padding: 12px 16px;
    margin: 10px 0;
    border-radius: 4px;
    color: #1e40af;
">
    <strong>Trao đổi công việc nhóm</strong>

    <p style="margin: 6px 0;">
        Hãy cập nhật tiến độ, trình bày khó khăn
        hoặc đóng góp ý kiến cho công việc.
        Nội dung tối đa 1000 ký tự.
    </p>
</div>

<div class="group-comment-counter" style="
    text-align: right;
    font-size: 13px;
    font-weight: 600;
    margin: 8px 0;
    color: #64748b;
">
    0 / 1000 ký tự
</div>

<script>
(function () {
    const script = document.currentScript;
    const form = script.closest('form');

    if (!form) {
        return;
    }

    const counter = form.querySelector(
        '.group-comment-counter'
    );

    if (!counter) {
        return;
    }

    function updateCounter() {
        const textarea = form.querySelector(
            'textarea[name="comment"]'
        );

        if (!textarea) {
            return;
        }

        const length = Array.from(textarea.value).length;

        counter.textContent =
            length + ' / 1000 ký tự';

        counter.style.color =
            length > 1000 ? '#dc2626' : '#64748b';
    }

    form.addEventListener('input', updateCounter);

    const observer = new MutationObserver(
        updateCounter
    );

    observer.observe(form, {
        childList: true,
        subtree: true
    });

    updateCounter();
})();
</script>
