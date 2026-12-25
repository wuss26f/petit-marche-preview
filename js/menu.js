'use strict';
(() => {
  const dialog = document.querySelector('.menu-viewer');
  if (!dialog || typeof dialog.showModal !== 'function') return;
  const pane = dialog.querySelector('.menu-pan');
  const image = pane.querySelector('img');
  const close = document.querySelector('#menu-close');
  const level = document.querySelector('#zoom-level');
  let opener, zoom = 1;
  const render = () => {
    image.style.width = `${Math.max(1, pane.clientWidth) * zoom}px`;
    level.value = `${Math.round(zoom * 100)}%`;
    dialog.querySelector('[data-zoom="out"]').disabled = zoom <= 1;
    dialog.querySelector('[data-zoom="in"]').disabled = zoom >= 4;
  };
  const change = action => {
    zoom = action === 'reset' ? 1 : Math.min(4, Math.max(1, zoom + (action === 'in' ? .5 : -.5)));
    render();
    if (action === 'reset') pane.scrollTo(0, 0);
  };
  document.querySelectorAll('[data-menu-page]').forEach(link => link.addEventListener('click', event => {
    if (event.button !== 0 || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    opener = link;
    image.src = link.href;
    image.alt = link.querySelector('img').alt;
    document.querySelector('#viewer-title').textContent = `Menu page ${link.dataset.menuPage} of 3`;
    zoom = 1;
    dialog.showModal();
    document.body.classList.add('menu-open');
    render();
    pane.scrollTo(0, 0);
    close.focus();
  }));
  dialog.querySelectorAll('[data-zoom]').forEach(button => button.addEventListener('click', () => change(button.dataset.zoom)));
  dialog.addEventListener('keydown', event => {
    if (event.key === '+' || event.key === '=') { event.preventDefault(); change('in'); }
    if (event.key === '-') { event.preventDefault(); change('out'); }
  });
  close.addEventListener('click', () => dialog.close());
  dialog.addEventListener('close', () => {
    document.body.classList.remove('menu-open');
    image.removeAttribute('src');
    opener?.focus({preventScroll: true});
  });
  window.addEventListener('resize', () => { if (dialog.open) render(); });
})();
