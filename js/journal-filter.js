(() => {
  const filter = document.getElementById('journal-filter');
  const status = document.getElementById('journal-filter-status');
  const entries = [...document.querySelectorAll('[data-journal-topic]')];
  const buttons = [...filter.querySelectorAll('button[data-topic]')];

  filter.addEventListener('click', event => {
    const chosen = event.target.closest('button[data-topic]');
    if (!chosen) return;
    const topic = chosen.dataset.topic;
    const visibleEntries = entries.filter(entry => {
      const show = topic === 'all' || entry.dataset.journalTopic === topic;
      entry.hidden = !show;
      return show;
    });
    buttons.forEach(button => button.setAttribute('aria-pressed', String(button === chosen)));
    status.textContent = document.documentElement.lang === 'en'
      ? `Showing ${visibleEntries.length} journal entries`
      : `저널 ${visibleEntries.length}편 표시`;
  });

  filter.hidden = false;

  // --- Journal sorting (asc / desc / popular) ---
  // NOTE: no real view-count data exists, so "popular" (data-popular) is an
  // editorial order based on topic interest, not measured traffic.
  const sortBar = document.getElementById('journal-sort');
  const grid = document.querySelector('.journal-grid');
  if (sortBar && grid) {
    const sortButtons = [...sortBar.querySelectorAll('button[data-sort]')];
    const applySort = mode => {
      const cards = [...grid.querySelectorAll('.journal-card')];
      const key = mode === 'popular' ? 'popular' : 'number';
      cards.sort((a, b) => mode === 'desc'
        ? Number(b.dataset[key]) - Number(a.dataset[key])
        : Number(a.dataset[key]) - Number(b.dataset[key]));
      cards.forEach(card => grid.appendChild(card));
      sortButtons.forEach(b => b.setAttribute('aria-pressed', String(b.dataset.sort === mode)));
      try { localStorage.setItem('journal-sort', mode); } catch (e) { /* private mode */ }
    };
    sortBar.addEventListener('click', event => {
      const chosen = event.target.closest('button[data-sort]');
      if (chosen) applySort(chosen.dataset.sort);
    });
    let saved = 'asc';
    try { saved = localStorage.getItem('journal-sort') || 'asc'; } catch (e) { /* ignore */ }
    if (!['asc', 'desc', 'popular'].includes(saved)) saved = 'asc';
    applySort(saved);
    sortBar.hidden = false;
  }
})();
