const wrapper = document.getElementById('textui-wrapper');
const pill = document.getElementById('textui-pill');
const keyEl = document.getElementById('textui-key');
const textEl = document.getElementById('textui-text');

window.addEventListener('message', (event) => {
    const data = event.data;
    if (!data || !data.action) return;

    if (data.action === 'show') {
        if (data.accent) {
            document.documentElement.style.setProperty('--accent', data.accent);
        }
        if (data.position) {
            wrapper.className = 'pos-' + data.position;
        }
        keyEl.textContent = data.key || 'E';
        textEl.textContent = data.text || '';
        pill.classList.remove('hidden');
    } else if (data.action === 'hide') {
        pill.classList.add('hidden');
    } else if (data.action === 'pulse') {
        pill.classList.remove('pulse');
        void pill.offsetWidth;
        pill.classList.add('pulse');
    }
});
