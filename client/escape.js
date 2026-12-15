// Makes text safe to put inside HTML, so it is shown as text and never run.
// Use it for every value that comes from the database or from a form.
function escapeHtml(value) {
  const entities = {
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#39;",
  };

  return String(value ?? "").replace(/[&<>"']/g, function (char) {
    return entities[char];
  });
}
