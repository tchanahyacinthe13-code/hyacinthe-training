const menuButton = document.querySelector(".menu-toggle");
const mainNav = document.querySelector("#main-nav");

if (menuButton && mainNav) {
  menuButton.addEventListener("click", () => {
    const isOpen = menuButton.getAttribute("aria-expanded") === "true";
    menuButton.setAttribute("aria-expanded", String(!isOpen));
    menuButton.setAttribute("aria-label", isOpen ? "Ouvrir le menu" : "Fermer le menu");
    mainNav.classList.toggle("is-open", !isOpen);
  });

  mainNav.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", () => {
      mainNav.classList.remove("is-open");
      menuButton.setAttribute("aria-expanded", "false");
      menuButton.setAttribute("aria-label", "Ouvrir le menu");
    });
  });
}

const yearElement = document.querySelector("#current-year");
if (yearElement) {
  yearElement.textContent = new Date().getFullYear();
}

/* Recherche globale des contenus publics de la plateforme */
(() => {
  const header = document.querySelector(".site-header");
  const main = document.querySelector("main");
  if (!header && !main) return;

  const section = document.createElement("section");
  section.className = "site-search";
  section.setAttribute("aria-label", "Recherche dans Hyacinthe TPH Training");
  section.innerHTML = `
    <div class="site-search-inner">
      <div class="site-search-heading">
        <span class="site-search-kicker">EXPLORER LA PLATEFORME</span>
        <h2>Que souhaites-tu apprendre aujourd’hui ?</h2>
        <p>Retrouve rapidement un cours, une certification, une notion ou un exercice.</p>
      </div>
      <form class="site-search-form" role="search">
        <label class="visually-hidden" for="platform-search-input">Rechercher dans les cours et ressources</label>
        <input id="platform-search-input" type="search" placeholder="Ex. : VLAN, adresse IP, multimètre, CCNA…" autocomplete="off">
        <button type="submit">Rechercher</button>
      </form>
      <div class="site-search-suggestions" role="listbox" aria-label="Suggestions de pages" hidden></div>
      <p class="site-search-hint">Saisis un mot pour voir les pages proposées, puis clique sur celle qui t’intéresse.</p>
      <div class="site-search-results" aria-live="polite" hidden></div>
    </div>`;

  if (header) header.insertAdjacentElement("afterend", section);
  else main.insertAdjacentElement("beforebegin", section);

  const form = section.querySelector(".site-search-form");
  const input = section.querySelector("#platform-search-input");
  const results = section.querySelector(".site-search-results");
  const suggestions = section.querySelector(".site-search-suggestions");
  let pages = null;
  let loading = false;

  const normalize = value => String(value || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLocaleLowerCase("fr").replace(/[^a-z0-9+#.]+/g, " ").trim();
  const escapeText = value => String(value || "").replace(/\\s+/g, " ").trim();

  async function loadIndex() {
    if (pages) return pages;
    if (loading) {
      while (loading) await new Promise(resolve => setTimeout(resolve, 60));
      return pages || [];
    }
    loading = true;
    try {
      const response = await fetch("search-index.json", { cache: "no-cache" });
      if (!response.ok) throw new Error("Index indisponible");
      const data = await response.json();
      pages = Array.isArray(data.pages) ? data.pages : [];
    } catch (error) {
      results.hidden = false;
      results.textContent = "La recherche est momentanément indisponible. Réessaie dans un instant.";
      pages = [];
    } finally {
      loading = false;
    }
    return pages;
  }

  function showSuggestions(matches) {
    suggestions.replaceChildren();
    suggestions.hidden = !matches.length;
    matches.slice(0, 6).forEach(item => {
      const link = document.createElement("a");
      link.className = "search-suggestion";
      link.href = item.url;
      link.setAttribute("role", "option");
      const title = document.createElement("strong");
      title.textContent = item.title || item.url;
      const description = document.createElement("span");
      description.textContent = escapeText(item.description || item.text || "").slice(0, 115);
      link.append(title, description);
      suggestions.appendChild(link);
    });
  }

  function showResults(matches, terms) {
    results.replaceChildren();
    results.hidden = false;
    if (!matches.length) {
      const empty = document.createElement("p");
      empty.className = "search-empty";
      empty.textContent = "Aucun résultat trouvé. Essaie un terme plus court ou une autre formulation.";
      results.appendChild(empty);
      return;
    }

    const count = document.createElement("p");
    count.className = "search-result-count";
    count.textContent = matches.length + (matches.length > 1 ? " résultats trouvés" : " résultat trouvé");
    results.appendChild(count);

    const list = document.createElement("div");
    list.className = "search-result-list";
    matches.forEach(item => {
      const link = document.createElement("a");
      link.className = "search-result-item";
      link.href = item.url;
      const title = document.createElement("strong");
      title.textContent = item.title || item.url;
      const description = document.createElement("span");
      const source = escapeText(item.description || item.text || "");
      const normalizedSource = normalize(source);
      const firstTerm = terms.find(term => normalizedSource.includes(term));
      let excerpt = source.slice(0, 190);
      if (firstTerm) {
        const position = normalizedSource.indexOf(firstTerm);
        const start = Math.max(0, position - 65);
        excerpt = (start ? "… " : "") + source.slice(start, start + 190) + (start + 190 < source.length ? "…" : "");
      }
      description.textContent = excerpt;
      const category = document.createElement("small");
      category.textContent = item.url;
      link.append(title, description, category);
      list.appendChild(link);
    });
    results.appendChild(list);
  }

  async function search(query, preview = false) {
    const terms = normalize(query).split(" ").filter(term => term.length > 0);
    if (!terms.length) {
      results.hidden = true;
      results.replaceChildren();
      suggestions.hidden = true;
      suggestions.replaceChildren();
      return;
    }
    if (preview) {
      results.hidden = true;
      suggestions.hidden = false;
      suggestions.textContent = "Recherche en cours…";
    } else {
      suggestions.hidden = true;
      results.hidden = false;
      results.textContent = "Recherche en cours…";
    }
    const catalog = await loadIndex();
    const matches = catalog.map(item => {
      const title = normalize(item.title);
      const description = normalize(item.description);
      const body = normalize(item.text);
      const haystack = title + " " + description + " " + body;
      const found = terms.every(term => haystack.includes(term));
      if (!found) return null;
      const score = terms.reduce((sum, term) => sum + (title.includes(term) ? 8 : 0) + (description.includes(term) ? 3 : 0) + (body.includes(term) ? 1 : 0), 0);
      return { ...item, score };
    }).filter(Boolean).sort((a, b) => b.score - a.score || a.title.localeCompare(b.title, "fr")).slice(0, 12);
    if (preview) {
      showSuggestions(matches);
    } else if (matches.length === 1) {
      window.location.href = matches[0].url;
    } else {
      showResults(matches, terms);
    }
  }

  form.addEventListener("submit", event => {
    event.preventDefault();
    search(input.value, false);
  });
  let debounce;
  input.addEventListener("input", () => {
    clearTimeout(debounce);
    if (!input.value.trim()) {
      results.hidden = true;
      results.replaceChildren();
      suggestions.hidden = true;
      suggestions.replaceChildren();
      return;
    }
    debounce = setTimeout(() => search(input.value, true), 220);
  });
})();
