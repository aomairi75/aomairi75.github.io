// Long reads: a Copy button on each code block, and the contents link for the section in view.
for (const pre of document.querySelectorAll('.guide__body pre')) {
  const btn = document.createElement('button');
  btn.type = 'button';
  btn.className = 'copy-btn';
  btn.textContent = 'Copy';
  btn.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText(pre.innerText.replace(/\n$/, ''));
      btn.textContent = 'Copied';
    } catch {
      btn.textContent = 'Select and copy';
    }
    setTimeout(() => { btn.textContent = 'Copy'; }, 1800);
  });
  // Jekyll wraps highlighted blocks in div.highlighter-rouge; a plain <pre> gets a wrapper of its own
  let box = pre.closest('.highlighter-rouge');
  if (!box) { box = document.createElement('div'); pre.before(box); box.append(pre); }
  box.classList.add('code-box');
  box.append(btn);
}

const links = [...document.querySelectorAll('.guide__side .guide__toc a')];
const byId = new Map(links.map((a) => [decodeURIComponent(a.hash.slice(1)), a]));
const heads = [...document.querySelectorAll('.guide__body h2[id]')];
let queued = false;
function mark() {
  queued = false;
  // the last heading above a line a third of the way down the screen is the current section
  const current = heads.filter((h) => h.getBoundingClientRect().top < window.innerHeight / 3).pop() || heads[0];
  links.forEach((a) => a.classList.toggle('is-active', a === byId.get(current.id)));
}
if (links.length && heads.length) {
  addEventListener('scroll', () => { if (!queued) { queued = true; requestAnimationFrame(mark); } }, { passive: true });
  mark();
}
