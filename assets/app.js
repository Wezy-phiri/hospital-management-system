document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('[data-modal]').forEach(button => button.addEventListener('click', () => document.getElementById(button.dataset.modal).classList.add('show')));
  document.querySelectorAll('.modal').forEach(modal => {
    modal.addEventListener('click', e => { if (e.target === modal) modal.classList.remove('show'); });
    modal.querySelector('.close').addEventListener('click', () => modal.classList.remove('show'));
  });
  document.querySelectorAll('[data-search]').forEach(input => input.addEventListener('input', () => {
    document.querySelectorAll(input.dataset.search + ' tbody tr').forEach(row => row.hidden = !row.innerText.toLowerCase().includes(input.value.toLowerCase()));
  }));
});
