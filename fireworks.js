(() => {
  const zone = "Africa/Douala";
  const canvas = document.createElement("canvas");
  canvas.className = "tph-fireworks-canvas";
  canvas.setAttribute("aria-hidden", "true");
  document.body.appendChild(canvas);
  const ctx = canvas.getContext("2d");
  const banner = document.querySelector(".newyear-banner");
  const headline = document.querySelector("#newyear-message");
  const english = document.querySelector("#newyear-message-en");
  const messages = [
    ["Bonne et heureuse année 2027 ! Que cette nouvelle année soit remplie de paix, de courage, de progrès et de belles réalisations.", "Happy New Year 2027! May this year bring peace, courage, progress and meaningful achievements."],
    ["Ose apprendre. Ose construire. Ose réussir.", "Dare to learn. Dare to build. Dare to succeed."],
    ["Tes ambitions méritent tes efforts. Chaque compétence acquise te rapproche de ton avenir.", "Your ambitions deserve your effort. Every skill you gain brings you closer to your future."],
    ["Réseaux, systèmes, programmation, cybersécurité, automatisation et robotique : construisons l'avenir, pas à pas.", "Networking, systems, programming, cybersecurity, automation and robotics: let's build the future, step by step."],
    ["Aujourd'hui, apprendre à connecter des ordinateurs. Demain, construire des machines.", "Today, learn to connect computers. Tomorrow, build machines."],
    ["Que Dieu accompagne chacun dans ses apprentissages, ses projets et ses efforts.", "May God guide everyone in their learning, projects and efforts."],
    ["Merci de faire partie de cette aventure. Continuons à apprendre et à progresser ensemble !", "Thank you for being part of this journey. Let's keep learning and growing together!"]
  ];
  const dateParts = () => {
    const parts = new Intl.DateTimeFormat("en-CA", {
      timeZone: zone, year: "numeric", month: "2-digit", day: "2-digit",
      hour: "2-digit", minute: "2-digit", hourCycle: "h23"
    }).formatToParts(new Date());
    return Object.fromEntries(parts.map(part => [part.type, part.value]));
  };
  const getMode = () => {
    const p = dateParts();
    if (p.year === "2026" && p.month === "12" && p.day === "31") return "eve";
    if (p.year === "2027" && p.month === "01" && p.day === "01") return "newyear";
    return "off";
  };
  let mode = getMode(), messageIndex = 0, messageTimer = null;
  let width = 0, height = 0, dpr = 1, particles = [], rockets = [], lastLaunch = 0, frame = 0, raf = null;
  const palette = ["#ffe08a", "#ffd166", "#ffffff", "#73d2ff", "#ff7aa2", "#9bffcb", "#c7a6ff"];
  const motionReduced = matchMedia("(prefers-reduced-motion: reduce)").matches;

  function showMessage() {
    if (!headline || !english) return;
    const item = messages[messageIndex++ % messages.length];
    headline.textContent = item[0];
    english.textContent = item[1];
  }
  function setMode(nextMode) {
    if (nextMode === mode) return;
    mode = nextMode;
    particles = [];
    rockets = [];
    if (banner) banner.hidden = mode === "off";
    if (mode !== "off") {
      showMessage();
      if (!motionReduced && raf === null) raf = requestAnimationFrame(animate);
    } else if (raf !== null) {
      cancelAnimationFrame(raf);
      raf = null;
      ctx.clearRect(0, 0, width, height);
    }
    if (messageTimer) clearInterval(messageTimer);
    messageTimer = mode === "off" ? null : setInterval(showMessage, mode === "newyear" ? 12000 : 18000);
  }

  function resize() {
    dpr = Math.min(devicePixelRatio || 1, 2);
    width = innerWidth;
    height = innerHeight;
    canvas.width = width * dpr;
    canvas.height = height * dpr;
    canvas.style.width = width + "px";
    canvas.style.height = height + "px";
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  }
  function burst(x, y, power = 1) {
    const count = (mode === "newyear" ? 105 : 65) * power;
    const color = palette[Math.floor(Math.random() * palette.length)];
    for (let i = 0; i < count; i++) {
      const a = Math.random() * Math.PI * 2, speed = (Math.random() * 5 + 1.3) * power;
      particles.push({ x, y, vx: Math.cos(a) * speed, vy: Math.sin(a) * speed,
        life: 65 + Math.random() * 35, max: 100, color, size: Math.random() * 2.5 + 1 });
    }
  }
  function launch() {
    const x = width * (0.08 + Math.random() * 0.84), target = height * (0.12 + Math.random() * 0.48);
    rockets.push({ x, y: height + 8, ty: target, vx: (Math.random() - 0.5) * 2,
      vy: -(8 + Math.random() * 3), color: palette[Math.floor(Math.random() * palette.length)] });
  }
  function animate(t) {
    raf = null;
    if (mode === "off" || motionReduced) return;
    frame++;
    ctx.clearRect(0, 0, width, height);
    ctx.fillStyle = "rgba(5,12,28,.13)";
    ctx.fillRect(0, 0, width, height);
    if (t - lastLaunch > (mode === "newyear" ? 420 : 1100)) { launch(); lastLaunch = t; }
    rockets = rockets.filter(r => r.y > r.ty);
    for (const r of rockets) {
      r.x += r.vx; r.y += r.vy; r.vy += 0.035;
      ctx.fillStyle = r.color; ctx.beginPath(); ctx.arc(r.x, r.y, 2.4, 0, Math.PI * 2); ctx.fill();
      ctx.fillStyle = "rgba(255,255,255,.5)"; ctx.fillRect(r.x - 1, r.y + 5, 2, 15);
      if (r.y <= r.ty) { burst(r.x, r.y, mode === "newyear" ? 1.25 : 1); r.y = -20; }
    }
    particles = particles.filter(p => p.life > 0);
    for (const p of particles) {
      p.x += p.vx; p.y += p.vy; p.vy += 0.045; p.vx *= 0.986; p.life--;
      ctx.globalAlpha = Math.max(0, p.life / p.max);
      ctx.fillStyle = p.color; ctx.beginPath(); ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2); ctx.fill();
    }
    ctx.globalAlpha = 1;
    if (mode === "newyear" && frame % 180 === 0) burst(width * (0.15 + Math.random() * 0.7), height * (0.12 + Math.random() * 0.42), 1.5);
    raf = requestAnimationFrame(animate);
  }

  resize();
  addEventListener("resize", resize, { passive: true });
  if (banner) banner.hidden = mode === "off";
  if (mode !== "off") {
    showMessage();
    if (!motionReduced) raf = requestAnimationFrame(animate);
    messageTimer = setInterval(showMessage, mode === "newyear" ? 12000 : 18000);
  }
  // Recheck Douala time so a page opened before midnight switches to the New Year show at 00:00.
  setInterval(() => setMode(getMode()), 1000);
})();