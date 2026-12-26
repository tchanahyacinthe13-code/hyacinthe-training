(function(){
  "use strict";
  const synth = window.speechSynthesis;
  if (!synth) return;
  let currentUtterance = null;
  let currentButton = null;
  let currentText = "";
  let currentLang = "fr-FR";
  let currentRate = 1;
  function stop(){
    synth.cancel();
    if(currentButton){currentButton.textContent=currentLang.startsWith("en")?"Listen":"Écouter";currentButton.disabled=false;}
    currentButton=null;currentUtterance=null;
  }
  function speak(text,lang,button,rate){
    if(!text.trim()) return;
    stop();
    currentText=text;currentLang=lang;currentRate=rate;currentButton=button;
    const u=new SpeechSynthesisUtterance(text);
    u.lang=lang;u.rate=rate;
    const voices=synth.getVoices();
    const voice=voices.find(v=>v.lang.toLowerCase()===lang.toLowerCase()) ||
      voices.find(v=>v.lang.toLowerCase().startsWith(lang.slice(0,2).toLowerCase()));
    if(voice)u.voice=voice;
    u.onend=()=>{if(currentButton===button){button.textContent=lang.startsWith("en")?"Listen":"Écouter";button.disabled=false;}currentButton=null;currentUtterance=null;};
    u.onerror=()=>{if(currentButton===button){button.textContent=lang.startsWith("en")?"Listen":"Écouter";button.disabled=false;}currentButton=null;currentUtterance=null;};
    currentUtterance=u;button.textContent=lang.startsWith("en")?"Playing…":"Lecture…";
    synth.speak(u);
  }
  function clean(el){
    const clone=el.cloneNode(true);
    clone.querySelectorAll("button,select,script,style,[aria-hidden=true]").forEach(n=>n.remove());
    return (clone.innerText||clone.textContent||"").replace(/\s+/g," ").trim();
  }
  function makeToolbar(source){
    if(source.dataset.audioReady==="1")return;
    source.dataset.audioReady="1";
    const wrap=document.createElement("div");wrap.className="tph-audio-player";
    const langLabel=document.createElement("label");langLabel.textContent="Langue audio ";
    const lang=document.createElement("select");lang.setAttribute("aria-label","Langue de lecture");
    [["fr","Français"],["en","English"]].forEach(([v,t])=>{const o=document.createElement("option");o.value=v;o.textContent=t;lang.append(o);});
    const speedLabel=document.createElement("label");speedLabel.textContent=" Vitesse ";
    const speed=document.createElement("select");speed.setAttribute("aria-label","Vitesse de lecture");
    [["1","1×"],["0.8","0,8×"],["1.15","1,15×"],["1.3","1,3×"]].forEach(([v,t])=>{const o=document.createElement("option");o.value=v;o.textContent=t;speed.append(o);});
    const play=document.createElement("button");play.type="button";play.className="button button-primary";play.textContent="Écouter";
    const pause=document.createElement("button");pause.type="button";pause.className="button button-secondary";pause.textContent="Pause";
    const resume=document.createElement("button");resume.type="button";resume.className="button button-secondary";resume.textContent="Reprendre";
    const end=document.createElement("button");end.type="button";end.className="button button-secondary";end.textContent="Arrêter";
    const status=document.createElement("span");status.className="tph-audio-status";status.setAttribute("aria-live","polite");status.textContent="Lecture vocale de l’appareil";
    function getText(){
      if(lang.value==="en"){
        const en=source.dataset.english || source.querySelector(".english-version")?.innerText || "";
        return en.trim();
      }
      return clean(source);
    }
    lang.addEventListener("change",()=>{\n      play.textContent=lang.value==="en"?"Listen":"Écouter";\n      if(lang.value==="en"){speed.value="1";speed.disabled=true;}else{speed.disabled=false;}\n    });
    play.addEventListener("click",()=>{
      const text=getText();
      if(!text){status.textContent="English written translation is not available for this lesson yet.";return;}
      speak(text,lang.value==="en"?"en-US":"fr-FR",play,lang.value==="en"?1:Number(speed.value));
      status.textContent=lang.value==="en"?"English audio":"Audio français";
    });
    pause.addEventListener("click",()=>{if(synth.speaking&&!synth.paused){synth.pause();status.textContent="En pause";}});
    resume.addEventListener("click",()=>{if(synth.paused){synth.resume();status.textContent="Lecture en cours";}});
    end.addEventListener("click",()=>{stop();status.textContent="Lecture arrêtée";});
    langLabel.append(lang);speedLabel.append(speed);
    wrap.append(langLabel,speedLabel,play,pause,resume,end,status);
    source.insertAdjacentElement("beforebegin",wrap);
  }
  function addStyles(){
    if(document.getElementById("tph-audio-styles"))return;
    const s=document.createElement("style");s.id="tph-audio-styles";
    s.textContent=".tph-audio-player{display:flex;align-items:center;gap:8px;flex-wrap:wrap;margin:12px 0 16px;padding:12px;border:1px solid var(--line,#36506e);border-radius:12px;background:rgba(8,25,48,.72)}.tph-audio-player label{font-size:.88rem;color:inherit}.tph-audio-player select{padding:8px;border-radius:7px;max-width:120px}.tph-audio-player button{padding:8px 12px;font-size:.88rem}.tph-audio-status{font-size:.82rem;opacity:.8;flex-basis:100%}@media(min-width:650px){.tph-audio-status{flex-basis:auto;margin-left:auto}}";
    document.head.append(s);
  }
  function init(){
    addStyles();
    document.querySelectorAll(".note-card").forEach(makeToolbar);
    document.querySelectorAll(".private-lesson pre").forEach(makeToolbar);
  }
  if(document.readyState==="loading")document.addEventListener("DOMContentLoaded",init);else init();
  const observer=new MutationObserver(init);observer.observe(document.body,{childList:true,subtree:true});
})();