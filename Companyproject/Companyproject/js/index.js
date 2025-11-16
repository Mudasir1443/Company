
        // Simple button interactions
    document.addEventListener('DOMContentLoaded', function () {
            // Chart period buttons
            const chartActionBtns = document.querySelectorAll('.chart-action-btn');
            chartActionBtns.forEach(btn => {
        btn.addEventListener('click', function () {
            chartActionBtns.forEach(b => b.classList.remove('active'));
            this.classList.add('active');
        });
            });

            // Quick action cards navigation is handled by href attributes
        });
