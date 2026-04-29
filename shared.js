// Sunny Side — shared interactive bits
(function () {
  // Image fallback
  const FALLBACKS = [
    'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?w=900&auto=format&fit=crop&q=85',
    'https://images.unsplash.com/photo-1570939274717-7eda259b50ed?w=900&auto=format&fit=crop&q=85',
    'https://images.unsplash.com/photo-1543248939-4296e1fbe7bf?w=900&auto=format&fit=crop&q=85',
    'https://images.unsplash.com/photo-1527838832700-5059252407fa?w=900&auto=format&fit=crop&q=85',
    'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=900&auto=format&fit=crop&q=85'
  ];
  document.querySelectorAll('img').forEach((img, i) => {
    img.addEventListener('error', function handler() {
      this.removeEventListener('error', handler);
      this.src = FALLBACKS[i % FALLBACKS.length];
    });
  });

  // Search tabs
  document.querySelectorAll('.search-tab').forEach(tab => {
    tab.addEventListener('click', () => {
      document.querySelectorAll('.search-tab').forEach(t => t.classList.remove('active'));
      tab.classList.add('active');
    });
  });

  // Heart toggle
  document.querySelectorAll('.fav').forEach(btn => {
    btn.addEventListener('click', e => {
      e.preventDefault();
      e.stopPropagation();
      btn.classList.toggle('active');
    });
  });

  // Filter pills (listing pages)
  document.querySelectorAll('.filter-pills').forEach(group => {
    group.querySelectorAll('.filter-pill').forEach(pill => {
      pill.addEventListener('click', () => {
        group.querySelectorAll('.filter-pill').forEach(p => p.classList.remove('active'));
        pill.classList.add('active');
      });
    });
  });
})();
