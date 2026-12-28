"use strict";

const questions = [
  {
    "q": "What is the main purpose of a network interface duplex setting?",
    "a": [
      "To define whether a link sends and receives simultaneously or alternately",
      "To assign an IP address",
      "To encrypt DNS queries",
      "To select a VLAN name"
    ],
    "correct": 0,
    "why": "Full-duplex supports simultaneous transmission and reception; half-duplex allows one direction at a time."
  },
  {
    "q": "Which cable type is generally best suited to long-distance links between buildings?",
    "a": [
      "UTP copper",
      "Multimode fiber only",
      "Single-mode fiber",
      "Console rollover cable"
    ],
    "correct": 2,
    "why": "Single-mode fiber supports longer distances and high bandwidth."
  },
  {
    "q": "What is a common symptom of a duplex mismatch?",
    "a": [
      "Intermittent performance and interface errors",
      "An automatically changed hostname",
      "A DNS record deletion",
      "A changed subnet mask"
    ],
    "correct": 0,
    "why": "Duplex mismatches can cause collisions on half-duplex sides, errors and poor throughput."
  },
  {
    "q": "What does a hypervisor do?",
    "a": [
      "Routes packets between VLANs",
      "Creates and manages virtual machines",
      "Resolves DNS names",
      "Provides PoE"
    ],
    "correct": 1,
    "why": "A hypervisor hosts and manages virtual machines on physical hardware."
  },
  {
    "q": "Which address range is private IPv4?",
    "a": [
      "8.8.8.0/24",
      "172.20.0.0/16",
      "198.51.100.0/24",
      "1.1.1.0/24"
    ],
    "correct": 1,
    "why": "172.16.0.0/12 is private; 172.20.0.0/16 falls inside that range."
  },
  {
    "q": "Which IPv4 range is reserved for private addressing?",
    "a": [
      "10.0.0.0/8",
      "100.64.0.0/10 only",
      "192.0.2.0/24",
      "224.0.0.0/4"
    ],
    "correct": 0,
    "why": "RFC 1918 private ranges are 10/8, 172.16/12 and 192.168/16."
  },
  {
    "q": "How many usable host addresses are normally available in an IPv4 /27 subnet?",
    "a": [
      "14",
      "30",
      "32",
      "62"
    ],
    "correct": 1,
    "why": "A /27 leaves 5 host bits: 2^5 - 2 = 30 usable addresses."
  },
  {
    "q": "Which IPv6 address type is automatically used for communication on the local link?",
    "a": [
      "Global unicast",
      "Unique local",
      "Link-local",
      "Anycast"
    ],
    "correct": 2,
    "why": "Link-local addresses use FE80::/10 and are used on the local link."
  },
  {
    "q": "Which IPv6 address type is intended to be globally routable?",
    "a": [
      "Global unicast",
      "Link-local",
      "Loopback",
      "Unspecified"
    ],
    "correct": 0,
    "why": "Global unicast IPv6 addresses are globally routable when correctly assigned and routed."
  },
  {
    "q": "What is IPv6 anycast?",
    "a": [
      "One address assigned to multiple interfaces, with traffic routed to a nearest instance",
      "A broadcast to every IPv6 host",
      "A private IPv4 address",
      "An encrypted tunnel"
    ],
    "correct": 0,
    "why": "Anycast delivers traffic to one of multiple interfaces sharing the address, typically the nearest by routing."
  },
  {
    "q": "Which IPv6 address scope replaces the IPv4 broadcast function for group delivery?",
    "a": [
      "Multicast",
      "Link-local unicast",
      "Loopback",
      "Unique local unicast"
    ],
    "correct": 0,
    "why": "IPv6 uses multicast rather than broadcast."
  },
  {
    "q": "What is the purpose of an IPv6 prefix length?",
    "a": [
      "Identify the network portion of an address",
      "Identify a TCP port",
      "Specify a DNS server",
      "Set Wi-Fi channel width"
    ],
    "correct": 0,
    "why": "The prefix length indicates how many leading bits identify the IPv6 network."
  },
  {
    "q": "What does Modified EUI-64 help create?",
    "a": [
      "An IPv6 interface identifier from a MAC address",
      "A DHCPv4 pool",
      "A DNS MX record",
      "An Ethernet VLAN"
    ],
    "correct": 0,
    "why": "Modified EUI-64 derives a 64-bit interface identifier using a MAC address, with a bit modification."
  },
  {
    "q": "Which Wi-Fi band generally offers more non-overlapping channels but shorter range than 2.4 GHz?",
    "a": [
      "900 MHz",
      "5 GHz",
      "AM radio",
      "Infrared"
    ],
    "correct": 1,
    "why": "5 GHz generally offers more channels and less congestion, but has shorter range and weaker wall penetration."
  },
  {
    "q": "What does SSID identify?",
    "a": [
      "A wireless network name",
      "A router serial number",
      "An IPv6 prefix",
      "A switch port number"
    ],
    "correct": 0,
    "why": "The SSID is the name identifying a WLAN."
  },
  {
    "q": "Which security option is generally strongest among these common Wi-Fi choices?",
    "a": [
      "WEP",
      "WPA (TKIP)",
      "WPA2-AES",
      "Open authentication"
    ],
    "correct": 2,
    "why": "WPA2 with AES is significantly stronger than WEP, TKIP-only WPA or an open network."
  },
  {
    "q": "What is a common cause of Wi-Fi interference?",
    "a": [
      "Overlapping channel use and nearby RF sources",
      "An IPv4 default gateway",
      "A fiber connector polish",
      "A DNS PTR record"
    ],
    "correct": 0,
    "why": "Co-channel/adjacent-channel congestion and other RF sources can interfere with Wi-Fi."
  },
  {
    "q": "A PC has IP 192.168.10.25/24 but gateway 192.168.20.1. What is the likely issue?",
    "a": [
      "Gateway is outside the local subnet",
      "DNS is too fast",
      "The PC has a public address",
      "The cable is multimode"
    ],
    "correct": 0,
    "why": "With /24, 192.168.20.1 is not in 192.168.10.0/24, so the configured gateway is not locally reachable."
  },
  {
    "q": "Which command on Windows displays IP configuration details?",
    "a": [
      "ipconfig /all",
      "show vlan brief",
      "traceroute database",
      "interface status"
    ],
    "correct": 0,
    "why": "ipconfig /all displays detailed Windows interface configuration including address, gateway and DNS."
  },
  {
    "q": "Which Linux command commonly displays interface addresses?",
    "a": [
      "ip address",
      "show mac address-table",
      "copy running-config",
      "nslookup interface"
    ],
    "correct": 0,
    "why": "The ip address command displays IP addresses assigned to Linux interfaces."
  },
  {
    "q": "What is the role of a DHCP server?",
    "a": [
      "Dynamically assign IP configuration to clients",
      "Translate domain names into IP addresses",
      "Switch Ethernet frames",
      "Encrypt wireless frames"
    ],
    "correct": 0,
    "why": "DHCP leases network configuration such as IP address, subnet mask, gateway and DNS servers."
  },
  {
    "q": "What is the purpose of a DHCP relay agent?",
    "a": [
      "Forward DHCP messages between clients and a server on another subnet",
      "Encrypt DHCP leases",
      "Assign MAC addresses",
      "Replace a router's routing table"
    ],
    "correct": 0,
    "why": "A relay forwards client DHCP broadcasts as unicast to a DHCP server on another network."
  },
  {
    "q": "Which command is commonly used to test IP reachability?",
    "a": [
      "ping",
      "mkdir",
      "hostnamectl only",
      "show clock"
    ],
    "correct": 0,
    "why": "ping sends ICMP Echo messages to test IP reachability."
  },
  {
    "q": "What does traceroute help identify?",
    "a": [
      "The Layer 3 hops along a path toward a destination",
      "The Wi-Fi password",
      "The switch's MAC aging timer only",
      "The exact application source code"
    ],
    "correct": 0,
    "why": "Traceroute reveals the sequence of Layer 3 hops that respond along a path."
  },
  {
    "q": "Which statement about containers is correct?",
    "a": [
      "They package applications and dependencies while sharing the host OS kernel",
      "They always require a separate physical server",
      "They replace IP routing",
      "They are a type of fiber cable"
    ],
    "correct": 0,
    "why": "Containers isolate application processes while sharing the host operating system kernel."
  }
];

