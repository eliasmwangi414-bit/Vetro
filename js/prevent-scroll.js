// Prevent page scroll jump when opening sidebar - IMMEDIATE lock
(function () {
    let scrollPosition = 0;
    const html = document.documentElement;

    // Prevent default behavior for # links inside offcanvas
    document.addEventListener('click', function (e) {
        const target = e.target.closest('.offcanvas a[href="#"]');
        if (target) {
            e.preventDefault();
            e.stopPropagation();
            return false;
        }
    }, true); // Use capture phase

    // Lock scroll IMMEDIATELY when sidebar button is clicked
    document.addEventListener('click', function (e) {
        const trigger = e.target.closest('[data-bs-toggle="offcanvas"]');
        if (trigger) {
            // Save current scroll position IMMEDIATELY
            scrollPosition = window.pageYOffset || document.documentElement.scrollTop;

            // Lock the body position IMMEDIATELY
            document.body.style.position = 'fixed';
            document.body.style.top = `-${scrollPosition}px`;
            document.body.style.width = '100%';
            document.body.style.overflowY = 'scroll';
        }
    }, true); // Use capture phase to run before Bootstrap

    // Handle offcanvas close to restore scroll
    document.addEventListener('DOMContentLoaded', function () {
        const offcanvasElement = document.querySelector('.offcanvas');

        if (!offcanvasElement) return;

        // When offcanvas starts hiding
        offcanvasElement.addEventListener('hide.bs.offcanvas', function () {
            // Temporarily disable smooth scrolling
            const originalScrollBehavior = html.style.scrollBehavior;
            html.style.scrollBehavior = 'auto';

            // Remove the position fixed styling
            document.body.style.position = '';
            document.body.style.top = '';
            document.body.style.width = '';
            document.body.style.overflowY = '';

            // Restore scroll position instantly (no animation)
            window.scrollTo(0, scrollPosition);

            // Restore scroll behavior after a brief delay
            setTimeout(function () {
                html.style.scrollBehavior = originalScrollBehavior;
            }, 1);
        });
    });
})();
