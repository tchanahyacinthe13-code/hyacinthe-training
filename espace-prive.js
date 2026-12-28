(function(){
  const status=document.getElementById("private-status");
  const list=document.getElementById("private-courses");
  const logout=document.getElementById("logout-button");
  const say=(text,kind)=>{status.textContent=text;status.dataset.kind=kind||"info";};
  function el(tag,cls,text){const n=document.createElement(tag);if(cls)n.className=cls;if(text!==undefined)n.textContent=text;return n;}
  if(!window.supabase||!window.SUPABASE_URL||!window.SUPABASE_PUBLISHABLE_KEY||window.SUPABASE_PUBLISHABLE_KEY==="COLLER_ICI_LA_PUBLISHABLE_KEY"){
    say("Configuration Supabase incomplète. Ajoute la Publishable Key dans supabase-config.js, puis recharge cette page.","error");return;
  }
  const client=window.supabase.createClient(window.SUPABASE_URL,window.SUPABASE_PUBLISHABLE_KEY);
  async function load(){
    say("Vérification de la session…");
    const {data:{session},error}=await client.auth.getSession();
    if(error){say("Erreur de session : "+error.message,"error");return;}
    if(!session){list.hidden=true;window.location.replace("connexion.html?next=espace-prive.html");return;}
    logout.hidden=false;
    say("Session ouverte. Vérification de ton autorisation personnelle…");
    const {data:access,error:accessError}=await client.from("ditic_access").select("user_id").eq("user_id",session.user.id).maybeSingle();
    if(accessError){say("Impossible de vérifier les droits : "+accessError.message+". Vérifie la table ditic_access et ses politiques RLS.","error");return;}
    if(!access){say("Ce compte ne possède pas l’autorisation d’accès à l’espace personnel.","error");return;}
    const {data:modules,error:moduleError}=await client.from("ditic_modules").select("id,slug,title,description,position").eq("is_published",true).order("position");
    if(moduleError){say("Lecture des cours impossible : "+moduleError.message+". Vérifie la migration SQL et les politiques RLS.","error");return;}
    const personal=(modules||[]).filter(m=>["cables-pour-hyacinthe","videosurveillance-terrain-hyacinthe","cameras-indoor-outdoor-hyacinthe","programmation-ia-tph-hyacinthe","electricite-alimentation-tph","caisse-supermarche-pos-tph","etude-cas-baie-technique-tph","pointeuse-biometrique-zkteco-tph","lecteur-code-barres-tph","sonorisation-systeme-audio-tph"].includes(m.slug));
    if(!personal.length){say("Aucun cours personnel publié pour le moment. Exécute la migration SQL indiquée dans le dépôt GitHub.","info");return;}
    list.replaceChildren();
    for(const mod of personal){
      const card=el("section","private-card");card.append(el("h2","",mod.title));card.append(el("p","",mod.description));
      const {data:lessons,error:lessonError}=await client.from("ditic_lessons").select("title,content_md,position").eq("module_id",mod.id).eq("is_published",true).order("position");
      if(lessonError){card.append(el("p","private-status", "Erreur de chargement des leçons : "+lessonError.message));}
      else for(const lesson of lessons||[]){const article=el("article","private-lesson");article.append(el("h3","",lesson.title));const pre=el("pre","",lesson.content_md.replace(/\\n/g,"\n"));article.append(pre);card.append(article);}
      list.append(card);
    }
    list.hidden=false;say("Accès autorisé. Tes cours personnels sont chargés depuis Supabase.","success");
  }
  logout.addEventListener("click",async()=>{const {error}=await client.auth.signOut();if(error)say("Erreur de déconnexion : "+error.message,"error");else location.reload();});
  load();
})();