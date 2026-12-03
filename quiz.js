"use strict";

const questions = [
  {q:"Quel est l’objectif principal d’un réseau informatique ?",a:["Augmenter la taille des écrans","Permettre aux appareils de communiquer et de partager des ressources","Remplacer tous les systèmes d’exploitation","Empêcher les échanges de données"],correct:1,why:"Un réseau relie des appareils afin qu’ils puissent échanger des données et partager des ressources."},
  {q:"Lequel de ces éléments est un terminal (end device) ?",a:["Un routeur","Un switch","Un ordinateur portable","Un répéteur"],correct:2,why:"Un ordinateur portable est une source ou une destination des données : c’est un terminal."},
  {q:"Quel est le rôle principal d’un switch Ethernet dans un LAN ?",a:["Relier des réseaux IP différents","Transmettre les trames dans le réseau local vers le port approprié","Attribuer automatiquement une adresse IP à chaque appareil","Fournir une connexion satellite"],correct:1,why:"Un switch apprend les adresses MAC et utilise sa table pour transmettre les trames sur le port approprié."},
  {q:"Quel équipement permet généralement de relier plusieurs réseaux IP ?",a:["Un routeur","Un clavier","Un point d’accès uniquement","Un câble cuivre"],correct:0,why:"Le routeur achemine les paquets entre différents réseaux IP."},
  {q:"Que signifie LAN ?",a:["Large Access Node","Local Area Network","Long Address Number","Logical Assigned Network"],correct:1,why:"LAN signifie Local Area Network, c’est-à-dire réseau local."},
  {q:"Lequel est un support de transmission filaire ?",a:["Les ondes radio","Le Wi-Fi","La fibre optique","Le Bluetooth"],correct:2,why:"La fibre optique transporte les données sous forme de signaux lumineux dans un support physique."},
  {q:"Quel exemple correspond à une communication sans fil ?",a:["Une liaison Wi-Fi","Un câble à paire torsadée","Une fibre optique","Un câble coaxial"],correct:0,why:"Le Wi-Fi utilise des ondes radio : il s’agit d’une communication sans fil."},
  {q:"Quel énoncé décrit correctement Internet ?",a:["Un seul réseau local dans une maison","Un réseau mondial qui interconnecte de nombreux réseaux","Un type de câble Ethernet","Un système d’exploitation"],correct:1,why:"Internet est un réseau mondial de réseaux interconnectés."},
  {q:"Dans une communication réseau, qu’est-ce qu’un protocole ?",a:["Une règle qui définit comment les appareils échangent des données","Un appareil qui amplifie le signal","Un type de prise électrique","Un logiciel de dessin"],correct:0,why:"Les protocoles définissent des règles communes pour permettre la communication entre systèmes."},
  {q:"Deux PC sont connectés au même switch et configurés dans le même sous-réseau IPv4. Quel test simple peut vérifier leur connectivité IP ?",a:["Ouvrir la calculatrice","Exécuter une commande ping vers l’adresse de l’autre PC","Changer le fond d’écran","Désactiver la carte réseau"],correct:1,why:"La commande ping teste la joignabilité IP d’une destination à l’aide de messages ICMP Echo."}
];

const form = document.querySelector("#ccna-quiz");
const questionsRoot = document.querySelector("#questions");
const resultPanel = document.querySelector("#quiz-result");
const feedbackRoot = document.querySelector("#answer-feedback");
const storageKey = "htph-ccna-module1-best";

function renderQuestions() {
  questionsRoot.innerHTML = questions.map((item,index) => {
    const options = item.a.map((option,optionIndex) =>
      '<label class="quiz-option"><input type="radio" name="q'+index+'" value="'+optionIndex+'"><span>'+String.fromCharCode(65+optionIndex)+'. '+option+'</span></label>'
    ).join("");
    return '<fieldset class="quiz-card" style="border:1px solid var(--line)"><legend class="quiz-small">QUESTION '+(index+1)+' / '+questions.length+'</legend><h2>'+item.q+'</h2>'+options+'</fieldset>';
  }).join("");
}

function showBestScore() {
  try {
    const best = Number(localStorage.getItem(storageKey));
    document.querySelector("#best-score").textContent = best > 0 ? "Ton meilleur résultat enregistré sur cet appareil : "+best+"/10." : "Aucun résultat précédent enregistré sur cet appareil.";
  } catch {
    document.querySelector("#best-score").textContent = "Le stockage local n’est pas disponible dans ce navigateur.";
  }
}

form.addEventListener("submit", event => {
  event.preventDefault();
  const data = new FormData(form);
  let score = 0;
  let answered = 0;
  feedbackRoot.innerHTML = "";
  questions.forEach((item,index) => {
    const chosen = data.get("q"+index);
    const isCorrect = chosen !== null && Number(chosen) === item.correct;
    if (chosen !== null) answered++;
    if (isCorrect) score++;
    const line = document.createElement("p");
    line.className = "quiz-feedback";
    const status = chosen === null ? "Non répondu" : isCorrect ? "Correct" : "À revoir";
    line.innerHTML = "<strong>Question "+(index+1)+" — "+status+".</strong> Réponse : "+String.fromCharCode(65+item.correct)+". "+item.a[item.correct]+". "+item.why;
    feedbackRoot.appendChild(line);
  });
  const percent = Math.round(score / questions.length * 100);
  document.querySelector("#score-title").textContent = "Résultat : "+score+"/10 ("+percent+" %)";
  document.querySelector("#score-message").textContent = answered+" réponse(s) renseignée(s) sur "+questions.length+". "+(score>=8?"Très bon travail !":score>=5?"Bon début. Revois les explications des questions manquées.":"Reprends la leçon tranquillement, puis essaie à nouveau.");
  try {
    const previous = Number(localStorage.getItem(storageKey)) || 0;
    if (score > previous) localStorage.setItem(storageKey,String(score));
  } catch {}
  showBestScore();
  resultPanel.classList.add("is-visible");
  resultPanel.scrollIntoView({behavior:"smooth",block:"start"});
});

document.querySelector("#reset-quiz").addEventListener("click", () => {
  form.reset();
  resultPanel.classList.remove("is-visible");
  feedbackRoot.innerHTML = "";
  form.scrollIntoView({behavior:"smooth",block:"start"});
});

renderQuestions();
showBestScore();