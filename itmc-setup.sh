#!/bin/bash
# ITMC CONTROL Komplett-Setup: Oberfläche, KI-Assistent, BlueMap im Dashboard, Live-Spieler
D="$HOME/mcdash"; B="$HOME/bluemap"
if [ ! -f "$D/mcdash.py" ]; then echo "FEHLER: $D/mcdash.py nicht gefunden."; exit 1; fi
echo "== 1/6 Oberfläche schreiben"
cp -n "$D/index.html" "$D/index.html.bak" 2>/dev/null
cat > "$D/index.html" <<'ITMC_HTML'
<!DOCTYPE html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>ITMC CONTROL</title>
<style>
:root{--bg:#080D13;--bg2:#101820;--card:#141D23;--g:#8CFFA5;--c:#70CFFF;--p:#B68CFF;--w:#F4F7F5;--m:#81918A;--line:rgba(140,255,165,.13);--warn:#FFC46B;--bad:#FF7A8A;color-scheme:dark}
@media (prefers-color-scheme:light){:root:not([data-theme="dark"]){--bg:#EEF3F0;--bg2:#E2EBE6;--card:#fff;--g:#0E9F55;--c:#0B7FB5;--p:#7B4FD6;--w:#0E1A14;--m:#5B6B63;--line:rgba(14,159,85,.22);--warn:#B26B00;--bad:#C62840;color-scheme:light}}
:root[data-theme="light"]{--bg:#EEF3F0;--bg2:#E2EBE6;--card:#fff;--g:#0E9F55;--c:#0B7FB5;--p:#7B4FD6;--w:#0E1A14;--m:#5B6B63;--line:rgba(14,159,85,.22);--warn:#B26B00;--bad:#C62840;color-scheme:light}
*{box-sizing:border-box;margin:0}
html,body{height:100%}
body{background:var(--bg);color:var(--w);font:14px/1.5 "Segoe UI",system-ui,sans-serif;overflow:hidden}
button,input,select{font:inherit;color:inherit}button{cursor:pointer}
:focus-visible{outline:2px solid var(--g);outline-offset:2px}
.app{display:grid;grid-template-columns:232px 1fr;grid-template-rows:60px 1fr 34px;height:100%;transition:grid-template-columns .25s}
.app.mini{grid-template-columns:64px 1fr}
header{grid-column:1/3;display:flex;align-items:center;gap:12px;padding:0 18px;background:var(--bg2);border-bottom:1px solid var(--line)}
.logo{font-weight:700;font-size:18px;display:flex;align-items:center;gap:9px;min-width:190px}
.logo i{width:26px;height:26px;border-radius:7px;background:linear-gradient(135deg,var(--g),var(--c));box-shadow:0 0 18px rgba(140,255,165,.4)}
.logo b{color:var(--g)}
.ib,.btn{border:1px solid var(--line);background:var(--bg2);border-radius:10px;padding:7px 12px;transition:.15s}
.ib{background:none;color:var(--m)}
.ib:hover,.btn:hover{border-color:var(--g);color:var(--w)}
.btn.pri{background:linear-gradient(135deg,var(--g),#4fd88a);color:#06120b;font-weight:600;border:0}
.btn.dng{color:var(--bad)}.btn.dng:hover{border-color:var(--bad)}
.btn[disabled]{opacity:.45;pointer-events:none}
.btn.sm{padding:3px 9px;font-size:12px}
input,select{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:7px 11px;outline:none;min-width:0}
input:focus{border-color:var(--g)}
.srch{flex:1;max-width:340px}
.sp{flex:1}
.av{width:32px;height:32px;border-radius:9px;background:linear-gradient(135deg,var(--p),var(--c));display:grid;place-items:center;font-weight:700;color:#080D13}
.role{font-size:11px;color:var(--p)}
nav{background:var(--bg2);border-right:1px solid var(--line);padding:12px 10px;overflow-y:auto}
nav button{display:flex;align-items:center;gap:12px;width:100%;padding:9px 11px;margin-bottom:2px;border:0;border-radius:10px;background:none;color:var(--m);text-align:left;white-space:nowrap;transition:.15s}
nav button:hover{background:var(--card);color:var(--w)}
nav button.on{background:linear-gradient(90deg,rgba(140,255,165,.18),rgba(140,255,165,.03));color:var(--g);box-shadow:inset 3px 0 0 var(--g)}
nav .ic{width:20px;text-align:center;font-size:16px}
.mini .t{display:none}.mini .logo{min-width:0}
main{overflow-y:auto;padding:18px 22px 30px;background:radial-gradient(900px 420px at 80% -10%,rgba(112,207,255,.07),transparent),var(--bg)}
h2.pg{font-size:22px;margin-bottom:14px}
.hero{position:relative;margin-bottom:16px;border-radius:20px;overflow:hidden;padding:26px 30px 78px;border:1px solid var(--line);background:linear-gradient(180deg,#0b2036,#16405a 55%,#3a7a5a);color:#F4F7F5}
.hero svg{position:absolute;left:0;bottom:0;width:100%;height:84px}
.hero h1{font-size:28px;margin:10px 0 2px;position:relative}.hero p{opacity:.8;position:relative}
.pill{display:inline-flex;align-items:center;gap:7px;border-radius:99px;padding:4px 12px;font-size:12px;background:rgba(8,13,19,.55);border:1px solid rgba(140,255,165,.35);color:#8CFFA5;position:relative}
.dot{width:8px;height:8px;border-radius:50%;background:var(--g);box-shadow:0 0 10px var(--g);display:inline-block}
.dot.off{background:var(--bad);box-shadow:0 0 10px var(--bad)}
.hs{display:flex;gap:12px;margin-top:14px;flex-wrap:wrap;position:relative}
.hs div{background:rgba(8,13,19,.5);border:1px solid rgba(255,255,255,.12);border-radius:13px;padding:6px 15px}
.hs small{display:block;opacity:.7;font-size:11px}.hs b{font-size:17px}
.grid{display:grid;gap:14px;margin-bottom:14px}
.g150{grid-template-columns:repeat(auto-fit,minmax(150px,1fr))}.g290{grid-template-columns:repeat(auto-fit,minmax(290px,1fr))}.g360{grid-template-columns:repeat(auto-fit,minmax(360px,1fr))}
.card{background:var(--card);border:1px solid var(--line);border-radius:16px;padding:16px;min-width:0}
.card h3{font-size:14px;margin-bottom:10px;display:flex;justify-content:space-between;align-items:center;gap:8px}
.st small{color:var(--m)}.st b{display:block;font-size:22px}
.bar{height:5px;border-radius:9px;background:var(--bg2);margin-top:7px;overflow:hidden}.bar i{display:block;height:100%;background:linear-gradient(90deg,var(--g),var(--c))}
svg.ch{width:100%;height:96px;display:block}
.row{display:flex;align-items:center;gap:10px;padding:7px 0;border-bottom:1px solid var(--line);flex-wrap:wrap}.row:last-child{border:0}
.head{width:30px;height:30px;border-radius:7px;display:grid;place-items:center;font-weight:700;color:#080D13;flex:none}
.m{color:var(--m)}.r{margin-left:auto;display:flex;gap:6px;align-items:center;flex-wrap:wrap;color:var(--m);font-size:12px}
.tag{font-size:11px;padding:2px 9px;border-radius:99px;border:1px solid var(--line);color:var(--m)}.tag.ok{color:var(--g)}.tag.bad{color:var(--bad);border-color:var(--bad)}.tag.wn{color:var(--warn)}
.con{font:12px/1.55 ui-monospace,Consolas,monospace;background:#05090d;color:#cfe;border-radius:10px;padding:10px;height:170px;overflow:auto;white-space:pre-wrap;word-break:break-all}
.con.big{height:calc(100vh - 290px);min-height:240px}
.con .w{color:var(--warn)}.con .e{color:var(--bad)}.con .i{color:#9fd9ff}
.qa{display:grid;grid-template-columns:repeat(auto-fit,minmax(120px,1fr));gap:8px}
.empty{text-align:center;padding:44px 16px;color:var(--m)}.empty b{display:block;color:var(--w);font-size:16px;margin-bottom:6px}
.sk{height:60px;border-radius:12px;background:linear-gradient(90deg,var(--card),var(--bg2),var(--card));background-size:200% 100%;animation:sh 1.2s infinite}@keyframes sh{to{background-position:-200% 0}}
.fl{display:flex;gap:8px;margin-bottom:12px;flex-wrap:wrap}.fl input{flex:1;min-width:140px}
.kv{display:flex;justify-content:space-between;gap:10px;padding:7px 0;border-bottom:1px solid var(--line)}.kv:last-child{border:0}
  .mg{display:grid;grid-template-columns:1fr 270px;gap:14px}
footer{grid-column:1/3;display:flex;gap:18px;align-items:center;padding:0 18px;background:var(--bg2);border-top:1px solid var(--line);font-size:12px;color:var(--m);overflow:hidden;white-space:nowrap}
.modal{position:fixed;inset:0;background:rgba(0,0,0,.6);backdrop-filter:blur(4px);display:none;place-items:center;z-index:30;padding:16px}.modal.open{display:grid}
.box{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:22px;width:min(440px,100%);animation:pop .18s}@keyframes pop{from{transform:scale(.96);opacity:0}}
.box h2{font-size:18px;margin-bottom:6px}.box input{width:100%;margin-top:10px}.acts{display:flex;gap:8px;justify-content:flex-end;margin-top:16px}
#toasts{position:fixed;right:16px;bottom:46px;display:grid;gap:8px;z-index:40}
.toast{background:var(--card);border:1px solid var(--g);border-left-width:4px;border-radius:11px;padding:10px 14px;max-width:340px;animation:pop .2s}.toast.err{border-color:var(--bad)}
@media (max-width:820px){.app,.app.mini{grid-template-columns:1fr}nav{display:none}.srch,.logo .t,.nm{display:none}.logo{min-width:0}main{padding:12px}.g360,.mg{grid-template-columns:1fr}.hero h1{font-size:22px}}
@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}
</style>
</head>
<body>
<div class="app" id="app">
<header>
  <button class="ib" id="tg" aria-label="Sidebar ein- oder ausklappen">☰</button>
  <div class="logo"><i></i><span class="t">ITMC <b>CONTROL</b></span></div>
  <input class="srch" id="q" placeholder="Seite suchen (Strg + K)" aria-label="Globale Suche">
  <span class="sp"></span>
  <button class="ib" id="bell" aria-label="Benachrichtigungen">🔔 <span id="nc">0</span></button>
  <button class="ib" id="th" aria-label="Design wechseln">◐</button><button class="ib" id="lo" aria-label="Abmelden" title="Abmelden">⎋</button>
  <div style="display:flex;gap:9px;align-items:center"><div class="av" id="av">?</div><div class="nm"><div id="nm">–</div><div class="role" id="rl">–</div></div></div>
</header>
<nav id="nav"></nav>
<main id="view"></main>
<footer><span><i class="dot off" id="cd"></i> <span id="ct">Verbinde …</span></span><span id="fb"></span><span>Your Server. Your World. Your Control.</span></footer>
</div>
<div class="modal" id="md"><div class="box"><h2 id="mt"></h2><p class="m" id="mx"></p><div id="mf"></div><div class="acts"><button class="btn" id="mc">Abbrechen</button><button class="btn pri" id="mo">Bestätigen</button></div></div></div>
<div class="modal" id="lm"><div class="box"><h2>Anmeldung</h2><p class="m" id="lmt">Bitte melde dich an.</p><input id="lu" placeholder="Benutzername" autocomplete="username" aria-label="Benutzername"><input id="lp" type="password" placeholder="Passwort" autocomplete="current-password" aria-label="Passwort"><div class="acts"><button class="btn pri" id="ll">Anmelden</button></div></div></div>
<div id="toasts"></div>
<script>
const $=s=>document.querySelector(s),esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const NAV=[['dash','◧','Dashboard'],['map','⌖','World Map'],['players','☻','Players'],['console','▸','Live Console'],['control','⏻','Server Control'],['plugins','✦','Plugins'],['files','▤','File Manager'],['worlds','◍','Worlds'],['backups','⛁','Backups'],['wl','✓','Whitelist'],['bans','⊘','Bans'],['an','▥','Analytics'],['net','⬡','Network Center'],['ai','✧','ITMC AI Assistant'],['act','≡','Activity Logs'],['set','⚙','Settings']];
let S=null,H=[],A=[],J=[],page='dash',range=24,hist=[],hi=-1,autoscroll=true,cid=0;
const toast=(t,e)=>{const d=document.createElement('div');d.className='toast'+(e?' err':'');d.textContent=t;$('#toasts').append(d);setTimeout(()=>d.remove(),4000)};
function setConn(ok,msg){$('#cd').className='dot'+(ok?'':' off');$('#ct').textContent=ok?'Backend verbunden':(msg||'Backend nicht erreichbar')}
async function api(p,body){const o=body===undefined?{}:{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)};let r;try{r=await fetch(p,o)}catch(e){setConn(false);throw new Error('Keine Verbindung zum Backend')}let d=null;try{d=await r.json()}catch(e){}if(r.status===401){login();throw new Error((d&&d.error)||'Nicht angemeldet')}if(!r.ok)throw new Error((d&&d.error)||'Fehler '+r.status);setConn(true);return d}
async function act(p,body,ok){try{const d=await api(p,body);toast(ok||'Erledigt.');await refresh();return d}catch(e){toast(e.message,1)}}
function ask(title,text,field,cb,label){$('#mt').textContent=title;$('#mx').textContent=text;$('#mf').innerHTML=field?`<input id="mi" placeholder="${field}" aria-label="${field}">`:'';$('#mo').textContent=label||'Bestätigen';$('#md').classList.add('open');if(field)$('#mi').focus();const close=()=>$('#md').classList.remove('open');$('#mc').onclick=close;$('#mo').onclick=()=>{const v=field?$('#mi').value:'';close();cb(v)}}
const up=s=>{s=s|0;return(s/86400|0)+'d '+(s%86400/3600|0)+'h '+(s%3600/60|0)+'m'},gb=m=>(m/1024).toFixed(1)+' GB';
const hue=n=>{let h=0;for(const c of n)h=(h*31+c.charCodeAt(0))%360;return`hsl(${h} 70% 70%)`};
const head=n=>`<div class="head" style="background:${hue(n)}">${esc(n[0]||'?').toUpperCase()}</div>`;
const pct=(a,b)=>b?Math.round(a/b*100):0;
const empty=(t,d)=>`<div class="empty"><b>${t}</b>${d||''}</div>`;
function chart(d,col,min,max){if(d.length<2)return'<div class="m" style="padding:30px 0;text-align:center;font-size:12px">Noch keine Verlaufsdaten. Das Backend sammelt alle 30 Sekunden einen Wert.</div>';const id='g'+(cid++),w=300,h=90,x=i=>i*w/(d.length-1),y=v=>h-6-(Math.min(max,Math.max(min,v))-min)/(max-min||1)*(h-14),p=d.map((v,i)=>(i?'L':'M')+x(i).toFixed(1)+' '+y(v).toFixed(1)).join('');return`<svg class="ch" viewBox="0 0 300 90" preserveAspectRatio="none"><defs><linearGradient id="${id}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${col}" stop-opacity=".35"/><stop offset="1" stop-color="${col}" stop-opacity="0"/></linearGradient></defs><path d="${p}L${w} ${h}L0 ${h}Z" fill="url(#${id})"/><path d="${p}" fill="none" stroke="${col}" stroke-width="2" vector-effect="non-scaling-stroke"/></svg>`}
const logc=l=>/\/ERROR\]/.test(l)?'e':/\/WARN\]/.test(l)?'w':/\/INFO\]/.test(l)?'':'i';
const logh=(a,f)=>a.filter(l=>!f||l.toLowerCase().includes(f.toLowerCase())).map(l=>`<div class="${logc(l)}">${esc(l)}</div>`).join('')||'<div class="m">Keine Zeilen.</div>';
const isAdmin=()=>S&&S.role==='admin';
const hr=()=>{const k=Date.now()/1000-range*3600;return H.filter(r=>r[0]>=k)};
const alerts=()=>{const a=[];if(!S)return a;if(!S.players.online)a.push(['bad','Server ist offline.']);if(S.system.cpu>90)a.push(['wn','Hohe CPU-Auslastung: '+S.system.cpu+' %.']);if(pct(S.system.ram_used,S.system.ram_total)>90)a.push(['wn','Hoher RAM-Verbrauch.']);if(pct(S.system.disk_used,S.system.disk_total)>90)a.push(['wn','Speicherplatz wird knapp.']);if(S.backup&&S.backup.result&&S.backup.result!=='success')a.push(['bad','Letztes Backup: '+S.backup.result]);return a};
const hero=()=>`<section class="hero"><span class="pill"><i class="dot" id="hd"></i> <span id="hst">–</span></span><h1>Willkommen zurück, <span id="hn">Admin</span></h1><p>Your Server. Your World. Your Control.</p><div class="hs"><div><small>Uptime</small><b id="hu">–</b></div><div><small>Spieler</small><b id="hp">–</b></div><div><small>Version</small><b id="hv">–</b></div><div style="cursor:pointer" id="ip" role="button" tabindex="0"><small>Adresse (kopieren)</small><b>10.100.123.54</b></div></div><svg viewBox="0 0 1200 90" preserveAspectRatio="none"><path fill="#0f2a22" d="M0 90V50h60V38h80V54h90V30h70V46h110V24h90V40h120V28h100V48h90V34h80V52h110V36h90V56h110V90z"/><path fill="#080D13" d="M0 90V70h100V62h120V74h140V60h110V72h160V58h120V70h130V64h120V90z"/></svg></section>`;
const pRow=n=>{const q=PP.find(x=>x.name===n),op=S.ops.includes(n),wl=S.whitelist.includes(n);return`<div class="row">${head(n)}<div>${esc(n)} ${op?'<span class="tag ok">OP</span>':''}${q?'<div class="m" style="font-size:11px">'+Math.round(q.x)+' '+Math.round(q.y)+' '+Math.round(q.z)+' · '+DN[q.dim]+'</div>':''}</div><div class="r">${q?'<button class="btn sm" data-m="'+esc(n)+'">Auf Karte</button>':''}<button class="btn sm" data-a="kick" data-n="${esc(n)}">Kick</button><button class="btn sm dng" data-a="ban" data-n="${esc(n)}">Ban</button><button class="btn sm" data-a="${op?'deop':'op'}" data-n="${esc(n)}">${op?'OP entziehen':'OP geben'}</button><button class="btn sm" data-a="${wl?'wl-rm':'wl-add'}" data-n="${esc(n)}">${wl?'Whitelist −':'Whitelist +'}</button></div></div>`};
const ctrl=()=>`<div class="qa"><button class="btn pri" data-s="start">▶ Starten</button><button class="btn" data-s="restart" data-c="1">↻ Neustart</button><button class="btn dng" data-s="stop" data-c="1">■ Stoppen</button><button class="btn" data-s="backup">⛁ Backup</button></div>`;
const unavail={plugins:['Vanilla kennt keine Plugins','Diese Seite wird nutzbar, wenn der Server auf Paper, Spigot oder Fabric wechselt.'],files:['Dateimanager nicht verfügbar','mcdash.py hat keinen Endpunkt für Dateizugriff. Das ist Absicht: Der Browser soll keine Dateien auf dem Server ändern können.'],net:['Nur ein Server vorhanden','Das Backend verwaltet einen einzelnen Server. Ein Netzwerk mit Proxy und mehreren Servern gibt es nicht.']};
const P={
dash:{h:()=>hero()+`<div class="grid g150" id="st"></div><div class="grid g290"><div class="card"><h3>CPU <span class="tag" id="v1"></span></h3><div id="c1"></div></div><div class="card"><h3>RAM <span class="tag" id="v2"></span></h3><div id="c2"></div></div><div class="card"><h3>Spielerentwicklung <span class="tag" id="v3"></span></h3><div id="c3"></div></div></div><div class="grid g290"><div class="card"><h3>Spieler online</h3><div id="pl"></div></div><div class="card"><h3>Letzte Events</h3><div id="ev"></div></div><div class="card"><h3>Konsole <button class="btn sm" data-go="console">Öffnen</button></h3><div class="con" id="cp"></div></div></div><div class="grid g290"><div class="card"><h3>Server Controls</h3>${ctrl()}</div><div class="card"><h3>Backup</h3><div id="bk"></div></div><div class="card"><h3>TPS und Ping</h3><p class="m">Vanilla liefert diese Werte nicht. Deshalb zeige ich sie nicht an, statt sie zu erfinden.</p></div></div>`,f(){const s=S,hh=hr();$('#hst').textContent=s.players.online?'Server online ('+s.players.state+')':'Server offline';$('#hd').className='dot'+(s.players.online?'':' off');$('#hn').textContent=s.name;$('#hu').textContent=up(s.system.uptime);$('#hp').textContent=s.players.count+' / '+s.players.max;$('#hv').textContent=s.players.version||'–';const sy=s.system,I=[['Players Online',s.players.count+' / '+s.players.max,pct(s.players.count,s.players.max)],['CPU',sy.cpu+' %',sy.cpu],['RAM',gb(sy.ram_used)+' / '+gb(sy.ram_total),pct(sy.ram_used,sy.ram_total)],['Disk',gb(sy.disk_used)+' / '+gb(sy.disk_total),pct(sy.disk_used,sy.disk_total)],['Uptime',up(sy.uptime),100],['Weltgröße',s.info.world_mb+' MB',100]];$('#st').innerHTML=I.map(x=>`<div class="card st"><small>${x[0]}</small><b>${esc(x[1])}</b><div class="bar"><i style="width:${Math.min(100,x[2])}%"></i></div></div>`).join('');$('#c1').innerHTML=chart(hh.map(r=>r[1]),'#70CFFF',0,100);$('#c2').innerHTML=chart(hh.map(r=>r[2]),'#B68CFF',0,100);$('#c3').innerHTML=chart(hh.map(r=>r[3]),'#8CFFA5',0,Math.max(5,s.players.max));$('#v1').textContent=sy.cpu+' %';$('#v2').textContent=pct(sy.ram_used,sy.ram_total)+' %';$('#v3').textContent=s.players.count;$('#pl').innerHTML=s.players.names.map(pRow).join('')||empty('Niemand online','Sobald jemand beitritt, erscheint er hier.');$('#ev').innerHTML=[...s.events].reverse().map(e=>`<div class="row"><span>${esc(e[1])}</span><span class="r">${esc(e[0])}</span></div>`).join('')||empty('Noch keine Events');$('#cp').innerHTML=logh(s.log.slice(-10));$('#bk').innerHTML=bkh()}},
map:{h:()=>`<h2 class="pg">World Map</h2><div class="fl"><button class="btn" id="mr">Neu laden</button><button class="btn" id="fs">Vollbild</button><button class="btn" id="mq"></button><button class="btn" id="ma"></button></div><div class="mg"><div class="card" style="padding:0;overflow:hidden"><iframe id="mf" title="BlueMap" allowfullscreen src="${msrc()}${MG?hashFor(MG):''}" style="width:100%;height:calc(100vh - 260px);min-height:380px;border:0;display:block"></iframe></div><div class="card"><h3>Spieler auf der Karte</h3><div id="mp"></div></div></div><p class="m" style="margin-top:8px">Die Karte kommt von BlueMap und wird über dieses Dashboard durchgereicht. Positionen liefert das Live-Skript, alle 5 Sekunden.</p>`,f(){$('#mp').innerHTML=PP.length?PP.map(p=>`<div class="row">${head(p.name)}<div>${esc(p.name)}<div class="m" style="font-size:11px">${Math.round(p.x)} ${Math.round(p.y)} ${Math.round(p.z)} · ${DN[p.dim]}</div></div><div class="r"><button class="btn sm" data-m="${esc(p.name)}">Zeigen</button></div></div>`).join(''):empty('Keine Positionen','Das Live-Skript liefert sie, sobald Spieler online sind.')},i(){MG=null;const lab=()=>{$('#mq').textContent='Quelle: '+(msrc()==='/bluemap/'?'über Dashboard':'direkt (Port 8101)')};lab();const al=()=>{$('#ma').textContent='Auto-Aktualisierung: '+(AR?AR+' s':'aus')};al();$('#ma').onclick=()=>{const o=[10,30,60,0];AR=o[(o.indexOf(AR)+1)%o.length];MC=0;try{localStorage.setItem('itmc_ar2',AR)}catch(e){}al()};MC=0;MT=setInterval(()=>{if(page!=='map'||!AR||msrc()!=='/bluemap/')return;if(++MC>=AR){MC=0;try{$('#mf').contentWindow.location.reload()}catch(e){}}},1000);$('#mq').onclick=()=>{try{localStorage.setItem('itmc_msrc',msrc()==='/bluemap/'?'direct':'proxy')}catch(e){}$('#mf').src=msrc();lab()};$('#mr').onclick=()=>{$('#mf').src=msrc()};$('#fs').onclick=()=>{const f=$('#mf');f.requestFullscreen&&f.requestFullscreen()}}},
ai:{h:()=>`<h2 class="pg">ITMC AI <span class="tag wn">lokal, regelbasiert</span></h2><div class="card"><div class="con" id="am" style="height:calc(100vh - 390px);min-height:220px;white-space:normal;color:var(--w);background:var(--bg2)"></div><div class="fl" style="margin-top:10px"><button class="btn" data-q="Log analysieren">Log analysieren</button><button class="btn" data-q="Performance prüfen">Performance</button><button class="btn" data-q="Wer ist online?">Spieler</button><button class="btn" data-q="Backup Status">Backup</button><button class="btn" data-q="Erkläre gamerule">Befehl erklären</button></div><div class="fl"><input id="aq" placeholder="Frage stellen, z. B. Warum laggt der Server?" aria-label="Frage"><button class="btn pri" id="as2">Senden</button></div></div><p class="m" style="margin-top:8px">Das ist kein KI-Modell. Der Assistent wertet Log und Systemdaten mit festen Regeln aus. Er führt nie ohne deine Bestätigung einen Befehl aus.</p>`,f(){},i(){const rd=()=>{if(!AIM.length)AIM.push({h:'Hallo! Ich analysiere das Log, prüfe die Performance und erkläre Minecraft-Befehle. Frag mich etwas oder nimm eine der Schaltflächen.'});$('#am').innerHTML=AIM.map(m=>`<div style="margin:6px 0;${m.u?'text-align:right':''}"><span style="display:inline-block;max-width:90%;padding:8px 12px;border-radius:12px;text-align:left;background:${m.u?'rgba(140,255,165,.18)':'var(--card)'}">${m.h}</span></div>`).join('');$('#am').scrollTop=1e9};const send=q=>{q=q.trim();if(!q)return;AIM.push({u:1,h:esc(q)},{h:ai(q)[0]});rd()};rd();$('#as2').onclick=()=>{send($('#aq').value);$('#aq').value=''};$('#aq').onkeydown=e=>{if(e.key==='Enter')$('#as2').click()};document.querySelectorAll('[data-q]').forEach(b=>b.onclick=()=>send(b.dataset.q));$('#am').onclick=e=>{const b=e.target.closest('[data-run]');if(b)ask('Befehl ausführen?','/'+b.dataset.run,null,()=>act('/api/command',{command:b.dataset.run},'Befehl gesendet.'))}}},
players:{h:()=>`<h2 class="pg">Players</h2><div class="fl"><input id="pf" placeholder="Spieler suchen" aria-label="Spieler suchen"></div><div class="grid g360"><div class="card"><h3>Online</h3><div id="po"></div></div><div class="card"><h3>Operatoren</h3><div id="pops"></div></div></div>`,f(){const q=($('#pf').value||'').toLowerCase(),fl=a=>a.filter(n=>n.toLowerCase().includes(q));$('#po').innerHTML=fl(S.players.names).map(pRow).join('')||empty('Keine Treffer');$('#pops').innerHTML=fl(S.ops).map(n=>`<div class="row">${head(n)}<span>${esc(n)}</span><div class="r"><button class="btn sm" data-a="deop" data-n="${esc(n)}">OP entziehen</button></div></div>`).join('')||empty('Keine Operatoren');},i(){$('#pf').oninput=()=>P.players.f()}},
console:{h:()=>`<h2 class="pg">Live Console</h2><div class="card" style="margin-bottom:12px"><h3>Befehlsbaukasten</h3><div class="fl"><input id="bs" placeholder="Befehl suchen" aria-label="Befehl suchen"><select id="bc" aria-label="Befehl" style="flex:2"></select></div><p class="m" id="bd" style="margin-bottom:8px"></p><div class="m" style="font-size:12px">Spieler auswählen (mehrere möglich, ● = online):</div><div id="bch" class="fl" style="margin-top:6px"></div><div id="bfd" class="fl"></div><div class="fl"><code id="bpv" style="flex:1;padding:7px 10px;background:var(--bg2);border-radius:9px;word-break:break-all"></code><button class="btn" id="bin">In Eingabe</button><button class="btn pri" id="brn">Ausführen</button></div><span class="m" id="bpm" style="font-size:12px"></span></div><div class="fl"><input id="lf" placeholder="Log filtern" aria-label="Log filtern"><button class="btn" id="ls">Auto-Scroll: an</button><button class="btn" id="ld">Log herunterladen</button><button class="btn" id="lc">Ansicht leeren</button></div><div class="con big" id="lg"></div><div class="fl" style="margin-top:10px"><input id="cmd" list="cl" placeholder="Befehl, z. B. list oder say Hallo" aria-label="Befehl"><datalist id="cl"><option value="list"><option value="say "><option value="save-all"><option value="whitelist list"><option value="time set day"><option value="weather clear"><option value="difficulty "></datalist><button class="btn pri" id="cs">Senden</button></div>`,f(){bch();if($('#lg').dataset.cleared)return;$('#lg').innerHTML=logh(S.log,$('#lf').value);if(autoscroll)$('#lg').scrollTop=1e9},i(){binit();const send=async()=>{const c=$('#cmd').value.trim();if(!c)return;hist.push(c);hi=hist.length;$('#cmd').value='';try{const d=await api('/api/command',{command:c});if(d.log)S.log=d.log;$('#lg').dataset.cleared='';P.console.f()}catch(e){toast(e.message,1)}};$('#cs').onclick=send;$('#cmd').onkeydown=e=>{if(e.key==='Enter')send();if(e.key==='ArrowUp'&&hi>0)$('#cmd').value=hist[--hi]||'';if(e.key==='ArrowDown'){hi=Math.min(hist.length,hi+1);$('#cmd').value=hist[hi]||''}};$('#lf').oninput=()=>P.console.f();$('#ls').onclick=()=>{autoscroll=!autoscroll;$('#ls').textContent='Auto-Scroll: '+(autoscroll?'an':'aus')};$('#lc').onclick=()=>{$('#lg').innerHTML='';$('#lg').dataset.cleared='1'};$('#ld').onclick=()=>{const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([S.log.join('\n')],{type:'text/plain'}));a.download='latest.log';a.click()}}},
control:{h:()=>`<h2 class="pg">Server Control</h2><div class="grid g360"><div class="card"><h3>Aktionen</h3>${ctrl()}<p class="m" style="margin-top:10px">Start, Stopp und Neustart brauchen die polkit-Regel auf dem Server. Fehlt sie, zeigt das Backend einen Fehler an.</p></div><div class="card"><h3>Nachricht an alle</h3><div class="fl"><input id="bc" placeholder="Text für /say" aria-label="Nachricht"><button class="btn pri" id="bcs">Senden</button></div><p class="m">Vor einem Neustart kannst du hier die Spieler warnen.</p></div></div><div class="card"><h3>Geplante Befehle</h3><div id="jb"></div><div class="fl" style="margin-top:10px"><input id="jc" placeholder="Befehl, z. B. save-all"><select id="jk"><option value="every">alle … Sekunden</option><option value="daily">täglich um (HH:MM)</option></select><input id="jv" placeholder="30 oder 03:30" style="max-width:130px"><button class="btn pri" id="ja">Hinzufügen</button></div><p class="m">Automatische Neustarts plane ich nicht, weil das Backend nur Befehle zeitplant. Wartungsmodus gibt es nicht.</p></div>`,f(){$('#jb').innerHTML=J.map(j=>`<div class="row"><code>${esc(j.command)}</code><span class="tag">${j.kind==='daily'?'täglich '+esc(j.at):'alle '+j.every+' s'}</span><div class="r"><button class="btn sm dng" data-jd="${esc(j.id)}">Löschen</button></div></div>`).join('')||empty('Keine geplanten Befehle','Lege unten einen an.')},async i(){$('#bcs').onclick=()=>{const t=$('#bc').value.trim();if(t){act('/api/command',{command:'say '+t},'Nachricht gesendet.');$('#bc').value=''}};$('#ja').onclick=async()=>{const k=$('#jk').value,v=$('#jv').value.trim();await act('/api/job/add',{command:$('#jc').value.trim(),kind:k,value:k==='every'?+v:v},'Befehl geplant.');await lj()}}},
wl:{h:()=>`<h2 class="pg">Whitelist</h2><div class="fl"><input id="wf" placeholder="Suchen oder neuen Namen eingeben" aria-label="Name"><button class="btn pri" id="wa">Hinzufügen</button></div><div class="card" id="wl"></div>`,f(){const q=($('#wf').value||'').toLowerCase();$('#wl').innerHTML=S.whitelist.filter(n=>n.toLowerCase().includes(q)).map(n=>`<div class="row">${head(n)}<span>${esc(n)}</span><div class="r"><button class="btn sm dng" data-a="wl-rm" data-n="${esc(n)}">Entfernen</button></div></div>`).join('')||empty('Keine Einträge','Whitelist ist leer oder nichts passt zur Suche.')},i(){$('#wf').oninput=()=>P.wl.f();$('#wa').onclick=()=>{const n=$('#wf').value.trim();act('/api/whitelist/add',{name:n},n+' hinzugefügt.')}}},
bans:{h:()=>`<h2 class="pg">Gebannte Spieler</h2><div class="fl"><input id="bn" placeholder="Name" aria-label="Name"><input id="br" placeholder="Grund"><button class="btn dng" id="bb">Bannen</button></div><div class="card" id="bl"></div><p class="m" style="margin-top:10px">Bans haben in Vanilla keine Dauer. Sie gelten, bis du entbannst.</p>`,f(){$('#bl').innerHTML=S.bans.map(b=>`<div class="row">${head(b.name)}<div>${esc(b.name)}<div class="m" style="font-size:12px">${esc(b.reason||'Kein Grund')}</div></div><div class="r"><button class="btn sm" data-a="pardon" data-n="${esc(b.name)}">Entbannen</button></div></div>`).join('')||empty('Niemand gebannt')},i(){$('#bb').onclick=()=>act('/api/player/ban',{name:$('#bn').value.trim(),reason:$('#br').value.trim()},'Gebannt.')}},
backups:{h:()=>`<h2 class="pg">Backups</h2><div class="grid g360"><div class="card"><h3>Status</h3><div id="bk"></div></div><div class="card"><h3>Aktion</h3><button class="btn pri" data-s="backup">⛁ Jetzt sichern</button><p class="m" style="margin-top:10px">Historie, Download und Wiederherstellen bietet das Backend nicht an. Der Zeitplan kommt vom systemd-Timer.</p></div></div>`,f(){$('#bk').innerHTML=bkh()}},
worlds:{h:()=>`<h2 class="pg">Worlds</h2><div class="card" id="wi"></div><p class="m" style="margin-top:10px">Laden, Entladen und Wechseln gibt es in Vanilla nicht.</p>`,f(){const i=S.info;$('#wi').innerHTML=[['Welt',i['level-name']],['Größe',i.world_mb+' MB'],['Schwierigkeit',i.difficulty],['Spielmodus',i.gamemode],['View Distance',i['view-distance']],['PvP',i.pvp],['Hardcore',i.hardcore]].map(k=>`<div class="kv"><span class="m">${k[0]}</span><span>${esc(k[1]||'–')}</span></div>`).join('')}},
an:{h:()=>`<h2 class="pg">Analytics</h2><div class="fl">${[1,6,24].map(r=>`<button class="btn" data-r="${r}">${r} h</button>`).join('')}<button class="btn" disabled>7 Tage</button><button class="btn" disabled>30 Tage</button></div><p class="m" style="margin-bottom:12px">Das Backend speichert nur 24 Stunden, und bei einem Neustart geht der Verlauf verloren.</p><div class="grid g150" id="as"></div><div class="grid g360"><div class="card"><h3>CPU</h3><div id="a1"></div></div><div class="card"><h3>RAM</h3><div id="a2"></div></div><div class="card"><h3>Spieler</h3><div id="a3"></div></div></div>`,f(){const h=hr(),av=a=>a.length?(a.reduce((x,y)=>x+y,0)/a.length).toFixed(1):'–',mx=a=>a.length?Math.max(...a):'–';const c=h.map(r=>r[1]),m=h.map(r=>r[2]),p=h.map(r=>r[3]);$('#as').innerHTML=[['Ø Spieler',av(p)],['Peak Spieler',mx(p)],['Ø CPU',av(c)+' %'],['Peak RAM',mx(m)+' %']].map(x=>`<div class="card st"><small>${x[0]}</small><b>${x[1]}</b></div>`).join('');$('#a1').innerHTML=chart(c,'#70CFFF',0,100);$('#a2').innerHTML=chart(m,'#B68CFF',0,100);$('#a3').innerHTML=chart(p,'#8CFFA5',0,Math.max(5,...p))},i(){document.querySelectorAll('[data-r]').forEach(b=>b.onclick=()=>{range=+b.dataset.r;P.an.f()})}},
act:{h:()=>`<h2 class="pg">Activity Logs</h2><div class="fl"><input id="af" placeholder="Aktivität suchen" aria-label="Aktivität suchen"></div><div class="card" id="al"></div>`,f(){const q=($('#af').value||'').toLowerCase();$('#al').innerHTML=[...A].reverse().filter(e=>e[1].toLowerCase().includes(q)).map(e=>`<div class="row"><span class="tag">${esc(e[0])}</span><span>${esc(e[1])}</span></div>`).join('')||empty('Keine Einträge')},i(){$('#af').oninput=()=>P.act.f()}},
set:{h:()=>`<h2 class="pg">Settings</h2><div class="grid g360"><div class="card"><h3>Konto</h3><div id="sa"></div></div><div class="card"><h3>Servereinstellungen (nur lesen)</h3><div id="si"></div></div></div><p class="m">Benutzer, Rollen, 2FA und Benachrichtigungen verwaltet das Backend nicht. Das Design stellst du oben rechts um.</p>`,f(){$('#sa').innerHTML=[['Name',S.name],['Rolle',S.role]].map(k=>`<div class="kv"><span class="m">${k[0]}</span><span>${esc(k[1])}</span></div>`).join('');$('#si').innerHTML=Object.entries(S.info).map(k=>`<div class="kv"><span class="m">${esc(k[0])}</span><span>${esc(k[1]||'–')}</span></div>`).join('')}}};
function bkh(){const b=S.backup||{};return[['Ergebnis',b.result||'–'],['Letztes',b.last||'–'],['Läuft gerade',b.state==='active'?'ja':'nein'],['Nächstes',b.next||'–']].map(k=>`<div class="kv"><span class="m">${k[0]}</span><span>${esc(k[1])}</span></div>`).join('')}
let PP=[],MG=null;const msrc=()=>{try{return localStorage.getItem('itmc_msrc')==='direct'?'http://'+location.hostname+':8101/':'/bluemap/'}catch(e){return'/bluemap/'}};
let AR=(()=>{try{const v=parseInt(localStorage.getItem('itmc_ar2'));return isNaN(v)?30:v}catch(e){return 30}})(),MT=null,MC=0;
const DN={overworld:'Overworld',nether:'Nether',end:'End'};
const hashFor=p=>'#'+p.dim+':'+Math.round(p.x)+':'+Math.round(p.y)+':'+Math.round(p.z)+':150:0:0.6:0:0:perspective';
function fm(n){const p=PP.find(x=>x.name===n);if(!p)return toast('Keine Position für '+n,1);if(page==='map'){try{$('#mf').contentWindow.location.hash=hashFor(p)}catch(e){$('#mf').src=msrc()+hashFor(p)}}else{MG=p;go('map')}}
async function lp(){const o=[];for(const m of['overworld','nether','end']){try{const r=await fetch('/bluemap/maps/'+m+'/live/players.json',{cache:'no-store'});if(!r.ok)continue;const d=await r.json();(d.players||[]).forEach(p=>o.push({name:p.name,dim:m,x:p.position.x,y:p.position.y,z:p.position.z}))}catch(e){}}PP=o;if(page==='map'||page==='players'||page==='dash')P[page].f()}
let AIM=[];const CMD={list:'Zeigt die Spieler, die gerade online sind.',say:'say <Text> schickt eine Nachricht an alle.',tp:'tp <Spieler> <Ziel> teleportiert, auch mit Koordinaten: tp Name x y z.',gamemode:'gamemode survival, creative, adventure oder spectator [Spieler] ändert den Spielmodus.',give:'give <Spieler> <Item> [Anzahl] gibt Items.',time:'time set day, night oder eine Zahl stellt die Tageszeit.',weather:'weather clear, rain oder thunder [Sekunden] ändert das Wetter.',difficulty:'difficulty peaceful, easy, normal oder hard stellt die Schwierigkeit ein.',whitelist:'whitelist add oder remove <Name>, whitelist on, off oder list verwaltet die Whitelist.',ban:'ban <Name> [Grund] sperrt einen Spieler. pardon <Name> hebt die Sperre auf.',kick:'kick <Name> [Grund] wirft einen Spieler vom Server.',op:'op <Name> gibt Operatorrechte, deop entzieht sie.','save-all':'save-all speichert die Welt sofort.',gamerule:'gamerule <Regel> <Wert>, zum Beispiel gamerule keepInventory true.',seed:'seed zeigt den Weltseed.',kill:'kill [Ziel] entfernt Entitäten, ohne Ziel dich selbst.',effect:'effect give <Ziel> <Effekt> [Sekunden] [Stärke] gibt einen Statuseffekt.',xp:'xp add <Spieler> <Menge> [points oder levels] gibt Erfahrung.',clear:'clear <Spieler> leert das Inventar.',stop:'stop beendet den Server. Das Dashboard sperrt ihn, nutze die Serversteuerung.'};
function ai(q){const t=q.toLowerCase(),s=S;if(!s)return['Ich habe noch keine Daten vom Backend.'];const L=s.log,sy=s.system,rp=pct(sy.ram_used,sy.ram_total),dp=pct(sy.disk_used,sy.disk_total),run=c=>`<br><button class="btn sm" data-run="${esc(c)}" style="margin-top:6px">▶ ${esc(c)} ausführen</button>`,bad=L.filter(l=>/\/ERROR\]|Exception|OutOfMemory/.test(l)),warn=L.filter(l=>/\/WARN\]/.test(l)),lag=L.filter(l=>/Can't keep up|overloaded/.test(l)),sh=l=>esc(l.length>150?l.slice(0,150)+'…':l);
const k=/befehl|erkl|was macht|\//.test(t)&&Object.keys(CMD).find(c=>new RegExp('(^|[^a-z-])'+c+'($|[^a-z-])').test(t));
if(k)return['<b>'+k+'</b>: '+esc(CMD[k])+(k==='list'||k==='save-all'?run(k):'')];
if(/log|fehler|error|analys|problem|exception/.test(t)){let r='Ich habe die letzten '+L.length+' Logzeilen geprüft: <b>'+bad.length+' Fehler</b>, <b>'+warn.length+' Warnungen</b>.';if(bad.length)r+='<br><br>Letzte Fehler:<br>'+bad.slice(-3).map(sh).join('<br>');else if(warn.length)r+='<br><br>Letzte Warnungen:<br>'+warn.slice(-3).map(sh).join('<br>');const ex=[];if(lag.length)ex.push('Tick-Lag ('+lag.length+'×): Der Server kommt mit der Berechnung nicht hinterher. Oft hilft eine kleinere view-distance oder mehr CPU.');if(L.some(l=>/OutOfMemory/.test(l)))ex.push('OutOfMemory: Java hat zu wenig Arbeitsspeicher. Erhöhe -Xmx im Startskript.');if(L.some(l=>/Address already in use|Failed to bind/.test(l)))ex.push('Port belegt: Ein anderes Programm nutzt den Serverport.');if(L.some(l=>/moved too quickly|moved wrongly/.test(l)))ex.push('„moved too quickly“ entsteht meist durch Lag oder Teleports, selten durch Cheats.');r+=ex.length?'<br><br>'+ex.join('<br>'):(bad.length||warn.length?'':'<br>Alles ruhig.');return[r]}
if(/perform|lag|tps|langsam|cpu|ram|speicher|disk/.test(t)){const tip=[];if(sy.cpu>80)tip.push('Die CPU ist stark ausgelastet.');if(rp>90)tip.push('Der RAM ist fast voll.');if(dp>90)tip.push('Der Speicherplatz wird knapp.');if(lag.length)tip.push('Senke view-distance in der server.properties (zum Beispiel auf 8) und starte den Server neu.');return['CPU <b>'+sy.cpu+' %</b>, RAM <b>'+rp+' %</b> ('+gb(sy.ram_used)+' von '+gb(sy.ram_total)+'), Disk <b>'+dp+' %</b>. Uptime '+up(sy.uptime)+'. Tick-Lag-Meldungen im Log: <b>'+lag.length+'</b>. view-distance: '+esc(s.info['view-distance']||'?')+'.<br><br>'+(tip.length?tip.join('<br>'):'Keine Auffälligkeiten.')+'<br><br>TPS misst Vanilla nicht, deshalb nenne ich sie nicht.']}
if(/spieler|online|wer ist/.test(t)){const n=s.players.names;return[n.length?'Online ('+n.length+' von '+s.players.max+'): '+n.map(esc).join(', ')+run('list'):'Gerade ist niemand online. Es gibt '+s.players.max+' Plätze.'+run('list')]}
if(/backup|sicher/.test(t)){const b=s.backup||{};return['Backup: Ergebnis <b>'+esc(b.result||'–')+'</b>, letztes '+esc(b.last||'–')+', nächstes '+esc(b.next||'–')+'.']}
if(/plugin|mod|konflikt/.test(t))return['Dein Server ist Vanilla und kennt keine Plugins. Plugin-Konflikte gibt es dort nicht.'];
if(/konfig|einstell|properties|config/.test(t))return['Aktuelle Einstellungen:<br>'+Object.entries(s.info).map(e=>esc(e[0])+': '+esc(e[1]||'–')).join('<br>')+'<br><br>Ändern kannst du sie in der server.properties auf der VM. Danach braucht der Server einen Neustart.'];
if(/bluemap|karte|map/.test(t))return['Die Karte findest du unter World Map. Sie läuft über BlueMap auf der VM.'];
return['Das habe ich nicht verstanden. Frag mich nach dem Log, der Performance, den Spielern, dem Backup oder schreib „erkläre gamerule“.']}
let lgo=0;
function login(){if(lgo)return;lgo=1;$('#lm').classList.add('open');$('#lu').focus()}
async function dologin(){try{await api('/api/login',{user:$('#lu').value.trim(),password:$('#lp').value});$('#lp').value='';$('#lm').classList.remove('open');lgo=0;toast('Angemeldet.');S=null;await refresh();go(page)}catch(e){$('#lmt').textContent=e.message}}
const DANGER=/^(stop|op|deop|ban|ban-ip|kill|reload|whitelist off|save-off)(\s|$)/;
const CMDS={
Spieler:['gamemode|Spielmodus ändern|C=survival,creative,adventure,spectator;P?','give|Item geben|P;T=Item (z. B. diamond);N=Anzahl?','clear|Inventar leeren|P;T=Item?','effect give|Effekt geben|P;T=Effekt (z. B. speed);N=Sekunden?;N=Stärke?','effect clear|Effekte entfernen|P;T=Effekt?','xp add|Erfahrung geben|P;N=Menge;C=points,levels','xp set|Erfahrung setzen|P;N=Menge;C=points,levels','enchant|Verzaubern|P;T=Verzauberung;N=Stufe?','tp|Zu Spieler teleportieren|P;P=2','tp|Zu Koordinaten teleportieren|P;N=x;N=y;N=z','kill|Spieler töten|P','spawnpoint|Spawnpunkt setzen|P;N=x?;N=y?;N=z?','msg|Private Nachricht|P;T=Text','advancement grant|Alle Erfolge geben|P;C=everything','recipe give|Alle Rezepte geben|P;C=*','tag add|Tag setzen|P;T=Tag','data get entity|Spielerdaten lesen|P;T=Pfad (z. B. Pos)?','list|Spieler anzeigen|','list uuids|Spieler mit UUID|'],
Verwaltung:['kick|Rauswerfen|P;T=Grund?','ban|Sperren|P;T=Grund?','pardon|Entsperren|P','op|Operator geben|P','deop|Operator entziehen|P','whitelist add|Whitelist hinzufügen|P','whitelist remove|Von Whitelist entfernen|P','whitelist list|Whitelist anzeigen|','whitelist on|Whitelist einschalten|','whitelist off|Whitelist ausschalten|','whitelist reload|Whitelist neu laden|','banlist|Bannliste|C=players,ips','ban-ip|IP sperren|T=IP;T=Grund?','pardon-ip|IP entsperren|T=IP'],
Welt:['time set|Zeit setzen|C=day,noon,night,midnight','time add|Zeit addieren|N=Ticks','weather|Wetter ändern|C=clear,rain,thunder;N=Dauer (Sekunden)?','difficulty|Schwierigkeit|C=peaceful,easy,normal,hard','defaultgamemode|Standard-Spielmodus|C=survival,creative,adventure,spectator','gamerule|Spielregel setzen|T=Regel (z. B. keepInventory);T=Wert (true/false)','setworldspawn|Weltspawn setzen|N=x?;N=y?;N=z?','worldborder set|Weltgrenze setzen|N=Größe;N=Sekunden?','worldborder get|Weltgrenze anzeigen|','worldborder center|Weltgrenze Mitte|N=x;N=z','setblock|Block setzen|N=x;N=y;N=z;T=Block (z. B. stone)','fill|Bereich füllen|N=x1;N=y1;N=z1;N=x2;N=y2;N=z2;T=Block','summon|Wesen erzeugen|T=Wesen (z. B. cow);N=x?;N=y?;N=z?','kill|Wesen entfernen|T=Auswahl (z. B. @e[type=zombie])','seed|Seed anzeigen|','forceload query|Geladene Chunks anzeigen|','forceload remove all|Alle Chunks freigeben|'],
Server:['say|An alle senden|T=Text','save-all|Welt speichern|','save-all flush|Welt sofort speichern|','save-on|Automatisches Speichern an|','save-off|Automatisches Speichern aus|','reload|Datenpakete neu laden|','datapack list|Datenpakete anzeigen|','tps|TPS anzeigen|','mspt|Tick-Dauer anzeigen|','version|Serverversion|','plugins|Plugins anzeigen|','spark tps|spark: TPS|','spark healthreport|spark: Gesundheitsbericht|','spark profiler start|spark: Profiler starten|','spark profiler stop|spark: Profiler stoppen|','help|Hilfe|T=Seite?','stop|Server stoppen (vom Dashboard gesperrt)|']};
const parseC=s=>{const[c,d,ps]=s.split('|');return{c,d,ps:(ps?ps.split(';'):[]).map(t=>{const o=t.endsWith('?');if(o)t=t.slice(0,-1);return{k:t[0],r:t.slice(1).replace(/^=/,''),o}})}};
const ALLC=Object.entries(CMDS).flatMap(([k,a])=>a.map(x=>({cat:k,...parseC(x)})));
let CUR=null,SEL=new Set();
function bl(e,sel,gv){if(!e)return{l:[],m:'Wähle einen Befehl.'};let m='';const fv=e.ps.map((p,i)=>{if(p.k==='P'&&p.r!=='2')return'@@P';const v=(gv(i)||'').trim();if(!v&&!p.o&&!m)m=(p.k==='P'?'Ziel':p.k==='C'?'Auswahl':p.r)+' fehlt';return v});const pi=e.ps.find(p=>p.k==='P'&&p.r!=='2');const mk=n=>[e.c,...fv.map(x=>x==='@@P'?n:x)].filter(x=>x!=='').join(' ');if(pi&&sel.length)return{l:sel.map(mk),m};if(pi&&!pi.o&&!m)m='Spieler wählen';return{l:[mk('')],m}}
function bsel(){const q=($('#bs').value||'').toLowerCase();let h='<option value="">Befehl wählen …</option>';for(const k of Object.keys(CMDS)){const o=ALLC.map((c,i)=>[c,i]).filter(([c])=>c.cat===k&&(c.c+' '+c.d).toLowerCase().includes(q)).map(([c,i])=>`<option value="${i}">${esc(c.c)} · ${esc(c.d)}</option>`).join('');if(o)h+=`<optgroup label="${k}">${o}</optgroup>`}$('#bc').innerHTML=h}
function bch(){const el=$('#bch');if(!el||!S)return;const ns=[...new Set([...S.players.names,...S.whitelist])];el.innerHTML=['@a',...ns].map(n=>`<button class="btn sm${SEL.has(n)?' pri':''}" data-pc="${esc(n)}">${n==='@a'?'Alle (@a)':esc(n)}${S.players.names.includes(n)?' ●':''}</button>`).join('')}
function bpv(){const r=bl(CUR,[...SEL],i=>{const el=$('#bf'+i);return el?el.value:''});$('#bpv').textContent=CUR?(r.l.join('  ·  ')||'–'):'Wähle einen Befehl.';$('#bpm').textContent=CUR?r.m:'';$('#brn').disabled=!!r.m||!r.l.length;$('#bin').disabled=!r.l.length;return r}
function bform(){const e=CUR;$('#bd').textContent=e?e.c+': '+e.d:'';const ns=[...new Set([...S.players.names,...S.whitelist])];$('#bfd').innerHTML=e?e.ps.map((p,i)=>{if(p.k==='P'&&p.r!=='2')return'';const lb=esc(p.o?p.r+' (optional)':p.r);if(p.k==='P')return`<select id="bf${i}" aria-label="Ziel">${ns.map(n=>`<option>${esc(n)}</option>`).join('')}</select>`;if(p.k==='C')return`<select id="bf${i}" aria-label="Auswahl">${p.o?'<option value=""></option>':''}${p.r.split(',').map(c=>`<option>${esc(c)}</option>`).join('')}</select>`;return`<input id="bf${i}" type="${p.k==='N'?'number':'text'}" step="any" placeholder="${lb}" aria-label="${lb}">`}).join(''):'';document.querySelectorAll('#bfd [id^=bf]').forEach(el=>{el.oninput=bpv;el.onchange=bpv});bpv()}
async function brun(){const r=bpv();if(r.m||!r.l.length)return toast(r.m||'Nichts zu senden',1);const go=async()=>{for(const c of r.l){try{const d=await api('/api/command',{command:c});if(d.log)S.log=d.log}catch(e){toast(e.message,1);break}}toast(r.l.length+' Befehl(e) gesendet.');$('#lg').dataset.cleared='';P.console.f()};if(DANGER.test(CUR.c)||r.l.length>3)ask('Ausführen?',r.l.join('\n'),null,go);else go()}
function binit(){bsel();$('#bs').oninput=bsel;$('#bc').onchange=()=>{CUR=$('#bc').value===''?null:ALLC[+$('#bc').value];bform()};$('#bin').onclick=()=>{const r=bpv();if(r.l[0]){$('#cmd').value=r.l[0];$('#cmd').focus()}};$('#brn').onclick=brun;bch();bform()}
async function lj(){try{J=await api('/api/jobs');if(page==='control')P.control.f()}catch(e){}}
function go(p){clearInterval(MT);page=p;document.querySelectorAll('nav button').forEach(b=>b.classList.toggle('on',b.dataset.p===p));const v=$('#view');if(unavail[p]){v.innerHTML=`<h2 class="pg">${NAV.find(n=>n[0]===p)[2]}</h2><div class="card">${empty(unavail[p][0],unavail[p][1])}</div>`;return}v.innerHTML=S?P[p].h():'<div class="sk"></div>';if(!S)return;P[p].f();P[p].i&&P[p].i();if(p==='dash'){$('#ip').onclick=()=>{try{navigator.clipboard.writeText('10.100.123.54')}catch(e){}toast('Adresse kopiert.')}}if(p==='act')la();if(p==='control')lj();if(p==='console')$('#lg').scrollTop=1e9}
async function la(){try{A=await api('/api/activity');if(page==='act')P.act.f()}catch(e){}}
async function refresh(){try{S=await api('/api/state');$('#nm').textContent=S.name;$('#rl').textContent=S.role+' · '+(S.players.online?'online':'offline');$('#av').textContent=(S.name[0]||'?').toUpperCase();$('#fb').textContent='Backup: '+(S.backup&&S.backup.result||'–');const al=alerts();$('#nc').textContent=al.length;if(!document.querySelector('#view [data-built]')&&!unavail[page]){const v=$('#view');if(v.querySelector('.sk')||!v.innerHTML){go(page);return}}if(!unavail[page]){const ae=document.activeElement;P[page].f()}}catch(e){if(!S)$('#view').innerHTML=`<div class="card">${empty('Backend nicht erreichbar',esc(e.message)+'. Läuft mcdash.py und ist der SSH-Tunnel offen?')}</div>`}}
async function lh(){try{H=await api('/api/history');if(S&&(page==='dash'||page==='an'))P[page].f()}catch(e){}}
$('#nav').innerHTML=NAV.map(n=>`<button data-p="${n[0]}"><span class="ic">${n[1]}</span><span class="t">${n[2]}</span></button>`).join('');
document.addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if(b.dataset.p)return go(b.dataset.p);if(b.dataset.go)return go(b.dataset.go);if(b.dataset.m)return fm(b.dataset.m);if(b.dataset.pc){const n=b.dataset.pc;SEL.has(n)?SEL.delete(n):SEL.add(n);bch();bpv();return}if(b.dataset.jd)return act('/api/job/delete',{id:b.dataset.jd},'Gelöscht.').then(lj);const s=b.dataset.s;if(s){const run=()=>act('/api/server/'+s,{},'Befehl „'+s+'“ gesendet.');return b.dataset.c?ask('Server '+(s==='stop'?'stoppen':'neustarten')+'?','Spieler werden getrennt. Bitte bestätigen.',null,run):run()}const a=b.dataset.a,n=b.dataset.n;if(!a)return;if(a==='kick'||a==='ban')return ask((a==='ban'?'Bannen: ':'Kicken: ')+n,'Optional einen Grund angeben.','Grund',r=>act('/api/player/'+a,{name:n,reason:r},n+' wurde '+(a==='ban'?'gebannt':'gekickt')+'.'),a==='ban'?'Bannen':'Kicken');if(a==='wl-add'||a==='wl-rm')return act('/api/whitelist/'+(a==='wl-add'?'add':'remove'),{name:n},'Whitelist aktualisiert.');act('/api/player/'+a,{name:n},'Erledigt.')});
$('#ll').onclick=dologin;$('#lp').onkeydown=e=>{if(e.key==='Enter')dologin()};$('#lo').onclick=async()=>{try{await api('/api/logout',{})}catch(e){}S=null;$('#lmt').textContent='Du bist abgemeldet.';login()};
$('#tg').onclick=()=>$('#app').classList.toggle('mini');
$('#th').onclick=()=>{const r=document.documentElement;r.dataset.theme=getComputedStyle(r).colorScheme==='light'?'dark':'light'};
$('#bell').onclick=()=>{const a=alerts();ask('Benachrichtigungen',a.length?a.map(x=>'• '+x[1]).join('\n'):'Alles in Ordnung: keine Warnungen.',null,()=>{},'OK')};
$('#q').onkeydown=e=>{if(e.key==='Enter'){const v=e.target.value.toLowerCase(),n=NAV.find(n=>n[2].toLowerCase().includes(v));if(n){go(n[0]);e.target.value=''}else toast('Keine Seite gefunden.',1)}};
addEventListener('keydown',e=>{if((e.ctrlKey||e.metaKey)&&e.key==='k'){e.preventDefault();$('#q').focus()}if(e.key==='Escape')$('#md').classList.remove('open')});
$('#view').innerHTML='<div class="sk"></div>';
refresh().then(()=>go('dash'));lh();setInterval(refresh,5000);setInterval(lh,30000);lp();setInterval(lp,5000);
</script>
</body>
</html>

ITMC_HTML
echo "index.html: $(wc -c < "$D/index.html") Bytes"
echo "== 2/6 Backend für die Karte erweitern"
if [ -f "$D/mcdash.py.bak" ]; then cp "$D/mcdash.py.bak" "$D/mcdash.py"; else cp "$D/mcdash.py" "$D/mcdash.py.bak"; fi
python3 - "$D/mcdash.py" <<'ITMC_PY'
import sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
if "_bluemap" in s:
    print("mcdash.py ist schon gepatcht")
    sys.exit(0)
method = '''    def _bluemap(self):
        import urllib.request, urllib.error
        p = self.path[len("/bluemap"):] or "/"
        if ".." in p:
            self.send_response(400); self.send_header("Content-Length", "0"); self.end_headers(); return
        try:
            r = urllib.request.urlopen(urllib.request.Request("http://127.0.0.1:8101" + p, headers={"Accept-Encoding": self.headers.get("Accept-Encoding", "")}), timeout=300)
        except urllib.error.HTTPError as e:
            r = e
        except Exception:
            body = "BlueMap ist nicht erreichbar. Laeuft es auf der VM (Port 8101)?".encode()
            self.send_response(502); self.send_header("Content-Length", str(len(body))); self.end_headers(); self.wfile.write(body); return
        hdr = r.headers
        self.send_response(r.status if hasattr(r, "status") else r.code)
        for k in ("Content-Type", "Content-Encoding", "Cache-Control"):
            if hdr.get(k):
                self.send_header(k, hdr.get(k))
        if (hdr.get("Content-Type") or "").startswith("text/event-stream"):
            self.send_header("Cache-Control", "no-cache")
            self.end_headers()
            try:
                while True:
                    chunk = r.read1(4096)
                    if not chunk:
                        break
                    self.wfile.write(chunk); self.wfile.flush()
            except Exception:
                pass
            return
        body = r.read()
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

'''
hook = '''        if self.path == "/bluemap":
            self.send_response(302); self.send_header("Location", "/bluemap/"); self.send_header("Content-Length", "0"); self.end_headers(); return
        if self.path.startswith("/bluemap/"):
            if not role:
                return self._err(401, "Nicht angemeldet")
            return self._bluemap()
'''
needle = "    def do_GET(self):\n"
i = s.find(needle)
if i < 0:
    print("FEHLER: do_GET nicht gefunden, mcdash.py bleibt unveraendert")
    sys.exit(1)
rl = "        role = self._role()\n"
j = s.find(rl, i)
if j < 0:
    print("FEHLER: Rollenpruefung in do_GET nicht gefunden, mcdash.py bleibt unveraendert")
    sys.exit(1)
j += len(rl)
new = s[:i] + method + s[i:j] + hook + s[j:]
compile(new, p, "exec")
open(p, "w", encoding="utf-8").write(new)
print("mcdash.py gepatcht: /bluemap/ wird durchgereicht (nur mit Anmeldung)")
ITMC_PY
echo "== 3/6 Dashboard installieren und neu starten"
( cd "$D" && sudo bash install.sh )
echo "== 4/6 BlueMap neu starten"
if [ -d "$B" ]; then
  sed -i 's/^sse-enabled:.*/sse-enabled: true/' "$B/config/webserver.conf"
  sed -i 's|"Cache-Control": "public, max-age=[0-9]*[^"]*"|"Cache-Control": "public, max-age=10"|' "$B/config/webserver.conf"
  pkill -f "[b]luemap-cli.jar"; sleep 2
  ( cd "$B" && setsid nohup java -Xmx1500M -jar bluemap-cli.jar -r -u -w > bluemap.log 2>&1 < /dev/null & )
  sleep 20
else
  echo "Ordner $B fehlt, BlueMap wird übersprungen."
fi
echo "== 5/6 Port 8101 von außen sperren"
sudo iptables -C INPUT -p tcp --dport 8101 ! -i lo -j DROP 2>/dev/null || sudo iptables -I INPUT -p tcp --dport 8101 ! -i lo -j DROP
echo "== 6/6 Live-Spieler auf der Karte starten"
cat > "$B/itmc-live.py" <<'ITMC_LIVE'
#!/usr/bin/env python3
# ITMC Live-Spieler fuer BlueMap: fragt Positionen ueber das Dashboard ab (ohne RCON)
import json, os, re, time, urllib.request

API = "http://127.0.0.1:8080"
ROOT = os.path.expanduser("~/bluemap/web/maps")
INTERVAL = 5
MAPS = (("overworld", "minecraft:overworld"), ("nether", "minecraft:the_nether"), ("end", "minecraft:the_end"))


def call(path, body=None):
    data = None if body is None else json.dumps(body).encode()
    req = urllib.request.Request(API + path, data=data, headers={"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=10) as r:
        return json.loads(r.read().decode())


def log_lines():
    return call("/api/state").get("log", [])


def write(players):
    for name, dim in MAPS:
        base = os.path.join(ROOT, name)
        if not os.path.isdir(base):
            continue
        os.makedirs(os.path.join(base, "live"), exist_ok=True)
        path = os.path.join(base, "live", "players.json")
        tmp = path + ".tmp"
        with open(tmp, "w") as f:
            json.dump({"players": [x["p"] for x in players if x["dim"] == dim]}, f)
        os.replace(tmp, path)


def poll():
    call("/api/command", {"command": "list uuids"})
    time.sleep(0.6)
    online = []
    for line in reversed(log_lines()):
        m = re.search(r"players online: (.*)$", line)
        if m:
            online = re.findall(r"(\w{3,16}) \(([0-9a-f-]{36})\)", m.group(1))
            break
    for n, _ in online:
        call("/api/command", {"command": "data get entity %s Pos" % n})
        call("/api/command", {"command": "data get entity %s Dimension" % n})
    time.sleep(0.8)
    lines = log_lines()
    num = r"(-?[\d.eE+-]+)d"
    out = []
    for n, u in online:
        pos = dim = None
        for line in reversed(lines):
            if pos is None:
                m = re.search(re.escape(n) + r" has the following entity data: \[%s, %s, %s\]" % (num, num, num), line)
                if m:
                    pos = [float(v) for v in m.groups()]
            if dim is None:
                m = re.search(re.escape(n) + r' has the following entity data: "([a-z_:]+)"', line)
                if m:
                    dim = m.group(1)
            if pos and dim:
                break
        if pos and dim:
            out.append({"dim": dim, "p": {"uuid": u, "name": n, "foreign": False,
                "position": {"x": pos[0], "y": pos[1], "z": pos[2]},
                "rotation": {"pitch": 0, "yaw": 0, "roll": 0}}})
    return out


def ensure_job():
    try:
        if not any(j.get("command") == "save-all" for j in call("/api/jobs")):
            call("/api/job/add", {"command": "save-all", "kind": "every", "value": 60})
            print("Job angelegt: save-all alle 60 Sekunden", flush=True)
    except Exception as e:
        print("Job nicht angelegt:", e, flush=True)


if __name__ == "__main__":
    ensure_job()
    print("Live-Spieler laufen. Intervall %s s" % INTERVAL, flush=True)
    while True:
        t = time.time()
        try:
            write(poll())
        except Exception as e:
            print("Fehler:", e, flush=True)
            try:
                write([])
            except Exception:
                pass
        time.sleep(max(1, INTERVAL - (time.time() - t)))
ITMC_LIVE
pkill -f "[i]tmc-live.py"
setsid nohup python3 "$B/itmc-live.py" > "$B/live.log" 2>&1 < /dev/null &
sleep 12
echo
echo "== Prüfung"
echo "Dashboard:    $(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/api/state)  (erwartet 200)"
echo "Karte:        $(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/bluemap/)  (erwartet 200)"
echo "KI-Seite:     $(grep -c 'ITMC AI' /opt/mcdash/index.html)  (erwartet 1)"
echo "Live-Spieler: $(cat "$B/web/maps/overworld/live/players.json" 2>/dev/null | head -c 200)"
echo "Live-Log:     $(tail -2 "$B/live.log" | tr '\n' ' ')"
echo "Fertig. Öffne http://localhost:8080 und drücke Strg + F5."
