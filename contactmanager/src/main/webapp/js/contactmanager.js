document.addEventListener('DOMContentLoaded', function () {
  var deleteForm = document.querySelector('[data-confirm-delete]');

  if (deleteForm) {
    deleteForm.addEventListener('submit', function (event) {
      var message = deleteForm.getAttribute('data-confirm-delete');

      if (!window.confirm(message)) {
        event.preventDefault();
      }
    });
  }
});