const form = document.querySelector("#ccna-quiz");
const questionsRoot = document.querySelector("#questions");
const resultPanel = document.querySelector("#quiz-result");
const feedbackRoot = document.querySelector("#answer-feedback");
const storageKey = "htph-ccna-domain1-best";
const passKey = "htph-ccna-domain1-passed";

function renderQuestions() {
  questionsRoot.innerHTML = questions.map((item,index) => {
    const options = item.a.map((option,optionIndex) =>
      '<label class="quiz-option"><input type="radio" name="q'+index+'" value="'+optionIndex+'" required><span>'+String.fromCharCode(65+optionIndex)+'. '+option+'</span></label>'
    ).join("");
    return '<fieldset class="quiz-card" style="border:1px solid var(--line)"><legend class="quiz-small">QUESTION '+(index+1)+' / '+questions.length+'</legend><h2>'+item.q+'</h2>'+options+'</fieldset>';
  }).join("");
}

function showBestScore() {
  try {
    const best = Number(localStorage.getItem(storageKey));
    document.querySelector("#best-score").textContent = best > 0 ? "Meilleur résultat sur cet appareil : "+best+"/25 ("+Math.round(best/25*100)+" %)." : "Aucun résultat précédent enregistré sur cet appareil.";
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
    line.textContent = "Question "+(index+1)+" — "+status+". Ta réponse : "+(chosen===null?"Aucune":String.fromCharCode(65+Number(chosen))+". "+item.a[Number(chosen)])+". Bonne réponse : "+String.fromCharCode(65+item.correct)+". "+item.a[item.correct]+". Explication : "+item.why;
    feedbackRoot.appendChild(line);
  });
  const percent = Math.round(score / questions.length * 100);
  const passed = score >= 22;
  document.querySelector("#score-title").textContent = "Résultat : "+score+"/25 ("+percent+" %)";
  document.querySelector("#score-message").textContent = answered+" réponse(s) sur 25. "+(passed ? "Félicitations ! Domaine 1 validé. Le domaine 2 est maintenant déverrouillé sur cet appareil." : "Domaine non validé. Il faut au moins 22 bonnes réponses sur 25. Reprends les notions indiquées puis recommence le QCM.");
  try {
    const previous = Number(localStorage.getItem(storageKey)) || 0;
    if (score > previous) localStorage.setItem(storageKey,String(score));
    if (passed) localStorage.setItem(passKey,"true");
  } catch {}
  showBestScore();
  const nextDomainLink = document.querySelector("#next-domain-link");
  if (nextDomainLink) nextDomainLink.hidden = !passed;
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