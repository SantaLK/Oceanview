<% String sm=(String)session.getAttribute("successMessage"); String em=(String)session.getAttribute("errorMessage");
    session.removeAttribute("successMessage"); session.removeAttribute("errorMessage"); %>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/notifications.css">
    <div class="toast-container">
        <% if (sm !=null) { %>
            <div class="toast toast-success" id="sT">
                <div class="toast-content">
                    <div class="toast-message">
                        <%= sm %>
                    </div>
                </div>
                <button class="toast-close" onclick="this.parentElement.remove()">x</button>
            </div>
            <% } %>
                <% if (em !=null) { %>
                    <div class="toast toast-error" id="eT">
                        <div class="toast-content">
                            <div class="toast-message">
                                <%= em %>
                            </div>
                        </div>
                        <button class="toast-close" onclick="this.parentElement.remove()">x</button>
                    </div>
                    <% } %>
    </div>
    <script>
        (function () {
            const list = document.querySelectorAll('.toast');
            list.forEach((t, i) => {
                setTimeout(() => t.classList.add('show'), i * 200);
                setTimeout(() => t.remove(), 5000 + (i * 200));
            });
        })();
    </script>