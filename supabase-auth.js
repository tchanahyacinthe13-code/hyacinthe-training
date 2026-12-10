(function () {
  const status = document.getElementById("auth-status");
  const form = document.getElementById("login-form");
  const emailInput = document.getElementById("email");
  const passwordInput = document.getElementById("password");
  const loginButton = document.getElementById("login-button");
  const logoutButton = document.getElementById("logout-button");
  const privateStatus = document.getElementById("private-status");
  const privateAreaLink = document.getElementById("private-area-link");

  function message(el, text, kind) {
    if (!el) return;
    el.textContent = text;
    el.dataset.kind = kind || "info";
  }

  if (!window.supabase || !window.SUPABASE_URL ||
      !window.SUPABASE_PUBLISHABLE_KEY ||
      window.SUPABASE_PUBLISHABLE_KEY === "COLLER_ICI_LA_PUBLISHABLE_KEY") {
    message(status, "Configuration incomplète : ajoute ta Publishable Key dans supabase-config.js.", "error");
    if (loginButton) loginButton.disabled = true;
    return;
  }

  const client = window.supabase.createClient(
    window.SUPABASE_URL,
    window.SUPABASE_PUBLISHABLE_KEY
  );

  async function refreshSession() {
    const { data: { session }, error } = await client.auth.getSession();
    if (error) {
      message(status, "Impossible de vérifier la session : " + error.message, "error");
      return;
    }
    if (!session) {
      message(status, "Tu n'es pas connecté. Connecte-toi avec ton compte Hyacinthe TPH Training.", "info");
      if (logoutButton) logoutButton.hidden = true;
      if (privateAreaLink) privateAreaLink.hidden = true;
      message(privateStatus, "Accès privé non vérifié.", "info");
      return;
    }

    message(status, "Connecté avec : " + session.user.email, "success");
    if (logoutButton) logoutButton.hidden = false;
    if (privateAreaLink) privateAreaLink.hidden = true;

    const { data, error: accessError } = await client
      .from("ditic_access")
      .select("user_id")
      .eq("user_id", session.user.id)
      .maybeSingle();

    if (accessError) {
      message(privateStatus, "Connexion réussie, mais vérification des droits impossible. Vérifie la table ditic_access et ses politiques RLS : " + accessError.message, "error");
    } else if (data) {
      message(privateStatus, "Accès personnel autorisé pour ce compte. Les cours privés sont chargés depuis Supabase avec les protections RLS.", "success");
      if (privateAreaLink) privateAreaLink.hidden = false;
    } else {
      message(privateStatus, "Compte connecté, mais aucun droit D.I.T.I.C. n'est associé à ce compte.", "error");
    }
  }

  form.addEventListener("submit", async function (event) {
    event.preventDefault();
    loginButton.disabled = true;
    message(status, "Connexion en cours…", "info");
    const { error } = await client.auth.signInWithPassword({
      email: emailInput.value.trim(),
      password: passwordInput.value
    });
    loginButton.disabled = false;
    if (error) {
      message(status, "Échec de connexion : " + error.message, "error");
      return;
    }
    passwordInput.value = "";
    await refreshSession();
  });

  logoutButton.addEventListener("click", async function () {
    const { error } = await client.auth.signOut();
    if (error) {
      message(status, "Erreur lors de la déconnexion : " + error.message, "error");
      return;
    }
    await refreshSession();
  });

  client.auth.onAuthStateChange(function () {
    refreshSession();
  });

  refreshSession();
})();
