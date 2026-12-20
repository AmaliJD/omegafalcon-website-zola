document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll(".code-window code").forEach((block) => {
        hljs.highlightElement(block);
    });
});