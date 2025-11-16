  
        // Toggle submenus and sidebar
        document.addEventListener('DOMContentLoaded', function () {
            const menuItems = document.querySelectorAll('.menu-item');
            const menuToggle = document.getElementById('menuToggle');
            const sidebar = document.getElementById('sidebar');
            const mainWrapper = document.getElementById('mainWrapper');
            const footer = document.getElementById('footer');
            const sidebarOverlay = document.getElementById('sidebarOverlay');

            // Toggle sidebar on mobile
            menuToggle.addEventListener('click', function (e) {
                e.stopPropagation(); // Prevent event from bubbling up
                sidebar.classList.toggle('active');
                sidebarOverlay.classList.toggle('active');
                mainWrapper.classList.toggle('expanded');
                footer.classList.toggle('expanded');
            });

            // Close sidebar when clicking on overlay (mobile only)
            sidebarOverlay.addEventListener('click', function () {
                closeSidebar();
            });

            // Close sidebar when clicking anywhere outside on mobile
            document.addEventListener('click', function (e) {
                // Only close sidebar on mobile devices (screen width <= 992px)
                if (window.innerWidth <= 992) {
                    const isClickInsideSidebar = sidebar.contains(e.target);
                    const isClickOnMenuToggle = menuToggle.contains(e.target);

                    // If sidebar is open and click is outside sidebar and not on menu toggle
                    if (sidebar.classList.contains('active') &&
                        !isClickInsideSidebar &&
                        !isClickOnMenuToggle) {
                        closeSidebar();
                    }
                }
            });

            // Function to close sidebar
            function closeSidebar() {
                sidebar.classList.remove('active');
                sidebarOverlay.classList.remove('active');
                mainWrapper.classList.remove('expanded');
                footer.classList.remove('expanded');
            }

            // Toggle submenus - sidebar stays open when clicking menu items
            menuItems.forEach(item => {
                if (item.id) {
                    item.addEventListener('click', function (e) {
                        e.preventDefault();
                        e.stopPropagation(); // Prevent event from bubbling up

                        const submenuId = this.id.replace('-menu', '-submenu');
                        const submenu = document.getElementById(submenuId);
                        const arrow = this.querySelector('.toggle-arrow');

                        if (submenu) {
                            // Close all other submenus
                            document.querySelectorAll('.submenu').forEach(sm => {
                                if (sm.id !== submenuId) {
                                    sm.classList.remove('show');
                                }
                            });

                            // Reset all arrows
                            document.querySelectorAll('.toggle-arrow').forEach(a => {
                                if (a !== arrow) {
                                    a.classList.remove('rotated');
                                }
                            });

                            // Toggle current submenu
                            submenu.classList.toggle('show');
                            arrow.classList.toggle('rotated');
                        }
                    });
                }
            });

            // Set active state for menu items - sidebar stays open
            const menuLinks = document.querySelectorAll('.menu-item, .submenu-item');
            menuLinks.forEach(link => {
                link.addEventListener('click', function (e) {
                    // Only prevent default for links that have submenus
                    if (this.classList.contains('menu-item') && this.id) {
                        e.preventDefault();
                    }

                    menuLinks.forEach(l => l.classList.remove('active'));
                    this.classList.add('active');

                    // On mobile, sidebar stays open when clicking menu items
                    // Only close sidebar if clicking on a submenu item on mobile
                    if (window.innerWidth <= 992 && this.classList.contains('submenu-item')) {
                        closeSidebar();
                    }
                });
            });

            // Close sidebar when window is resized above 992px
            window.addEventListener('resize', function () {
                if (window.innerWidth > 992) {
                    closeSidebar();
                }
            });

            // Prevent clicks inside sidebar from closing it
            sidebar.addEventListener('click', function (e) {
                e.stopPropagation();
            });
        });
    