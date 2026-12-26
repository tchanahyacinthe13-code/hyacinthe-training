(function(){
"use strict";
if(!("speechSynthesis" in window) || !("SpeechSynthesisUtterance" in window)) return;

const synth = window.speechSynthesis;
const READING_RATE = 0.84; // Lecture volontairement posée : aucun mode rapide.
let activeRun = null;
let pauseTimer = null;
let runToken = 0;

const voicesReady = () => new Promise(resolve => {
  const current = synth.getVoices();
  if(current.length){ resolve(current); return; }
  let settled = false;
  const finish = () => {
    if(settled) return;
    settled = true;
    synth.onvoiceschanged = null;
    resolve(synth.getVoices());
  };
  synth.onvoiceschanged = finish;
  window.setTimeout(finish, 1200);
});

function extractReadingText(source){
  const clone = source.cloneNode(true);
  clone.querySelectorAll("button,select,script,style,[aria-hidden='true'],.tph-audio-player").forEach(node => node.remove());
  const raw = clone.innerText || clone.textContent || "";
  return raw
    .replace(/\u00a0/g, " ")
    .replace(/[ \t]+\n/g, "\n")
    .replace(/\n[ \t]+/g, "\n")
    .replace(/\n{3,}/g, "\n\n")
    .replace(/[ \t]{2,}/g, " ")
    .trim();
}

function splitIntoBreathGroups(text){
  const paragraphs = text.split(/\n\s*\n|\n/).map(p => p.replace(/\s+/g," ").trim()).filter(Boolean);
  const groups = [];
  const locale = (document.documentElement.lang || "fr").toLowerCase().startsWith("en") ? "en" : "fr";
  paragraphs.forEach((paragraph, paragraphIndex) => {
    let sentences;
    if(typeof Intl !== "undefined" && Intl.Segmenter){
      const segmenter = new Intl.Segmenter(locale,{granularity:"sentence"});
      sentences = Array.from(segmenter.segment(paragraph), item => item.segment.trim()).filter(Boolean);
    } else {
      sentences = paragraph.match(/[^.!?…]+(?:[.!?…]+[»”’)]*)?|[^.!?…]+$/g) || [paragraph];
      sentences = sentences.map(s => s.trim()).filter(Boolean);
    }
    sentences.forEach((sentence, index) => {
      groups.push({text:sentence, pause:index === sentences.length-1 ? 950 : 620});
    });
    if(paragraphIndex < paragraphs.length-1 && groups.length) groups[groups.length-1].pause = 1250;
  });
  return groups;
}

function chooseVoice(voices,lang,kind){
  const prefix = lang.slice(0,2).toLowerCase();
  const pool = voices.filter(v => (v.lang || "").toLowerCase().startsWith(prefix));
  const patterns = kind === "tph"
    ? /male|man|david|thomas|paul|henri|antoine|microsoft.*(mark|guy|david)/i
    : /female|woman|zira|samantha|amelie|hortense|julie|denise|microsoft.*(aria|jenny|zira)/i;
  return pool.find(v => patterns.test(v.name)) || pool[0] || voices[0] || null;
}

function stopRun(){
  runToken++;
  if(pauseTimer !== null){ window.clearTimeout(pauseTimer); pauseTimer = null; }
  synth.cancel();
  activeRun = null;
}

function toolbar(source){
  if(source.dataset.tphAudioReady === "1") return;
  source.dataset.tphAudioReady = "1";
  const lang = (document.documentElement.lang || "fr").toLowerCase().startsWith("en") ? "en-US" : "fr-FR";
  const english = lang.startsWith("en");
  const box = document.createElement("section");
  box.className = "tph-audio-player";
  box.setAttribute("aria-label", "Lecteur audio du cours");

  const heading = document.createElement("strong");
  heading.className = "tph-audio-heading";
  heading.textContent = english ? "Listen to this lesson" : "Écouter ce cours";

  const tph = document.createElement("button");
  tph.type = "button"; tph.className = "tph-audio-main";
  tph.textContent = english ? "Listen with TPH voice" : "Écouter avec la voix TPH";
  const irene = document.createElement("button");
  irene.type = "button"; irene.className = "tph-audio-main tph-audio-alt";
  irene.textContent = english ? "Listen with Irène voice" : "Écouter avec la voix Irène";
  const pause = document.createElement("button");
  pause.type = "button"; pause.textContent = english ? "Pause" : "Pause";
  const resume = document.createElement("button");
  resume.type = "button"; resume.textContent = english ? "Resume" : "Reprendre";
  const stop = document.createElement("button");
  stop.type = "button"; stop.textContent = english ? "Stop" : "Arrêter";
  const status = document.createElement("span");
  status.className = "tph-audio-status";
  status.setAttribute("aria-live","polite");
  status.textContent = english
    ? "Calm reading with pauses that respect punctuation."
    : "Lecture posée, avec des pauses qui respectent la ponctuation.";

  async function play(kind,button){
    const groups = splitIntoBreathGroups(extractReadingText(source));
    if(!groups.length){ status.textContent = english ? "No text to read." : "Aucun texte à lire."; return; }
    stopRun();
    const token = runToken;
    activeRun = {button,groups,index:0,token};
    const voices = await voicesReady();
    if(!activeRun || activeRun.token !== token) return;
    const voice = chooseVoice(voices,lang,kind);
    button.disabled = true;
    status.textContent = (kind === "tph" ? "Voix TPH" : "Voix Irène") + " · " +
      (voice ? voice.name : (english ? "default voice" : "voix par défaut")) +
      (english ? " — calm reading" : " — lecture posée");
    speakNext(token,voice,lang,button,status,english);
  }

  function speakNext(token,voice,voiceLang,button,status,english){
    if(!activeRun || activeRun.token !== token) return;
    if(activeRun.index >= activeRun.groups.length){
      button.disabled = false; activeRun = null;
      status.textContent = english ? "Reading finished." : "Lecture terminée.";
      return;
    }
    const group = activeRun.groups[activeRun.index++];
    const utterance = new SpeechSynthesisUtterance(group.text);
    utterance.lang = voiceLang;
    utterance.rate = READING_RATE;
    utterance.pitch = 1;
    if(voice) utterance.voice = voice;
    utterance.onend = () => {
      if(!activeRun || activeRun.token !== token) return;
      pauseTimer = window.setTimeout(() => {
        pauseTimer = null;
        speakNext(token,voice,voiceLang,button,status,english);
      },group.pause);
    };
    utterance.onerror = event => {
      if(!activeRun || activeRun.token !== token || event.error === "canceled") return;
      button.disabled = false; activeRun = null;
      status.textContent = english ? "Audio playback error." : "Erreur de lecture audio.";
    };
    synth.speak(utterance);
  }

  tph.addEventListener("click",()=>play("tph",tph));
  irene.addEventListener("click",()=>play("irene",irene));
  pause.addEventListener("click",()=>{
    if(synth.speaking && !synth.paused){ synth.pause(); status.textContent = english ? "Paused." : "Lecture en pause."; }
  });
  resume.addEventListener("click",()=>{
    if(synth.paused){ synth.resume(); status.textContent = english ? "Reading resumed." : "Lecture reprise."; }
  });
  stop.addEventListener("click",()=>{
    stopRun(); [tph,irene].forEach(button => button.disabled = false);
    status.textContent = english ? "Reading stopped." : "Lecture arrêtée.";
  });

  box.append(heading,tph,irene,pause,resume,stop,status);
  source.insertAdjacentElement("beforebegin",box);
}

function styles(){
  if(document.getElementById("tph-audio-styles")) return;
  const style = document.createElement("style");
  style.id = "tph-audio-styles";
  style.textContent = ".tph-audio-player{display:flex;align-items:center;gap:9px;flex-wrap:wrap;margin:14px 0;padding:14px;border:1px solid #d5b84b;border-radius:12px;background:rgba(8,25,48,.94);color:#fff}.tph-audio-heading{flex-basis:100%;color:#ffd34e}.tph-audio-player button{min-height:40px;padding:8px 12px;border-radius:8px;font:inherit;border:1px solid #ffd34e;background:#173c60;color:#fff;cursor:pointer}.tph-audio-player .tph-audio-main{background:#ffd34e;color:#071a32;font-weight:700}.tph-audio-player .tph-audio-alt{background:#f7fbff;border-color:#f7fbff;color:#071a32}.tph-audio-player button:disabled{opacity:.6}.tph-audio-status{flex-basis:100%;font-size:.88rem;opacity:.95}";
  document.head.append(style);
}

function init(){
  styles();
  const selectors = ".note-card,.private-lesson pre,.ccst-body,.body,.lesson,.security-lesson,.meter-body,.discipline-body,.support-content,.course-lesson,.chapter-content,.module-content,.learning-content";
  const matches = [...document.querySelectorAll(selectors)];
  if(matches.length) matches.forEach(toolbar);
  else { const main = document.querySelector("main"); if(main) toolbar(main); }
}
if(document.readyState === "loading") document.addEventListener("DOMContentLoaded",init);
else init();
new MutationObserver(init).observe(document.documentElement,{childList:true,subtree:true});
})();