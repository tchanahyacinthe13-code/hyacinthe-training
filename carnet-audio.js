(function(){
"use strict";
if(!("speechSynthesis" in window) || !("SpeechSynthesisUtterance" in window)) return;
const synth=window.speechSynthesis;
let active=null;
const voicesReady=()=>new Promise(resolve=>{
 let done=false; const finish=()=>{if(!done){done=true;resolve(synth.getVoices());}};
 const timer=setTimeout(finish,700);
 if(synth.getVoices().length){clearTimeout(timer);finish();}
 else synth.onvoiceschanged=()=>{clearTimeout(timer);finish();};
});
function clean(el){
 const clone=el.cloneNode(true);
 clone.querySelectorAll("button,select,script,style,[aria-hidden=true],.tph-audio-player").forEach(n=>n.remove());
 return (clone.innerText||clone.textContent||"").replace(/\s+/g," ").trim();
}
function chooseVoice(voices,lang,kind){
 const pool=voices.filter(v=>v.lang.toLowerCase().startsWith(lang.slice(0,2)));
 const patterns=kind==="tph"?/male|man|david|thomas|paul|henri|antoine|microsoft.*(mark|guy|david)/i:/female|woman|zira|samantha|amelie|hortense|julie|denise|microsoft.*(aria|jenny|zira)/i;
 return pool.find(v=>patterns.test(v.name))||pool[0]||voices[0]||null;
}
function toolbar(source){
 if(source.dataset.tphAudioReady==="1")return;
 source.dataset.tphAudioReady="1";
 const lang=(document.documentElement.lang||"fr").toLowerCase().startsWith("en")?"en-US":"fr-FR";
 const box=document.createElement("section");box.className="tph-audio-player";box.setAttribute("aria-label","Lecteur audio du cours");
 const heading=document.createElement("strong");heading.className="tph-audio-heading";heading.textContent="Écouter ce chapitre · Listen to this chapter";
 const rateLabel=document.createElement("label");rateLabel.textContent="Vitesse ";
 const rate=document.createElement("select");rate.setAttribute("aria-label","Vitesse de lecture");
 [["0.8","0,8×"],["1","1×"],["1.15","1,15×"],["1.3","1,3×"]].forEach(([v,t])=>{const o=document.createElement("option");o.value=v;o.textContent=t;rate.append(o);});
 const tph=document.createElement("button");tph.type="button";tph.className="tph-audio-main";tph.textContent=lang.startsWith("en")?"Listen with TPH voice":"Écouter avec la voix TPH";
 const irene=document.createElement("button");irene.type="button";irene.className="tph-audio-main tph-audio-alt";irene.textContent=lang.startsWith("en")?"Listen with Irène voice":"Écouter avec la voix Irène";
 const pause=document.createElement("button");pause.type="button";pause.textContent="Pause";
 const resume=document.createElement("button");resume.type="button";resume.textContent=lang.startsWith("en")?"Resume":"Reprendre";
 const stop=document.createElement("button");stop.type="button";stop.textContent=lang.startsWith("en")?"Stop":"Arrêter";
 const status=document.createElement("span");status.className="tph-audio-status";status.setAttribute("aria-live","polite");status.textContent=lang.startsWith("en")?"Audio uses voices available on this device.":"L’audio utilise les voix disponibles sur cet appareil.";
 async function play(kind,button){
  const text=clean(source);if(!text){status.textContent="Aucun texte à lire.";return;}
  synth.cancel();active=button;
  const voices=await voicesReady();const voice=chooseVoice(voices,lang,kind);
  const u=new SpeechSynthesisUtterance(text);u.lang=lang;u.rate=Number(rate.value);if(voice)u.voice=voice;
  u.onend=()=>{button.disabled=false;active=null;status.textContent=lang.startsWith("en")?"Playback finished.":"Lecture terminée.";};
  u.onerror=()=>{button.disabled=false;active=null;status.textContent=lang.startsWith("en")?"Audio playback error.":"Erreur de lecture audio.";};
  button.disabled=true;status.textContent=(kind==="tph"?"Voix TPH":"Voix Irène")+" · "+(voice?voice.name:"voix par défaut")+" — lecture en cours";
  synth.speak(u);
 }
 tph.addEventListener("click",()=>play("tph",tph));
 irene.addEventListener("click",()=>play("irene",irene));
 pause.addEventListener("click",()=>{if(synth.speaking&&!synth.paused){synth.pause();status.textContent="En pause."; }});
 resume.addEventListener("click",()=>{if(synth.paused){synth.resume();status.textContent="Lecture en cours."; }});
 stop.addEventListener("click",()=>{synth.cancel();[tph,irene].forEach(b=>b.disabled=false);active=null;status.textContent="Lecture arrêtée.";});
 rateLabel.append(rate);box.append(heading,rateLabel,tph,irene,pause,resume,stop,status);
 source.insertAdjacentElement("beforebegin",box);
}
function styles(){
 if(document.getElementById("tph-audio-styles"))return;
 const s=document.createElement("style");s.id="tph-audio-styles";
 s.textContent=".tph-audio-player{display:flex;align-items:center;gap:9px;flex-wrap:wrap;margin:14px 0;padding:14px;border:1px solid #d5b84b;border-radius:12px;background:rgba(8,25,48,.94);color:#fff}.tph-audio-heading{flex-basis:100%;color:#ffd34e}.tph-audio-player label{font-size:.9rem}.tph-audio-player select,.tph-audio-player button{min-height:40px;padding:8px 12px;border-radius:8px;font:inherit}.tph-audio-player button{border:1px solid #ffd34e;background:#173c60;color:#fff;cursor:pointer}.tph-audio-player .tph-audio-main{background:#ffd34e;color:#071a32;font-weight:700}.tph-audio-player .tph-audio-alt{background:#f7fbff;border-color:#f7fbff;color:#071a32}.tph-audio-player button:disabled{opacity:.6}.tph-audio-status{flex-basis:100%;font-size:.82rem;opacity:.9}";
 document.head.append(s);
}
function init(){
 styles();
 const selectors=".note-card,.private-lesson pre,.ccst-body,.body,.lesson,.security-lesson,.meter-body,.discipline-body,.support-content,.course-lesson,.chapter-content,.module-content,.learning-content"; const matches=[...document.querySelectorAll(selectors)]; if(matches.length) matches.forEach(toolbar); else {const main=document.querySelector("main");if(main)toolbar(main);}
}
if(document.readyState==="loading")document.addEventListener("DOMContentLoaded",init);else init();
new MutationObserver(init).observe(document.documentElement,{childList:true,subtree:true});
})();