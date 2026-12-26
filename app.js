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
  const searchUI = {
    fr: { aria:"Recherche dans Hyacinthe TPH Training", kicker:"EXPLORER LA PLATEFORME", heading:"Que souhaites-tu apprendre aujourd’hui ?", intro:"Retrouve rapidement un cours, une certification, une notion ou un exercice.", label:"Rechercher dans les cours et ressources", placeholder:"Ex. : VLAN, adresse IP, multimètre, CCNA…", button:"Rechercher", suggestions:"Suggestions de pages", hint:"Saisis un mot pour voir les pages proposées, puis clique sur celle qui t’intéresse.", loading:"Recherche en cours…", unavailable:"La recherche est momentanément indisponible. Réessaie dans un instant.", empty:"Aucun résultat trouvé. Essaie un terme plus court ou une autre formulation.", one:" résultat trouvé", many:" résultats trouvés" },
    en: { aria:"Search Hyacinthe TPH Training", kicker:"EXPLORE THE PLATFORM", heading:"What would you like to learn today?", intro:"Quickly find a course, certification, concept or exercise.", label:"Search courses and learning resources", placeholder:"e.g. VLAN, IP address, multimeter, CCNA…", button:"Search", suggestions:"Page suggestions", hint:"Type a keyword to see suggested pages, then click the one you are interested in.", loading:"Searching…", unavailable:"Search is temporarily unavailable. Please try again in a moment.", empty:"No results found. Try a shorter keyword or a different search.", one:" result found", many:" results found" }
  };
  let searchLanguage = "fr";
  function applySearchLanguage(language) {
    searchLanguage = language === "en" ? "en" : "fr";
    const t = searchUI[searchLanguage];
    section.setAttribute("aria-label", t.aria);
    section.querySelector(".site-search-kicker").textContent = t.kicker;
    section.querySelector(".site-search-heading h2").textContent = t.heading;
    section.querySelector(".site-search-heading p").textContent = t.intro;
    section.querySelector(".visually-hidden").textContent = t.label;
    input.placeholder = t.placeholder;
    form.querySelector("button").textContent = t.button;
    suggestions.setAttribute("aria-label", t.suggestions);
    section.querySelector(".site-search-hint").textContent = t.hint;
    if (results.dataset.state === "loading") results.textContent = t.loading;
    if (results.dataset.state === "unavailable") results.textContent = t.unavailable;
    if (results.dataset.state === "empty") {
      const empty = results.querySelector(".search-empty");
      if (empty) empty.textContent = t.empty;
    }
    const count = results.querySelector(".search-result-count");
    if (count && results.dataset.count) {
      const n = Number(results.dataset.count);
      count.textContent = n + (n > 1 ? t.many : t.one);
    }
    if (suggestions.dataset.state === "loading") suggestions.textContent = t.loading;
    if (suggestions.dataset.state === "empty") suggestions.textContent = t.empty;
  }
  window.addEventListener("hyacinthe-language-change", event => applySearchLanguage(event.detail && event.detail.language));
  applySearchLanguage(document.documentElement.lang);

  let pages = null;
  let loading = false;

  const normalize = value => String(value || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLocaleLowerCase("fr").replace(/[^a-z0-9+#.]+/g, " ").trim();
  const escapeText = value => String(value || "").replace(/\s+/g, " ").trim();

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
      results.dataset.state = "unavailable";
      results.textContent = searchUI[searchLanguage].unavailable;
      pages = [];
    } finally {
      loading = false;
    }
    return pages;
  }

  function showSuggestions(matches) {
    suggestions.replaceChildren();
    suggestions.hidden = false;
    if (!matches.length) {
      suggestions.dataset.state = "empty";
      suggestions.textContent = searchUI[searchLanguage].empty;
      return;
    }
    suggestions.dataset.state = "results";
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
    results.dataset.state = "results";
    if (!matches.length) {
      const empty = document.createElement("p");
      empty.className = "search-empty";
      results.dataset.state = "empty";
      empty.textContent = searchUI[searchLanguage].empty;
      results.appendChild(empty);
      return;
    }

    const count = document.createElement("p");
    count.className = "search-result-count";
    results.dataset.count = String(matches.length);
    count.textContent = matches.length + (matches.length > 1 ? searchUI[searchLanguage].many : searchUI[searchLanguage].one);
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
      suggestions.dataset.state = "loading";
      suggestions.textContent = searchUI[searchLanguage].loading;
    } else {
      suggestions.hidden = true;
      results.hidden = false;
      results.dataset.state = "loading";
      results.textContent = searchUI[searchLanguage].loading;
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
    } else {
      // Priorité à une correspondance du titre : une recherche précise
      // doit ouvrir directement la bonne page, même si d'autres pages
      // mentionnent aussi le même sujet dans leur contenu.
      const queryTitle = normalize(query);
      const titleMatches = catalog.map(item => {
        const title = normalize(item.title);
        const withoutBrand = title.replace(/ hyacinthe tph training$/, "").trim();
        const startsWithQuery = withoutBrand === queryTitle || withoutBrand.startsWith(queryTitle + " ");
        if (!startsWithQuery) return null;
        const languagePenalty = (document.documentElement.lang || "fr").toLowerCase().startsWith("en")
          ? (/\benglish\b/.test(title) ? 0 : 1)
          : (/\benglish\b/.test(title) ? 1 : 0);
        return { ...item, titleScore: withoutBrand === queryTitle ? 100 : 80, languagePenalty };
      }).filter(Boolean).sort((a, b) =>
        b.titleScore - a.titleScore ||
        a.languagePenalty - b.languagePenalty ||
        a.title.localeCompare(b.title, "fr")
      );

      if (titleMatches.length && (titleMatches[0].titleScore === 100 || titleMatches.length === 1)) {
        // Ouvrir directement un titre exact ou une seule correspondance de titre.
        // Pour un titre partagé entre plusieurs langues, respecter la langue active.
        window.location.href = titleMatches[0].url;
      } else if (matches.length === 1) {
        window.location.href = matches[0].url;
      } else {
        showResults(matches, terms);
      }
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
