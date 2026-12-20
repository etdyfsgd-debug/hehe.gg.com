<title>Roblox Studio AI Assistant</title>
<meta name="claude:search" content="Roblox Luau script generator and fixer powered by Claude. Describe a feature, get a ready script, fix errors, explain code, save scripts, publish them to a community with likes and comments. Arabic and English, dark purple interface, works for Roblox Studio Lite on phone and Roblox Studio.">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;600;700&family=JetBrains+Mono:wght@400;600&family=Space+Grotesk:wght@500;700&display=swap">
<style>
/* Layout: fixed sidebar + one working column. Palette: ink black with violet; one accent. */
:root{--bg:#0a0812;--panel:#130f20;--panel2:#1a1529;--line:#2b2444;--fg:#eceaf8;--muted:#a199bf;--accent:#8b5cf6;--accent-strong:#7c3aed;--accent-soft:#c4b5fd;--good:#34d399;--bad:#fb7185;--warn:#fbbf24;--r:10px;--ui:"Space Grotesk","Cairo",system-ui,sans-serif;--mono:"JetBrains Mono",ui-monospace,Menlo,Consolas,monospace;color-scheme:dark}
*{box-sizing:border-box}
html{scroll-behavior:smooth}
body{background:var(--bg);color:var(--fg);font:15px/1.65 var(--ui);margin:0;overflow-x:hidden}
body::before{content:"";position:fixed;inset:0 0 auto;height:env(safe-area-inset-top,0px);background:var(--panel);z-index:60}
a{color:var(--accent-soft)}
h1,h2,h3{font-weight:700;line-height:1.25;margin:0;text-wrap:balance}
h1{font-size:clamp(1.9rem,4.6vw,3rem)}h2{font-size:1.35rem}h3{font-size:1.05rem}
p{margin:0}
button,input,select,textarea{font:inherit;color:inherit}
:focus-visible{outline:2px solid var(--accent-soft);outline-offset:2px}
.app{display:grid;grid-template-columns:256px minmax(0,1fr);min-height:100vh}
.side{position:sticky;top:0;align-self:start;height:100vh;overflow:auto;background:var(--panel);border-inline-end:1px solid var(--line);padding:18px 14px;display:flex;flex-direction:column;gap:14px;z-index:50}
.brand{display:flex;align-items:center;gap:10px;text-decoration:none;color:var(--fg);padding:4px 8px}
.brand svg{width:34px;height:34px;flex:none}
.brand span{display:flex;flex-direction:column;line-height:1.15}
.brand b{font-size:1.02rem}.brand i{font-style:normal;color:var(--accent-soft);font-size:.82rem;letter-spacing:.04em}
nav{display:flex;flex-direction:column;gap:2px}
nav .grp{font-size:.72rem;letter-spacing:.08em;text-transform:uppercase;color:var(--muted);padding:12px 10px 4px}
nav a{display:flex;align-items:center;gap:10px;padding:9px 10px;border-radius:8px;color:var(--muted);text-decoration:none;transition:background .15s,color .15s}
nav a svg{width:18px;height:18px;flex:none;stroke:currentColor;fill:none;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}
nav a:hover{background:var(--panel2);color:var(--fg)}
nav a.on{background:rgba(139,92,246,.18);color:var(--fg);box-shadow:inset 0 0 0 1px rgba(139,92,246,.45)}
.side-foot{margin-top:auto;display:flex;flex-direction:column;gap:10px}
.who{display:flex;align-items:center;gap:10px;padding:8px;border-radius:10px;background:var(--panel2);cursor:pointer;border:0;text-align:start;width:100%}
.who small{display:block;color:var(--muted);font-size:.76rem}
.mainwrap{min-width:0}
.topbar{display:none}
.main{padding:26px max(16px,env(safe-area-inset-right,0px)) 60px max(16px,env(safe-area-inset-left,0px));max-width:1180px;margin-inline:auto}
#view{animation:rise .28s ease both}
@keyframes rise{from{opacity:.0;transform:translateY(6px)}to{opacity:1;transform:none}}
.scrim{display:none}
.btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;border:1px solid transparent;border-radius:9px;padding:9px 16px;background:var(--accent-strong);color:#fff;font-weight:600;cursor:pointer;text-decoration:none;transition:transform .12s,background .15s,border-color .15s}
.btn:hover{background:var(--accent)}.btn:active{transform:translateY(1px)}
.btn.ghost{background:transparent;border-color:var(--line);color:var(--fg)}.btn.ghost:hover{border-color:var(--accent);background:rgba(139,92,246,.1)}
.btn.danger{background:transparent;border-color:rgba(251,113,133,.5);color:var(--bad)}.btn.danger:hover{background:rgba(251,113,133,.12)}
.btn.sm{padding:5px 11px;font-size:.86rem}
.btn[disabled]{opacity:.5;cursor:not-allowed}
.row{display:flex;flex-wrap:wrap;gap:10px;align-items:center}
.card{background:var(--panel);border:1px solid var(--line);border-radius:14px;padding:18px;min-width:0}
.grid{display:grid;gap:14px;grid-template-columns:repeat(auto-fill,minmax(250px,1fr))}
.muted{color:var(--muted)}.small{font-size:.86rem}
.badge{display:inline-block;font-size:.74rem;padding:2px 9px;border-radius:99px;background:rgba(139,92,246,.18);color:var(--accent-soft);font-family:var(--mono)}
.field{display:flex;flex-direction:column;gap:6px;min-width:0}
.field>span{font-size:.84rem;color:var(--muted)}
.inp,select,textarea{width:100%;background:var(--bg);border:1px solid var(--line);border-radius:9px;padding:9px 12px;min-width:0}
.inp:focus,select:focus,textarea:focus{border-color:var(--accent);outline:none;box-shadow:0 0 0 3px rgba(139,92,246,.25)}
textarea{resize:vertical;min-height:110px}
.head{display:flex;flex-wrap:wrap;gap:12px;justify-content:space-between;align-items:end;margin-bottom:22px}
.head p{max-width:62ch;margin-top:6px}
.sec{margin-top:40px}.sec>h2{margin-bottom:14px}
.hero{display:grid;grid-template-columns:minmax(0,1.1fr) minmax(0,1fr);gap:28px;align-items:center;padding:10px 0 6px}
.hero h1 em{font-style:normal;color:var(--accent-soft)}
.hero .lead{color:var(--muted);margin:14px 0 22px;max-width:52ch;font-size:1.05rem}
.avatar{width:38px;height:38px;border-radius:10px;display:grid;place-items:center;font-weight:700;color:#0a0812;flex:none}
.avatar.lg{width:84px;height:84px;font-size:2rem;border-radius:20px}
.tile{width:44px;height:44px;border-radius:11px;display:grid;place-items:center;font:700 .86rem var(--mono);color:var(--accent-soft);background:linear-gradient(145deg,rgba(139,92,246,.35),rgba(139,92,246,.08));border:1px solid rgba(139,92,246,.4);flex:none}
.tool{display:flex;flex-direction:column;gap:10px;cursor:pointer;transition:border-color .15s,transform .15s;text-align:start;font:inherit;color:inherit}
.tool:hover{border-color:var(--accent);transform:translateY(-2px)}
.split{display:grid;grid-template-columns:minmax(0,340px) minmax(0,1fr);gap:16px;align-items:start}
.stack{display:flex;flex-direction:column;gap:14px;min-width:0}
.ed{position:relative;height:420px;background:#07050e;border:1px solid var(--line);border-radius:10px;overflow:hidden;direction:ltr}
.ed pre,.ed textarea{position:absolute;inset:0;margin:0;padding:12px 14px;font:13px/1.6 var(--mono);white-space:pre;tab-size:2;border:0;border-radius:0;min-height:0}
.ed pre{overflow:hidden;pointer-events:none;color:#dcd7f2}
.ed textarea{background:transparent;color:transparent;caret-color:#fff;overflow:auto;resize:none;box-shadow:none!important}
.ed textarea::selection{background:rgba(139,92,246,.4);color:transparent}
.k{color:#c4b5fd}.s{color:#86efac}.c{color:#7a7396;font-style:italic}.n{color:#fbbf24}.b{color:#7dd3fc}
.code{direction:ltr;text-align:left;background:#07050e;border:1px solid var(--line);border-radius:10px;padding:12px 14px;font:13px/1.6 var(--mono);overflow:auto;max-height:480px;white-space:pre;color:#dcd7f2}
.lint{display:flex;flex-direction:column;gap:6px;font-size:.88rem}
.lint div{padding:7px 10px;border-radius:8px;background:rgba(251,113,133,.1);border:1px solid rgba(251,113,133,.35);color:#fecdd3}
.lint div.ok{background:rgba(52,211,153,.08);border-color:rgba(52,211,153,.3);color:#a7f3d0}
.expl{white-space:pre-wrap;line-height:1.75}
.busy{height:3px;border-radius:3px;background:linear-gradient(90deg,transparent,var(--accent),transparent);background-size:200% 100%;animation:sh 1.2s linear infinite}
@keyframes sh{from{background-position:200% 0}to{background-position:-200% 0}}
.empty{border:1px dashed var(--line);border-radius:14px;padding:26px;text-align:center;color:var(--muted);display:flex;flex-direction:column;gap:12px;align-items:center}
.post{display:flex;flex-direction:column;gap:8px;cursor:pointer;text-decoration:none;color:inherit}
.post:hover{border-color:var(--accent)}
.meta{display:flex;flex-wrap:wrap;gap:10px;align-items:center;color:var(--muted);font-size:.84rem}
.stat{display:flex;flex-direction:column;align-items:flex-start}.stat b{font-size:1.5rem;font-family:var(--mono)}
.stats{display:flex;flex-wrap:wrap;gap:26px}
.cm{padding:10px 0;border-top:1px solid var(--line);display:flex;gap:10px}
.modal{position:fixed;inset:0;background:rgba(5,3,10,.78);display:grid;place-items:center;z-index:80;padding:16px}
.modal .card{width:min(460px,100%);max-height:92vh;overflow:auto}
.swatches{display:flex;gap:8px;flex-wrap:wrap}
.sw{width:32px;height:32px;border-radius:9px;border:2px solid transparent;cursor:pointer}
.sw.on{border-color:#fff}
#toasts{position:fixed;inset-inline-end:16px;bottom:calc(16px + env(safe-area-inset-bottom,0px));display:flex;flex-direction:column;gap:8px;z-index:90}
.toast{background:var(--panel2);border:1px solid var(--line);padding:10px 14px;border-radius:10px;max-width:320px;animation:rise .2s}
.toast.bad{border-color:var(--bad)}.toast.good{border-color:var(--good)}
.banner{background:rgba(251,191,36,.1);border:1px solid rgba(251,191,36,.4);color:#fde68a;padding:10px 14px;border-radius:10px;margin-bottom:16px;font-size:.9rem}
.bar{display:flex;align-items:center;gap:10px}
.bar i{flex:1;height:8px;border-radius:5px;background:var(--panel2);position:relative;overflow:hidden}
.bar i u{position:absolute;inset:0 auto 0 0;background:var(--accent);border-radius:5px}
[dir=rtl] .bar i u{inset:0 0 0 auto}
.prose h3{margin:22px 0 6px}.prose p{color:var(--muted);max-width:70ch}
@media (max-width:900px){
 .app{grid-template-columns:minmax(0,1fr)}
 .side{position:fixed;inset-block:0;inset-inline-start:0;width:272px;height:auto;transform:translateX(-102%);transition:transform .22s;padding-top:calc(18px + env(safe-area-inset-top,0px))}
 [dir=rtl] .side{transform:translateX(102%)}
 .side.open{transform:none}
 .scrim.open{display:block;position:fixed;inset:0;background:rgba(5,3,10,.6);z-index:45}
 .topbar{display:flex;align-items:center;gap:10px;position:sticky;top:env(safe-area-inset-top,0px);z-index:40;background:var(--panel);border-bottom:1px solid var(--line);padding:8px max(16px,env(safe-area-inset-right,0px)) 8px max(16px,env(safe-area-inset-left,0px))}
 .topbar svg{width:26px;height:26px}
 .split,.hero{grid-template-columns:minmax(0,1fr)}
 .ed{height:340px}
}
@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}html{scroll-behavior:auto}}
</style>
<div class="app">
 <aside class="side" id="side">
  <a class="brand" href="#home"><svg viewBox="0 0 32 32" aria-hidden="true"><path d="M16 2 28 9v14L16 30 4 23V9z" fill="#7c3aed"/><path d="M16 2 28 9 16 16 4 9z" fill="#c4b5fd"/><path d="M16 16v14L4 23V9z" fill="#4c1d95"/></svg><span><b>Roblox Studio</b><i>AI Assistant</i></span></a>
  <nav id="nav" aria-label="main"></nav>
  <div class="side-foot"><button class="who" id="who" type="button"></button><button class="btn ghost sm" id="langBtn" type="button"></button></div>
 </aside>
 <div class="scrim" id="scrim"></div>
 <div class="mainwrap">
  <header class="topbar"><button class="btn ghost sm" id="menuBtn" type="button" aria-label="menu"><svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M4 7h16M4 12h16M4 17h16"/></svg></button><svg viewBox="0 0 32 32" aria-hidden="true"><path d="M16 2 28 9v14L16 30 4 23V9z" fill="#7c3aed"/><path d="M16 2 28 9 16 16 4 9z" fill="#c4b5fd"/></svg><b>Roblox Studio AI Assistant</b></header>
  <main class="main"><div id="banner"></div><div id="view"></div></main>
 </div>
</div>
<div id="modal"></div><div id="toasts" aria-live="polite"></div>
<script>
'use strict';
const $=(s,r=document)=>r.querySelector(s);
function h(tag,a,...kids){const e=document.createElement(tag);for(const k in (a||{})){const v=a[k];if(v==null||v===false)continue;
 if(k==='class')e.className=v;else if(k==='text')e.textContent=v;else if(k==='html')e.innerHTML=v;else if(k.startsWith('on'))e.addEventListener(k.slice(2),v);else e.setAttribute(k,v===true?'':v)}
 for(const c of kids.flat(9)){if(c==null||c===false)continue;e.append(c.nodeType?c:document.createTextNode(String(c)))}return e}
const I={ar:{},en:{}};
let LANG='ar';try{LANG=localStorage.getItem('lang')||'ar'}catch(e){}
const t=(k,...a)=>{let s=I[LANG][k]??I.en[k]??k;a.forEach((v,i)=>{s=s.split('{'+i+'}').join(v)});return s};
function applyLang(){document.documentElement.lang=LANG;document.documentElement.dir=LANG==='ar'?'rtl':'ltr'}
function toast(m,k){const e=h('div',{class:'toast '+(k||''),text:m});$('#toasts').append(e);setTimeout(()=>e.remove(),4200)}
const uid8=()=>Date.now().toString(36)+Math.random().toString(36).slice(2,7);
const fmtDate=ms=>new Date(ms).toLocaleDateString(LANG==='ar'?'ar-u-nu-latn':'en-GB',{year:'numeric',month:'short',day:'numeric'});
const COLORS=['#a78bfa','#f472b6','#60a5fa','#34d399','#fbbf24','#fb923c','#f87171','#2dd4bf'];
const S={uid:null,db:null,sample:null,dl:null,usersOK:false,dbErr:null,users:{},posts:[],comments:[],likes:{},saved:[],
 code:'',prompt:'',err:'',expl:'',name:'',tool:null,kind:'auto',plat:'lite',busy:null,ctl:null,lint:[]};
const me=()=>S.uid?S.users[S.uid]:null;
const userByPid=p=>Object.entries(S.users).map(([id,u])=>({id,...u})).find(u=>u.pid===p);
const nameOf=id=>S.users[id]?.username||t('someone');

/* ---------- data layer (artifact db) ---------- */
function flat(snap,key){const out=[];snap.docs.forEach(d=>{const it=d.data()?.[key]||{};for(const id in it)out.push({...it[id],id,ownerId:d.id})});return out}
let rf=0;function scheduleRefresh(){if(rf)return;rf=requestAnimationFrame(()=>{rf=0;refresh()})}
function sub(path,cb){try{S.db.collection(path).onSnapshot(s=>{cb(s);scheduleRefresh()},e=>{S.dbErr=e.code;scheduleRefresh()})}catch(e){S.dbErr='bad'}}
function startData(){
 sub('users',s=>{S.users={};s.docs.forEach(d=>{S.users[d.id]=d.data()});if(!s.metadata.fromCache)S.usersOK=true});
 sub('posts',s=>{S.posts=flat(s,'items')});
 sub('comments',s=>{S.comments=flat(s,'items')});
 sub('likes',s=>{S.likes={};s.docs.forEach(d=>{S.likes[d.id]=d.data()?.ids||{}})});
 sub('data/users/'+S.uid,s=>{S.saved=s.docs.map(d=>({id:d.id,...d.data()})).sort((a,b)=>b.createdAt-a.createdAt)});
 setTimeout(()=>{if(!S.usersOK){S.dbSlow=true;scheduleRefresh()}},10000);
}
async function ownDoc(col,mut){const ref=S.db.doc(col+'/'+S.uid);const sn=await ref.get();
 if(sn.metadata.fromCache&&!sn.exists)throw{code:'unsure'};
 const d=structuredClone(sn.exists?sn.data():{});mut(d);
 if(JSON.stringify(d).length>230000)throw{code:'full'};await ref.set(d)}
function dbFail(e){toast(e&&e.code==='full'?t('err_full'):t('err_db'),'bad')}
function needAccount(){
 if(!S.db||!S.uid){toast(t('need_db'),'bad');return false}
 if(!S.usersOK){toast(t('db_wait'),'bad');return false}
 if(!me()){openSignup();return false}return true}
const likeCount=id=>Object.values(S.likes).filter(m=>m[id]).length;
const liked=id=>!!(S.uid&&S.likes[S.uid]?.[id]);
const commentsOf=id=>S.comments.filter(c=>c.postId===id).sort((a,b)=>a.createdAt-b.createdAt);

/* ---------- avatar + signup ---------- */
function avatar(u,cls){return h('span',{class:'avatar '+(cls||''),style:'background:'+(u?.color||'#6b6488'),'aria-hidden':'true',text:(u?.username||'?').trim().slice(0,1).toUpperCase()})}
function closeModal(){$('#modal').replaceChildren()}
function openSignup(){
 const old=me();let color=old?.color||COLORS[0];
 const un=h('input',{class:'inp',id:'su-name',maxlength:'20',autocomplete:'off',value:''}),bio=h('textarea',{class:'inp',id:'su-bio',maxlength:'160',rows:'3'}),er=h('div',{class:'small',style:'color:var(--bad)'});
 const sws=h('div',{class:'swatches'},COLORS.map(c=>h('button',{type:'button',class:'sw'+(c===color?' on':''),style:'background:'+c,'aria-label':c,onclick:e=>{color=c;sws.querySelectorAll('.sw').forEach(x=>x.classList.toggle('on',x===e.currentTarget))}})));
 const go=h('button',{class:'btn',type:'button',text:t('create_account'),onclick:async()=>{
  const v=un.value.trim();er.textContent='';
  if(!/^[A-Za-z0-9_\u0600-\u06FF]{3,20}$/.test(v)){er.textContent=t('err_username');return}
  if(Object.entries(S.users).some(([id,u])=>id!==S.uid&&(u.username||'').toLowerCase()===v.toLowerCase())){er.textContent=t('err_taken');return}
  go.disabled=true;
  try{await ownDoc('users',d=>{d.username=v;d.bio=bio.value.trim().slice(0,160);d.color=color;d.pid=d.pid||Math.random().toString(36).slice(2,10);d.createdAt=d.createdAt||Date.now();d.toolCounts=d.toolCounts||{};d.generated=d.generated||0});closeModal();toast(t('welcome'),'good')}
  catch(e){go.disabled=false;dbFail(e)}}});
 $('#modal').replaceChildren(h('div',{class:'modal',onclick:e=>{if(e.target.classList.contains('modal'))closeModal()}},h('div',{class:'card stack',role:'dialog'},
  h('h2',{text:t('signup_title')}),h('p',{class:'muted small',text:t('signup_note')}),
  h('label',{class:'field'},h('span',{text:t('username')}),un),h('label',{class:'field'},h('span',{text:t('bio')}),bio),
  h('div',{class:'field'},h('span',{text:t('avatar_color')}),sws),er,
  h('div',{class:'row'},go,h('button',{class:'btn ghost',type:'button',text:t('cancel'),onclick:closeModal})))));
 un.focus()}
/* ---------- Luau highlight + quick lint ---------- */
const KW=new Set('and break do else elseif end false for function if in local nil not or repeat return then true until while continue'.split(' '));
const BI=new Set('game workspace script Instance Vector3 CFrame Color3 UDim2 Enum task wait spawn print warn error pcall require tick os math string table Players TweenService RunService UserInputService Debris'.split(' '));
const escH=s=>s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
function hl(code){const re=/(--\[(=*)\[[\s\S]*?\]\2\]|--[^\n]*)|(\[(=*)\[[\s\S]*?\]\4\]|"(?:\\.|[^"\\\n])*"?|'(?:\\.|[^'\\\n])*'?)|(\b\d+\.?\d*\b)|([A-Za-z_]\w*)|([\s\S])/g;
 return code.replace(re,(m,c,l2,s,l4,n,id,o)=>{const e=escH(m);if(c)return'<span class="c">'+e+'</span>';if(s)return'<span class="s">'+e+'</span>';if(n)return'<span class="n">'+e+'</span>';
 if(id){if(KW.has(id))return'<span class="k">'+e+'</span>';if(BI.has(id))return'<span class="b">'+e+'</span>'}return e})}
function lint(code){const out=[];let line=1,i=0,opens=[],br=[];const n=code.length;
 const add=(l,m)=>out.push({line:l,msg:m});
 while(i<n){const ch=code[i];
  if(ch==='\n'){line++;i++;continue}
  if(code.startsWith('--',i)){const m=/^--\[(=*)\[/.exec(code.slice(i,i+40));
   if(m){const close=']'+m[1]+']',j=code.indexOf(close,i+m[0].length);if(j<0){add(line,t('l_comment'));break}line+=(code.slice(i,j).match(/\n/g)||[]).length;i=j+close.length;continue}
   while(i<n&&code[i]!=='\n')i++;continue}
  if(ch==='"'||ch==="'"){let j=i+1,ok=false;while(j<n&&code[j]!=='\n'){if(code[j]==='\\'){j+=2;continue}if(code[j]===ch){ok=true;break}j++}
   if(!ok)add(line,t('l_string'));i=j+1;continue}
  if(ch==='['){const m=/^\[(=*)\[/.exec(code.slice(i,i+40));if(m){const close=']'+m[1]+']',j=code.indexOf(close,i+m[0].length);if(j<0){add(line,t('l_string'));break}line+=(code.slice(i,j).match(/\n/g)||[]).length;i=j+close.length;continue}}
  if('([{'.includes(ch)){br.push([ch,line]);i++;continue}
  if(')]}'.includes(ch)){const o=br.pop(),want={')':'(',']':'[','}':'{'}[ch];if(!o||o[0]!==want)add(line,t('l_bracket',ch));i++;continue}
  if(/[A-Za-z_]/.test(ch)){let j=i;while(j<n&&/\w/.test(code[j]))j++;const w=code.slice(i,j);
   if(w==='function'||w==='if'||w==='do'||w==='repeat')opens.push([w,line]);
   else if(w==='end'){const o=opens.pop();if(!o)add(line,t('l_end'));else if(o[0]==='repeat'){add(line,t('l_until'));opens.push(o)}}
   else if(w==='until'){const o=opens.pop();if(!o||o[0]!=='repeat'){add(line,t('l_until2'));if(o)opens.push(o)}}
   i=j;continue}
  i++}
 br.forEach(([c,l])=>add(l,t('l_open',c)));opens.forEach(([w,l])=>add(l,t('l_missing',w==='repeat'?'until':'end',w)));
 return out.sort((a,b)=>a.line-b.line).slice(0,8)}
function detectKind(code){const m=/--\s*(?:Type|Script type|النوع)\s*:\s*(Script|LocalScript|ModuleScript)/i.exec(code.slice(0,300));return m?m[1].replace(/^./,x=>x.toUpperCase()).replace('Localscript','LocalScript').replace('Modulescript','ModuleScript').replace(/^script$/,'Script'):null}
function splitAnswer(tx){const m=tx.match(/```(?:lua|luau)?[^\n]*\n([\s\S]*?)(```|$)/i);if(!m)return{code:null,rest:tx.trim()};
 const closed=m[2]==='```';return{code:m[1].replace(/\n$/,''),rest:closed?(tx.slice(0,m.index)+tx.slice(m.index+m[0].length)).trim():''}}

/* ---------- generators ---------- */
const T=[
['lobby','LB','Script','Lobby System','نظام اللوبي','Waiting pad that counts players, runs a countdown, then starts the round.','منصة انتظار تعدّ اللاعبين وتبدأ عدًّا تنازليًا ثم تبدأ الجولة.','a lobby system: a pad part that counts players standing on it, shows the count, has a maximum, runs a countdown and then starts the round'],
['teleport','TP','Script','Teleport System','نظام الانتقال','Move players between places or points, with a safe fade.','نقل اللاعبين بين الأماكن أو النقاط مع تلاشٍ آمن.','a teleport system that moves players between parts in the same place and to another place ID with TeleportService, with error handling'],
['monster','AI','Script','Monster AI','ذكاء الوحش','A monster that patrols, hears, chases and loses the player.','وحش يتجول ويسمع ويطارد اللاعب ثم يفقده.','a monster AI with patrol, detection range, chase and giving up, using PathfindingService'],
['path','PF','Script','Pathfinding','إيجاد الطريق','Reusable pathfinding module with blocked-path recovery.','وحدة إيجاد طريق قابلة لإعادة الاستخدام مع التعامل مع الطرق المسدودة.','a reusable pathfinding ModuleScript for NPCs that handles blocked paths and jumps'],
['fpv','FP','LocalScript','First Person Camera','كاميرا منظور أول','First-person view with a visible body and head sway.','منظور أول مع ظهور الجسم واهتزاز خفيف للرأس.','a first-person camera with a visible body, light head sway while walking, and optional shift-lock style behavior'],
['jump','JS','LocalScript','Jumpscare','نظام الرعب المفاجئ','Triggered scare with image, sound and screen shake.','مفاجأة مخيفة بصورة وصوت واهتزاز للشاشة.','a jumpscare system triggered by touching a part, with a fullscreen image, sound, camera shake and a cooldown'],
['horror','HG','Script','Horror Game','لعبة رعب','Core loop: objective, monster, win and lose.','الحلقة الأساسية: هدف ووحش وفوز وخسارة.','the core loop of a horror game: collect keys, a hunting monster, win and lose conditions, and a round reset'],
['gui','UI','LocalScript','GUI Creator','منشئ الواجهات','Builds a clean touch-friendly interface from code.','ينشئ واجهة نظيفة تناسب اللمس من الكود.','a GUI created from code that scales on phones and desktop, with buttons, a title and tweens'],
['settings','ST','LocalScript','Settings Menu','قائمة الإعدادات','Volume, graphics and controls menu that saves choices.','قائمة للصوت والرسوميات والتحكم تحفظ اختيارات اللاعب.','a settings menu with volume, field of view and sensitivity sliders that saves choices with DataStore through a RemoteEvent'],
['inv','IN','Script','Inventory','نظام الحقيبة','Item pickup, slots, use and drop.','التقاط العناصر ومربعات الحقيبة والاستخدام والرمي.','an inventory system with pickup, slots, using and dropping items, server-authoritative'],
['quest','QS','Script','Quest System','نظام المهام','Quest givers, objectives, progress and rewards.','مانحو مهام وأهداف وتقدّم ومكافآت.','a quest system with a quest giver NPC, objectives, progress tracking and rewards'],
['door','DR','Script','Door System','نظام الأبواب','Doors with keys, proximity prompts, tweens and sound.','أبواب بمفاتيح وزر تفاعل وحركة سلسة وصوت.','a door system with ProximityPrompt, optional key requirement, tween open and close, and sounds'],
['anim','AN','LocalScript','Animation System','نظام الحركات','Play, blend and stop animations on R6 or R15.','تشغيل الحركات ودمجها وإيقافها على R6 أو R15.','an animation system to load, play, blend and stop animations on R6 and R15 characters'],
['sound','SN','LocalScript','Sound System','نظام الصوت','Music, ambience and effects with fades.','موسيقى وأجواء ومؤثرات مع تلاشٍ تدريجي.','a sound system with music playlists, ambience zones and effects with fades using SoundService'],
['npc','NP','Script','NPC','شخصيات NPC','Talking NPC with dialog and simple behaviors.','شخصية تتحدث بحوار وسلوكيات بسيطة.','an NPC with a dialog tree shown through a GUI, idle animation and a ProximityPrompt']];
const toolOf=id=>T.find(x=>x[0]===id);
const tname=x=>LANG==='ar'?x[4]:x[3],tdesc=x=>LANG==='ar'?x[6]:x[5];

/* ---------- AI ---------- */
function sysPrompt(){const ar=LANG==='ar';return `You are an expert Roblox Luau engineer inside a web tool named Roblox Studio AI Assistant.
Script types: Script runs on the server (ServerScriptService, or inside a Part/Model); LocalScript runs on one client (StarterPlayerScripts, StarterGui, StarterCharacterScripts); ModuleScript returns a table and is loaded with require. Choose the correct one and never mix client-only APIs (UserInputService, Camera, PlayerGui) into a Script.
Target: ${S.plat==='lite'?'Roblox Studio Lite on a phone: give steps that work by touch, no plugins, keep it in as few scripts as possible, and say exactly where to create each script in the Explorer.':'Roblox Studio on desktop.'}
Write modern Luau (task.wait, no deprecated wait/spawn), handle nil and errors, no placeholders left unexplained.
Answer format: first ONE fenced \`\`\`lua block with the complete code whose first line is a comment like "-- Type: LocalScript | Location: StarterPlayerScripts". After the block write a short explanation in ${ar?'Arabic':'English'}: where to put it, numbered steps, how it works, and what to change. Code comments in ${ar?'Arabic':'English'}.`}
function buildPrompt(mode){const k=S.kind!=='auto'?`Required script type: ${S.kind}.\n`:'';const code=S.code.slice(0,60000);
 const tool=S.tool?`Tool: ${toolOf(S.tool)[7]}.\n`:'';
 if(mode==='generate')return`${sysPrompt()}\n\n${k}${tool}Task: ${S.prompt.trim()||'Build the tool above with sensible defaults.'}`;
 if(mode==='improve')return`${sysPrompt()}\n\n${k}Improve this script (performance, safety, readability, bugs). Return the full improved script.${S.prompt.trim()?'\nFocus: '+S.prompt.trim():''}\n\nScript:\n\`\`\`lua\n${code}\n\`\`\``;
 if(mode==='fix')return`${sysPrompt()}\n\nFix this script. Explain the cause in the explanation and return the full corrected script.\nError output from Studio:\n${S.err.trim()||'(none provided)'}\nQuick syntax check found:\n${lint(S.code).map(x=>'line '+x.line+': '+x.msg).join('\n')||'(nothing)'}\n\nScript:\n\`\`\`lua\n${code}\n\`\`\``;
 return`You are an expert Roblox Luau engineer. Explain this script for a beginner in ${ar()?'Arabic':'English'}: what it does, which script type it must be and where it goes, how each part works, and any problems you see. Do not rewrite the whole script.\n\n\`\`\`lua\n${code}\n\`\`\``}
const ar=()=>LANG==='ar';
function aiError(e){const c=e&&e.code;return t({not_granted:'e_not_granted',rate_limited:'e_rate',sampling_disabled:'e_disabled',refused:'e_refused',prompt_too_large:'e_big',session_expired:'e_session'}[c]||'e_upstream')}
async function runAI(mode){
 if(S.busy)return;if(!S.sample){toast(t('ai_unavailable'),'bad');return}
 if((mode==='generate')&&!S.prompt.trim()&&!S.tool){toast(t('need_prompt'),'bad');return}
 if(mode!=='generate'&&!S.code.trim()){toast(t('need_code'),'bad');return}
 const ctl=new AbortController();S.ctl=ctl;S.busy=mode;S.expl='';paintStudio();
 const apply=(tx,fin)=>{const r=splitAnswer(tx);if(mode==='explain'){S.expl=tx}else{if(r.code!==null){S.code=r.code;S.lint=lint(S.code)}S.expl=r.code===null?tx:r.rest}paintStudio(true)};
 try{const res=await S.sample(buildPrompt(mode),{signal:ctl.signal,cache:false,onText:({text})=>apply(text)});apply(res.text,true);
  if(res.truncated)toast(t('truncated'));
  if(mode==='generate'&&S.db&&me())ownDoc('users',d=>{d.generated=(d.generated||0)+1;if(S.tool){d.toolCounts=d.toolCounts||{};d.toolCounts[S.tool]=(d.toolCounts[S.tool]||0)+1}}).catch(()=>{})}
 catch(e){if(e&&e.code==='cancelled'){}else{S.expl=(e&&e.text)||S.expl;toast(aiError(e),'bad')}}
 finally{S.busy=null;S.ctl=null;paintStudio()}}
/* ---------- Studio view ---------- */
const slug=s=>(s||'script').replace(/[^A-Za-z0-9\u0600-\u06FF]+/g,'-').replace(/^-|-$/g,'').slice(0,40)||'script';
let lintT=0;
function paintStudio(){
 const ta=$('#code');if(!ta)return;
 if(ta.value!==S.code)ta.value=S.code;
 $('#hl code').innerHTML=hl(S.code)+'\n';
 const ed=$('#ed');if(S.busy&&S.busy!=='explain'&&S.busy!=='explain2'){ta.scrollTop=ta.scrollHeight}
 $('#hl').scrollTop=ta.scrollTop;$('#hl').scrollLeft=ta.scrollLeft;
 const ex=$('#expl');if(ex)ex.textContent=S.expl||'';
 const exb=$('#explBox');if(exb)exb.hidden=!S.expl&&!S.busy;
 const bz=$('#busy');if(bz){bz.hidden=!S.busy;$('#busyTxt').textContent=S.busy?t('busy_'+S.busy):''}
 for(const id of['bGen','bImp','bFix','bExp'])if($('#'+id))$('#'+id).disabled=!!S.busy;
 const st=$('#stopB');if(st)st.hidden=!S.busy;
 const k=S.kind!=='auto'?S.kind:detectKind(S.code);const kb=$('#kindB');if(kb){kb.hidden=!k;kb.textContent=k||''}
 paintLint()}
function paintLint(){const box=$('#lint');if(!box)return;box.replaceChildren();
 if(!S.code.trim())return;
 if(!S.lint.length)box.append(h('div',{class:'ok',text:t('lint_ok')}));
 else S.lint.forEach(x=>box.append(h('div',{text:t('line')+' '+x.line+': '+x.msg})))}
function viewStudio(){
 const v=$('#view');
 const toolChip=()=>S.tool?h('div',{class:'row'},h('span',{class:'tile',text:toolOf(S.tool)[1]}),h('b',{text:tname(toolOf(S.tool))}),h('button',{class:'btn ghost sm',type:'button',text:t('clear_tool'),onclick:()=>{S.tool=null;viewStudio()}})):null;
 const prompt=h('textarea',{class:'inp',id:'prompt',rows:'6',placeholder:t('prompt_ph'),oninput:e=>{S.prompt=e.target.value}});prompt.value=S.prompt;
 const kindSel=h('select',{id:'kindSel',onchange:e=>{S.kind=e.target.value;paintStudio()}},['auto','Script','LocalScript','ModuleScript'].map(x=>h('option',{value:x,text:x==='auto'?t('auto'):x,selected:S.kind===x})));
 const platSel=h('select',{id:'platSel',onchange:e=>{S.plat=e.target.value}},[['lite',t('plat_lite')],['studio',t('plat_studio')]].map(([a,b])=>h('option',{value:a,text:b,selected:S.plat===a})));
 const ta=h('textarea',{id:'code',spellcheck:'false',autocapitalize:'off',autocomplete:'off',autocorrect:'off','aria-label':'Luau',placeholder:'-- ...',
  oninput:e=>{S.code=e.target.value;$('#hl code').innerHTML=hl(S.code)+'\n';clearTimeout(lintT);lintT=setTimeout(()=>{S.lint=lint(S.code);paintLint()},350)},
  onscroll:e=>{const p=$('#hl');p.scrollTop=e.target.scrollTop;p.scrollLeft=e.target.scrollLeft},
  onkeydown:e=>{if(e.key==='Tab'){e.preventDefault();const a=e.target,s=a.selectionStart;a.setRangeText('  ',s,a.selectionEnd,'end');a.dispatchEvent(new Event('input'))}}});
 const nameInp=h('input',{class:'inp',id:'nameInp',maxlength:'60',placeholder:t('script_name'),oninput:e=>{S.name=e.target.value}});nameInp.value=S.name;
 const copy=async()=>{if(!S.code){return}try{await navigator.clipboard.writeText(S.code);toast(t('copied'),'good')}catch(e){ta.focus();ta.select();toast(t('copy_manual'))}};
 const download=async()=>{if(!S.code)return;if(!S.dl){toast(t('dl_na'),'bad');return}try{await S.dl.save({filename:slug(S.name)+'.lua.txt',data:S.code})}catch(e){if(e&&e.code!=='declined')toast(t('dl_na'),'bad')}};
 v.replaceChildren(
  h('div',{class:'head'},h('div',{},h('h1',{text:t('studio_title')}),h('p',{class:'muted',text:t('studio_sub')}))),
  h('div',{class:'split'},
   h('div',{class:'stack'},
    h('div',{class:'card stack'},toolChip(),h('label',{class:'field'},h('span',{text:t('describe')}),prompt),
     h('div',{class:'row'},h('label',{class:'field',style:'flex:1 1 130px'},h('span',{text:t('script_type')}),kindSel),h('label',{class:'field',style:'flex:1 1 130px'},h('span',{text:t('platform')}),platSel)),
     h('div',{class:'row'},h('button',{class:'btn',id:'bGen',type:'button',text:t('generate'),onclick:()=>runAI('generate')}),h('button',{class:'btn ghost',id:'bImp',type:'button',text:t('improve'),onclick:()=>runAI('improve')}),h('button',{class:'btn danger',id:'stopB',type:'button',hidden:true,text:t('stop'),onclick:()=>S.ctl&&S.ctl.abort()})),
     h('div',{id:'busy',hidden:true,class:'stack',style:'gap:8px'},h('div',{class:'busy'}),h('span',{class:'small muted',id:'busyTxt'})),
     h('p',{class:'small muted',text:t('ai_note')})),
    h('div',{class:'card stack',id:'explBox',hidden:!S.expl},h('h3',{text:t('explanation')}),h('div',{class:'expl',id:'expl',text:S.expl}))),
   h('div',{class:'card stack'},
    h('div',{class:'row'},h('div',{style:'flex:1 1 180px'},nameInp),h('span',{class:'badge',id:'kindB',hidden:true})),
    h('div',{class:'row'},
     h('button',{class:'btn ghost sm',type:'button',text:t('copy'),onclick:copy}),
     h('button',{class:'btn ghost sm',type:'button',text:t('download'),onclick:download}),
     h('button',{class:'btn ghost sm',type:'button',text:t('clear'),onclick:()=>{S.code='';S.lint=[];S.expl='';viewStudio()}}),
     h('button',{class:'btn sm',id:'bFix',type:'button',text:t('fix_error'),onclick:()=>runAI('fix')}),
     h('button',{class:'btn sm',id:'bExp',type:'button',text:t('explain_code'),onclick:()=>runAI('explain')})),
    h('div',{class:'ed',id:'ed'},h('pre',{id:'hl','aria-hidden':'true'},h('code')),ta),
    h('div',{class:'lint',id:'lint'}),
    h('label',{class:'field'},h('span',{text:t('err_paste')}),h('textarea',{class:'inp',id:'errIn',rows:'3',style:'min-height:70px;font-family:var(--mono);font-size:.85rem;direction:ltr',oninput:e=>{S.err=e.target.value}})),
    h('div',{class:'row'},h('button',{class:'btn ghost sm',type:'button',text:t('save_lib'),onclick:saveScript}),h('button',{class:'btn ghost sm',type:'button',text:t('publish'),onclick:publishScript}))))
 );
 $('#errIn').value=S.err;S.lint=lint(S.code);paintStudio()}
async function saveScript(){
 if(!S.code.trim()){toast(t('need_code'),'bad');return}if(!needAccount())return;
 const id=uid8();
 try{await S.db.doc('data/users/'+S.uid+'/'+id).set({title:(S.name||S.prompt||'Script').trim().slice(0,60)||'Script',code:S.code.slice(0,60000),kind:S.kind!=='auto'?S.kind:(detectKind(S.code)||'Script'),createdAt:Date.now()});toast(t('saved'),'good')}catch(e){dbFail(e)}}
async function publishScript(){
 if(!S.code.trim()){toast(t('need_code'),'bad');return}if(!needAccount())return;
 const title=(S.name||'').trim();if(title.length<3){toast(t('need_name'),'bad');$('#nameInp')?.focus();return}
 if(S.code.length>12000){toast(t('err_long'),'bad');return}
 const id=uid8();
 try{await ownDoc('posts',d=>{d.items=d.items||{};if(Object.keys(d.items).length>=15)throw{code:'full'};d.items[id]={title:title.slice(0,60),desc:(S.prompt||'').trim().slice(0,240),code:S.code,kind:S.kind!=='auto'?S.kind:(detectKind(S.code)||'Script'),tool:S.tool||'',plat:S.plat,createdAt:Date.now()}});
  toast(t('published'),'good');location.hash='#script-'+id}catch(e){dbFail(e)}}

/* ---------- Tools view ---------- */
function viewTools(){
 $('#view').replaceChildren(h('div',{class:'head'},h('div',{},h('h1',{text:t('tools_title')}),h('p',{class:'muted',text:t('tools_sub')}))),
  h('div',{class:'grid'},T.map(x=>h('button',{class:'card tool',type:'button',onclick:()=>{S.tool=x[0];S.kind=x[2];location.hash='#studio'}},
   h('div',{class:'row'},h('span',{class:'tile',text:x[1]}),h('div',{},h('h3',{text:tname(x)}),h('span',{class:'badge',text:x[2]}))),
   h('p',{class:'muted small',text:tdesc(x)})))))}
/* ---------- Community ---------- */
let CQ='',CSORT='new';
const authorLink=(id)=>{const u=S.users[id];return h('a',{class:'row',style:'gap:8px;text-decoration:none;color:inherit',href:u?.pid?'#user-'+u.pid:'#community',onclick:e=>e.stopPropagation()},avatar(u),h('span',{text:nameOf(id)}))};
function postCard(p){return h('a',{class:'card post',href:'#script-'+p.id},
 h('div',{class:'row',style:'justify-content:space-between'},h('h3',{text:p.title}),h('span',{class:'badge',text:p.kind})),
 h('p',{class:'muted small',text:p.desc||t('no_desc')}),
 h('div',{class:'meta'},authorLink(p.ownerId),h('span',{text:'♥ '+likeCount(p.id)}),h('span',{text:t('comments')+' '+commentsOf(p.id).length}),h('span',{text:fmtDate(p.createdAt)})))}
function viewCommunity(){
 const list=h('div',{class:'grid',id:'plist'});
 const fill=()=>{const q=CQ.trim().toLowerCase();let a=S.posts.filter(p=>!q||(p.title+' '+p.desc+' '+p.code+' '+nameOf(p.ownerId)).toLowerCase().includes(q));
  a=a.sort((x,y)=>CSORT==='likes'?likeCount(y.id)-likeCount(x.id)||y.createdAt-x.createdAt:y.createdAt-x.createdAt);
  list.replaceChildren(...(a.length?a.map(postCard):[h('div',{class:'empty',style:'grid-column:1/-1'},h('p',{text:S.posts.length?t('no_results'):t('no_posts')}),h('a',{class:'btn',href:'#studio',text:t('start_creating')}))]));
  const c=$('#pcount');if(c)c.textContent=t('n_scripts',a.length)};
 $('#view').replaceChildren(h('div',{class:'head'},h('div',{},h('h1',{text:t('community_title')}),h('p',{class:'muted',text:t('community_sub')}))),
  h('div',{class:'row',style:'margin-bottom:16px'},
   h('input',{class:'inp',id:'cq',type:'search',style:'flex:1 1 220px;width:auto',placeholder:t('search_ph'),value:CQ,oninput:e=>{CQ=e.target.value;fill()}}),
   h('select',{id:'csort',style:'width:auto',onchange:e=>{CSORT=e.target.value;fill()}},[['new',t('sort_new')],['likes',t('sort_likes')]].map(([a,b])=>h('option',{value:a,text:b,selected:CSORT===a}))),
   h('span',{class:'muted small',id:'pcount'})),list);fill()}
async function toggleLike(id){if(!needAccount())return;const on=!liked(id);try{await ownDoc('likes',d=>{d.ids=d.ids||{};if(on)d.ids[id]=true;else delete d.ids[id]})}catch(e){dbFail(e)}}
function viewPost(id){
 const p=S.posts.find(x=>x.id===id);
 if(!p){$('#view').replaceChildren(h('div',{class:'empty'},h('p',{text:S.usersOK||!S.db?t('post_missing'):t('loading')}),h('a',{class:'btn ghost',href:'#community',text:t('back')})));return}
 const mine=p.ownerId===S.uid;
 const ci=h('textarea',{class:'inp',id:'cmIn',rows:'2',maxlength:'300',placeholder:t('comment_ph'),style:'min-height:60px'});
 const share=async()=>{try{await navigator.clipboard.writeText(location.href.split('#')[0]+'#script-'+id);toast(t('link_copied'),'good')}catch(e){toast(location.href.split('#')[0]+'#script-'+id)}};
 const cms=commentsOf(id);
 $('#view').replaceChildren(
  h('a',{href:'#community',class:'small',text:'← '+t('back')}),
  h('div',{class:'head',style:'margin-top:10px'},h('div',{},h('h1',{text:p.title}),h('div',{class:'meta',style:'margin-top:10px'},authorLink(p.ownerId),h('span',{class:'badge',text:p.kind}),h('span',{text:fmtDate(p.createdAt)}))),
   h('div',{class:'row'},h('button',{class:'btn'+(liked(id)?'':' ghost'),type:'button',text:'♥ '+likeCount(id),'aria-pressed':liked(id)?'true':'false','aria-label':t('like'),onclick:()=>toggleLike(id)}),h('button',{class:'btn ghost',type:'button',text:t('share'),onclick:share}))),
  p.desc?h('p',{class:'muted',style:'margin-bottom:14px',text:p.desc}):null,
  h('div',{class:'row',style:'margin-bottom:10px'},
   h('button',{class:'btn ghost sm',type:'button',text:t('copy'),onclick:async()=>{try{await navigator.clipboard.writeText(p.code);toast(t('copied'),'good')}catch(e){toast(t('copy_manual'))}}}),
   h('button',{class:'btn ghost sm',type:'button',text:t('open_studio'),onclick:()=>{S.code=p.code;S.name=p.title;S.kind=p.kind;S.expl='';location.hash='#studio'}}),
   mine?h('button',{class:'btn danger sm',type:'button',text:t('unpublish'),onclick:async()=>{try{await ownDoc('posts',d=>{delete d.items[id]});toast(t('deleted'));location.hash='#community'}catch(e){dbFail(e)}}}):null),
  h('div',{class:'code',html:hl(p.code)}),
  h('div',{class:'sec'},h('h2',{text:t('comments')+' ('+cms.length+')'}),
   h('div',{class:'stack',style:'margin:12px 0'},ci,h('div',{},h('button',{class:'btn sm',type:'button',text:t('send'),onclick:async()=>{const v=ci.value.trim();if(!v)return;if(!needAccount())return;
     try{await ownDoc('comments',d=>{d.items=d.items||{};if(Object.keys(d.items).length>=100)throw{code:'full'};d.items[uid8()]={postId:id,text:v.slice(0,300),createdAt:Date.now()}});ci.value=''}catch(e){dbFail(e)}}}))),
   cms.length?cms.map(c=>h('div',{class:'cm'},avatar(S.users[c.ownerId]),h('div',{style:'flex:1;min-width:0'},h('div',{class:'meta'},h('b',{style:'color:var(--fg)',text:nameOf(c.ownerId)}),h('span',{text:fmtDate(c.createdAt)}),c.ownerId===S.uid?h('button',{class:'btn ghost sm',type:'button',text:t('delete'),onclick:()=>ownDoc('comments',d=>{delete d.items[c.id]}).catch(dbFail)}):null),h('p',{style:'overflow-wrap:anywhere;white-space:pre-wrap',text:c.text})))):h('p',{class:'muted',text:t('no_comments')})))}

/* ---------- Profile ---------- */
function viewProfile(pid){
 const own=!pid;const u=own?me():userByPid(pid);
 if(!u){if(own){$('#view').replaceChildren(h('div',{class:'empty'},h('p',{text:S.db&&S.uid?t('no_account'):t('need_db')}),S.db&&S.uid?h('button',{class:'btn',type:'button',text:t('create_account'),onclick:()=>S.usersOK?openSignup():toast(t('db_wait'),'bad')}):null))}
  else $('#view').replaceChildren(h('div',{class:'empty'},h('p',{text:S.usersOK?t('user_missing'):t('loading')})));return}
 const oid=own?S.uid:u.id,posts=S.posts.filter(p=>p.ownerId===oid).sort((a,b)=>b.createdAt-a.createdAt);
 const gotLikes=posts.reduce((n,p)=>n+likeCount(p.id),0);
 $('#view').replaceChildren(
  h('div',{class:'row',style:'gap:20px;margin-bottom:24px'},avatar(u,'lg'),h('div',{style:'flex:1 1 240px;min-width:0'},h('h1',{text:u.username}),h('p',{class:'muted',text:u.bio||t('no_bio')}),
   h('div',{class:'row',style:'margin-top:12px'},own?h('a',{class:'btn ghost sm',href:'#account',text:t('edit_profile')}):null,h('button',{class:'btn ghost sm',type:'button',text:t('share'),onclick:async()=>{const l=location.href.split('#')[0]+'#user-'+u.pid;try{await navigator.clipboard.writeText(l);toast(t('link_copied'),'good')}catch(e){toast(l)}}})))),
  h('div',{class:'stats card'},[[u.generated||0,t('st_created')],[posts.length,t('st_published')],own?[S.saved.length,t('st_saved')]:null,[gotLikes,t('st_likes')]].filter(Boolean).map(([n,l])=>h('div',{class:'stat'},h('b',{text:n}),h('span',{class:'muted small',text:l})))),
  own?h('div',{class:'sec'},h('h2',{text:t('my_saved')}),S.saved.length?h('div',{class:'grid'},S.saved.map(s=>h('div',{class:'card stack'},h('div',{class:'row',style:'justify-content:space-between'},h('h3',{text:s.title}),h('span',{class:'badge',text:s.kind})),h('span',{class:'muted small',text:fmtDate(s.createdAt)}),
    h('div',{class:'row'},h('button',{class:'btn ghost sm',type:'button',text:t('open_studio'),onclick:()=>{S.code=s.code;S.name=s.title;S.kind=s.kind;S.expl='';location.hash='#studio'}}),h('button',{class:'btn danger sm',type:'button',text:t('delete'),onclick:()=>S.db.doc('data/users/'+S.uid+'/'+s.id).delete().catch(dbFail)}))))):h('div',{class:'empty'},h('p',{text:t('no_saved')}),h('a',{class:'btn',href:'#studio',text:t('start_creating')}))):null,
  h('div',{class:'sec'},h('h2',{text:t('published_list')}),posts.length?h('div',{class:'grid'},posts.map(postCard)):h('div',{class:'empty'},h('p',{text:t('no_posts_user')}))))}

/* ---------- Account ---------- */
function viewAccount(){
 const u=me();S._acct=!!u;
 const langSel=h('select',{id:'langSel',onchange:e=>setLang(e.target.value)},[['ar','العربية'],['en','English']].map(([a,b])=>h('option',{value:a,text:b,selected:LANG===a})));
 const box=[h('div',{class:'head'},h('h1',{text:t('account_title')})),h('div',{class:'card stack',style:'max-width:560px;margin-bottom:16px'},h('h3',{text:t('language')}),langSel)];
 if(!u){box.push(h('div',{class:'empty'},h('p',{text:S.db&&S.uid?t('no_account'):t('need_db')}),S.db&&S.uid?h('button',{class:'btn',type:'button',text:t('create_account'),onclick:()=>S.usersOK?openSignup():toast(t('db_wait'),'bad')}):null))}
 else{let color=u.color||COLORS[0];
  const un=h('input',{class:'inp',id:'ac-name',maxlength:'20',value:u.username||''}),bio=h('textarea',{class:'inp',id:'ac-bio',maxlength:'160',rows:'3'});bio.value=u.bio||'';
  const sws=h('div',{class:'swatches'},COLORS.map(c=>h('button',{type:'button',class:'sw'+(c===color?' on':''),style:'background:'+c,'aria-label':c,onclick:e=>{color=c;sws.querySelectorAll('.sw').forEach(x=>x.classList.toggle('on',x===e.currentTarget))}})));
  const er=h('div',{class:'small',style:'color:var(--bad)'});let sure=false;
  const del=h('button',{class:'btn danger',type:'button',text:t('delete_data'),onclick:async()=>{if(!sure){sure=true;del.textContent=t('confirm_delete');return}
   try{await Promise.all([ownDoc('posts',d=>{d.items={}}),ownDoc('comments',d=>{d.items={}}),ownDoc('likes',d=>{d.ids={}}),...S.saved.map(s=>S.db.doc('data/users/'+S.uid+'/'+s.id).delete())]);await S.db.doc('users/'+S.uid).delete();toast(t('deleted'));location.hash='#home'}catch(e){dbFail(e)}}});
  box.push(h('div',{class:'card stack',style:'max-width:560px;margin-bottom:16px'},h('h3',{text:t('edit_profile')}),
   h('label',{class:'field'},h('span',{text:t('username')}),un),h('label',{class:'field'},h('span',{text:t('bio')}),bio),h('div',{class:'field'},h('span',{text:t('avatar_color')}),sws),er,
   h('div',{},h('button',{class:'btn',type:'button',text:t('save'),onclick:async()=>{const v=un.value.trim();er.textContent='';
     if(!/^[A-Za-z0-9_\u0600-\u06FF]{3,20}$/.test(v)){er.textContent=t('err_username');return}
     if(Object.entries(S.users).some(([id,x])=>id!==S.uid&&(x.username||'').toLowerCase()===v.toLowerCase())){er.textContent=t('err_taken');return}
     try{await ownDoc('users',d=>{d.username=v;d.bio=bio.value.trim().slice(0,160);d.color=color});toast(t('saved'),'good')}catch(e){dbFail(e)}}}))),
   h('div',{class:'card stack',style:'max-width:560px'},h('h3',{text:t('your_data')}),h('p',{class:'muted small',text:t('your_data_note')}),
    h('div',{class:'row'},h('button',{class:'btn ghost',type:'button',text:t('export_data'),onclick:async()=>{if(!S.dl){toast(t('dl_na'),'bad');return}try{await S.dl.save({filename:'my-roblox-scripts.json',data:JSON.stringify({profile:{username:u.username,bio:u.bio},saved:S.saved,published:S.posts.filter(p=>p.ownerId===S.uid)},null,2)})}catch(e){}}}),del)))}
 $('#view').replaceChildren(...box)}
/* ---------- Home ---------- */
const DEMO=`-- Type: Script | Location: ServerScriptService
local door = workspace.Door
local open = false
door.ProximityPrompt.Triggered:Connect(function(player)
  open = not open
  local goal = {CFrame = door.CFrame * CFrame.Angles(0, open and math.rad(90) or 0, 0)}
  game:GetService("TweenService"):Create(door, TweenInfo.new(0.6), goal):Play()
end)`;
function viewHome(){
 const counts={};Object.values(S.users).forEach(u=>{for(const k in (u.toolCounts||{}))counts[k]=(counts[k]||0)+u.toolCounts[k]});
 const top=Object.entries(counts).filter(([k])=>toolOf(k)).sort((a,b)=>b[1]-a[1]).slice(0,5),max=top[0]?.[1]||1;
 const latest=[...S.posts].sort((a,b)=>b.createdAt-a.createdAt).slice(0,4);
 const feats=[['f1','f1d'],['f2','f2d'],['f3','f3d'],['f4','f4d'],['f5','f5d'],['f6','f6d']];
 $('#view').replaceChildren(
  h('section',{class:'hero'},h('div',{},h('h1',{html:t('hero_title')}),h('p',{class:'lead',text:t('hero_sub')}),
    h('div',{class:'row'},h('a',{class:'btn',href:'#studio',text:t('start_creating')}),h('a',{class:'btn ghost',href:'#tools',text:t('explore_scripts')}),h('a',{class:'btn ghost',href:'#community',text:t('nav_community')}),h('a',{class:'btn ghost',href:'#profile',text:t('my_profile')}))),
   h('div',{class:'card stack',style:'gap:8px'},h('div',{class:'row',style:'justify-content:space-between'},h('span',{class:'badge',text:'Script'}),h('span',{class:'small muted',text:t('example')})),h('div',{class:'code',style:'max-height:none',html:hl(DEMO)}))),
  h('section',{class:'sec'},h('h2',{text:t('features')}),h('div',{class:'grid'},feats.map(([a,b])=>h('div',{class:'card stack',style:'gap:6px'},h('h3',{text:t(a)}),h('p',{class:'muted small',text:t(b)}))))),
  h('section',{class:'sec'},h('h2',{text:t('top_tools')}),top.length?h('div',{class:'card stack'},top.map(([k,n])=>h('div',{class:'bar'},h('span',{class:'tile',text:toolOf(k)[1]}),h('b',{style:'min-width:130px',text:tname(toolOf(k))}),h('i',{},h('u',{style:'width:'+Math.max(6,n/max*100)+'%'})),h('span',{class:'muted small',text:n})))):h('div',{class:'empty'},h('p',{text:t('no_usage')}),h('a',{class:'btn',href:'#tools',text:t('explore_scripts')}))),
  h('section',{class:'sec'},h('h2',{text:t('latest')}),latest.length?h('div',{class:'grid'},latest.map(postCard)):h('div',{class:'empty'},h('p',{text:t('no_posts')}),h('a',{class:'btn',href:'#studio',text:t('start_creating')}))))}

/* ---------- Contact + static ---------- */
function viewContact(){
 const sub=h('input',{class:'inp',id:'ct-sub',maxlength:'80'}),msg=h('textarea',{class:'inp',id:'ct-msg',rows:'6',maxlength:'1000'}),er=h('div',{class:'small',style:'color:var(--bad)'});
 $('#view').replaceChildren(h('div',{class:'head'},h('div',{},h('h1',{text:t('contact_title')}),h('p',{class:'muted',text:t('contact_sub')}))),
  h('div',{class:'card stack',style:'max-width:600px'},h('label',{class:'field'},h('span',{text:t('subject')}),sub),h('label',{class:'field'},h('span',{text:t('message')}),msg),er,
   h('div',{},h('button',{class:'btn',type:'button',text:t('send'),onclick:async()=>{er.textContent='';
    if(sub.value.trim().length<3||msg.value.trim().length<10){er.textContent=t('err_contact');return}
    if(!S.db||!S.uid){er.textContent=t('need_db');return}
    try{await ownDoc('feedback',d=>{d.items=d.items||{};const ks=Object.keys(d.items);if(ks.length>=20)delete d.items[ks.sort()[0]];d.items[uid8()]={subject:sub.value.trim().slice(0,80),message:msg.value.trim().slice(0,1000),createdAt:Date.now()}});sub.value='';msg.value='';toast(t('sent'),'good')}catch(e){dbFail(e)}}}))))}
const PAGES={about:'about',privacy:'privacy',terms:'terms'};
function viewStatic(k){const items=I[LANG]['page_'+k]||I.en['page_'+k];
 $('#view').replaceChildren(h('div',{class:'head'},h('h1',{text:t('nav_'+k)})),h('div',{class:'prose',style:'max-width:760px'},items.map(([a,b])=>[h('h3',{text:a}),h('p',{text:b})])))}

/* ---------- Router ---------- */
const NAV=[['home','home','M3 11 12 3l9 8M5 10v10h5v-6h4v6h5V10'],['studio','studio','M4 20 18 6l2 2L6 22H4zM14 4l2-2 6 6-2 2M3 5h4M5 3v4'],['tools','tools','M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z'],['community','community','M16 11a3 3 0 1 0-3-3M9 12a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7zM2 20c0-3.5 3-5.5 7-5.5s7 2 7 5.5M17 14.5c2.6.3 5 1.8 5 5']];
const NAV2=[['profile','profile','M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8zM4 21c0-4 3.6-6 8-6s8 2 8 6'],['account','account','M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM19 12l2-1-2-4-2 .8-1.6-1L15 4h-4l-.4 2.8-1.6 1L7 7 5 11l2 1v1l-2 1 2 4 2-.8 1.6 1L11 20h4l.4-2.8 1.6-1 2 .8 2-4-2-1z'],['about','about','M12 22a10 10 0 1 0 0-20 10 10 0 0 0 0 20zM12 11v6M12 7.5v.5'],['contact','contact','M3 6h18v12H3zM3 7l9 7 9-7'],['privacy','privacy','M12 3 4 6v6c0 5 3.5 8 8 9 4.5-1 8-4 8-9V6z'],['terms','terms','M6 3h9l4 4v14H6zM14 3v5h5M9 13h7M9 17h7']];
const ico=d=>h('span',{html:'<svg viewBox="0 0 24 24" aria-hidden="true"><path d="'+d+'"/></svg>'}).firstChild;
function route(){const raw=(location.hash||'#home').slice(1)||'home';const cur=raw.startsWith('script-')?'community':raw.startsWith('user-')?'community':raw;
 document.title='Roblox Studio AI Assistant';
 $('#nav').replaceChildren(h('div',{class:'grp',text:t('grp_main')}),...NAV.map(([k,l,d])=>h('a',{href:'#'+k,class:cur===k?'on':'','aria-current':cur===k?'page':null},ico(d),t('nav_'+k))),
  h('div',{class:'grp',text:t('grp_you')}),...NAV2.map(([k,l,d])=>h('a',{href:'#'+k,class:cur===k?'on':'','aria-current':cur===k?'page':null},ico(d),t('nav_'+k))));
 $('#langBtn').textContent=LANG==='ar'?'English':'العربية';
 paintWho();paintBanner();closeSide();
 if(raw.startsWith('script-'))viewPost(raw.slice(7));else if(raw.startsWith('user-'))viewProfile(raw.slice(5));
 else({home:viewHome,studio:viewStudio,tools:viewTools,community:viewCommunity,profile:()=>viewProfile(null),account:viewAccount,contact:viewContact,about:()=>viewStatic('about'),privacy:()=>viewStatic('privacy'),terms:()=>viewStatic('terms')}[raw]||viewHome)();
 window.scrollTo(0,0)}
function refresh(){paintWho();paintBanner();const raw=(location.hash||'#home').slice(1)||'home';
 if(!(['home','community','profile','account'].includes(raw)||raw.startsWith('script-')||raw.startsWith('user-')))return;
 const a=document.activeElement,keep=a&&a.id&&$('#view').contains(a)?{id:a.id,v:a.value,s:a.selectionStart,e:a.selectionEnd}:null;
 const y=window.scrollY;
 if(raw==='account'&&S._acct===!!me())return;
 (raw.startsWith('script-')?()=>viewPost(raw.slice(7)):raw.startsWith('user-')?()=>viewProfile(raw.slice(5)):raw==='profile'?()=>viewProfile(null):({home:viewHome,community:viewCommunity}[raw]||viewAccount))();
 if(keep){const el=document.getElementById(keep.id);if(el){el.value=keep.v;el.focus();try{el.setSelectionRange(keep.s,keep.e)}catch(e){}}}
 window.scrollTo(0,y)}
function paintWho(){const u=me(),b=$('#who');b.replaceChildren(avatar(u),h('span',{},h('b',{text:u?u.username:t('guest')}),h('small',{text:u?t('signed_in'):(S.db&&S.uid?t('create_account'):t('offline'))})));
 b.onclick=()=>{if(u)location.hash='#profile';else if(S.db&&S.uid&&S.usersOK)openSignup();else toast(S.db&&S.uid?t('db_wait'):t('need_db'),'bad')}}
function paintBanner(){const b=$('#banner');const m=!S.db?t('b_nodb'):S.dbErr?t('b_dberr'):S.dbSlow&&!S.usersOK?t('b_slow'):!S.sample?t('b_nosample'):'';b.replaceChildren(...(m?[h('div',{class:'banner',text:m})]:[]))}
function setLang(l){LANG=l;try{localStorage.setItem('lang',l)}catch(e){}applyLang();route()}
const side=$('#side'),scrim=$('#scrim');
function closeSide(){side.classList.remove('open');scrim.classList.remove('open')}
$('#menuBtn').onclick=()=>{side.classList.toggle('open');scrim.classList.toggle('open')};scrim.onclick=closeSide;
$('#langBtn').onclick=()=>setLang(LANG==='ar'?'en':'ar');
window.addEventListener('hashchange',route);
async function boot(){applyLang();route();
 const c=window.claude;if(!c||!c.use){paintBanner();return}
 const get=async n=>{try{return await c.use(n)}catch(e){return null}};
 const [db,user,sample,dl]=await Promise.all([get('db'),get('user'),get('sample'),get('downloads')]);
 S.sample=sample;S.dl=dl;
 if(db&&user){S.uid=await user.id();if(S.uid){S.db=db;startData()}}
 paintWho();paintBanner()}
Object.assign(I.en,{
someone:'Someone',err_full:'Your storage space in this app is full. Delete something and try again.',err_db:'Could not reach the database. Try again in a moment.',need_db:'The database is not available in this view, so this action cannot be saved.',db_wait:'Still connecting to the database. Try again in a few seconds.',
create_account:'Create account',signup_title:'Create your account',signup_note:'Your profile is tied to the Claude account you opened this page with. Pick a public name and a color.',username:'Username',bio:'Bio',avatar_color:'Avatar color',cancel:'Cancel',welcome:'Account created. Welcome!',
err_username:'Use 3 to 20 letters, numbers or underscores.',err_taken:'That username is taken.',
l_comment:'A multi-line comment is never closed.',l_string:'A string is not closed on this line.',l_bracket:'Unexpected "{0}".',l_end:'Extra "end" with nothing to close.',l_until:'"repeat" must be closed with "until", not "end".',l_until2:'"until" without a matching "repeat".',l_open:'"{0}" is never closed.',l_missing:'This "{2}" block is missing "{1}".',line:'Line',
lint_ok:'Quick check: no obvious syntax problems. This is not a full compiler, so test in Studio.',
e_not_granted:'Claude access was declined for this page. Allow it to use the AI features.',e_rate:'Too many requests right now. Wait a moment and try again.',e_disabled:'Claude is not available for this account.',e_refused:'Claude declined this request. Change what you are asking for.',e_big:'The script is too long to send. Use a shorter part.',e_session:'Your session expired. Sign in again.',e_upstream:'The AI request failed. Try again.',
ai_unavailable:'AI is not available in this view. Open the page inside Claude.',need_prompt:'Describe what you want first, or pick a tool.',need_code:'There is no code in the editor yet.',truncated:'The answer was cut short. Ask for a smaller piece.',
busy_generate:'Claude is writing your script. This can take up to a minute.',busy_improve:'Claude is reviewing and improving your script.',busy_fix:'Claude is looking for the error.',busy_explain:'Claude is reading your script.',
studio_title:'Create',studio_sub:'Describe what you want, edit the result, and paste it into Roblox Studio.',describe:'What should the script do?',prompt_ph:'Example: a door that opens when a player presses E and closes after 5 seconds',auto:'Auto',script_type:'Script type',platform:'Platform',plat_lite:'Studio Lite (phone)',plat_studio:'Studio (computer)',generate:'Generate',improve:'Improve',stop:'Stop',
ai_note:'Answers come from Claude using your own Claude account. No API key is stored in this page.',explanation:'Explanation and usage',script_name:'Script name',copy:'Copy Script',download:'Download',clear:'Clear',fix_error:'Fix Error',explain_code:'Explain Code',err_paste:'Paste the error from the Output window (optional)',save_lib:'Save to my library',publish:'Publish to community',
copied:'Copied.',copy_manual:'Copy was blocked. The code is selected, press copy on your keyboard.',dl_na:'Downloads are not available in this view. Use Copy Script.',saved:'Saved.',need_name:'Give the script a name of at least 3 characters before publishing.',err_long:'Published scripts can be up to 12,000 characters.',published:'Published.',clear_tool:'Remove tool',
tools_title:'Script generators',tools_sub:'Pick a system. It opens in Create with a ready brief, and you can add your own details.',
no_desc:'No description.',no_results:'No scripts match your search.',no_posts:'No scripts have been published yet.',start_creating:'Start Creating',n_scripts:'{0} scripts',comments:'Comments',community_title:'Community',community_sub:'Scripts published by other creators. Copy them, open them in the editor, like and comment.',search_ph:'Search title, description, code or author',sort_new:'Newest',sort_likes:'Most liked',
post_missing:'This script was not found. It may have been removed.',loading:'Loading...',back:'Back',like:'Like',share:'Share',link_copied:'Link copied.',open_studio:'Open in editor',unpublish:'Unpublish',deleted:'Deleted.',comment_ph:'Write a comment',send:'Send',delete:'Delete',no_comments:'No comments yet.',
no_account:'You have not created an account yet.',user_missing:'This user was not found.',edit_profile:'Edit profile',no_bio:'No bio yet.',st_created:'Scripts created',st_published:'Published',st_saved:'Saved',st_likes:'Likes received',my_saved:'My saved scripts',no_saved:'You have not saved any scripts.',published_list:'Published scripts',no_posts_user:'Nothing published yet.',
account_title:'Account settings',language:'Language',save:'Save',your_data:'Your data',your_data_note:'You can download your scripts or delete your profile, saved scripts, posts, comments and likes from this app.',export_data:'Download my data',delete_data:'Delete my account data',confirm_delete:'Press again to delete everything',
hero_title:'Write Roblox scripts with <em>an AI that knows Luau</em>',hero_sub:'Describe a system, get a complete script, fix errors, and share it. Built for Roblox Studio Lite on your phone and Roblox Studio on your computer.',explore_scripts:'Explore Scripts',my_profile:'My Profile',example:'Example output',
features:'What you can do',f1:'Generate scripts',f1d:'Describe a feature in your own words and get a full script with the type and place to put it.',f2:'Fix errors',f2d:'Paste the Output error and the script. Claude finds the cause and returns working code.',f3:'Improve and explain',f3d:'Make existing code safer and faster, or get a plain explanation of every part.',f4:'15 generators',f4d:'Lobby, teleport, monster AI, pathfinding, camera, jumpscare, GUI, inventory, quests and more.',f5:'Code editor',f5d:'Colored Luau, quick syntax check, copy, download and clear in one place.',f6:'Community',f6d:'Publish scripts, search what others made, like, comment and share profiles.',
top_tools:'Most used generators',no_usage:'No generator has been used yet. Usage is counted from scripts generated by this app\'s members.',latest:'Latest published scripts',
contact_title:'Contact',contact_sub:'Send a message to the owner of this app. Messages are stored in the app database and only the owner can read them.',subject:'Subject',message:'Message',err_contact:'Write a subject (3+ characters) and a message (10+ characters).',sent:'Message sent.',
grp_main:'Tools',grp_you:'You',nav_home:'Home',nav_studio:'Create',nav_tools:'Generators',nav_community:'Community',nav_profile:'My profile',nav_account:'Settings',nav_about:'About us',nav_contact:'Contact',nav_privacy:'Privacy policy',nav_terms:'Terms of service',guest:'Guest',signed_in:'Signed in',offline:'Offline',
b_nodb:'The database is not available here, so accounts, saving and the community are off. Open the page inside Claude to use them.',b_dberr:'The database returned an error. Some data may be missing.',b_slow:'Still connecting to the database. Data shown may be out of date.',b_nosample:'AI generation is not available in this view. You can still edit and read scripts.',
page_about:[['What this is','Roblox Studio AI Assistant helps Roblox developers write, fix, improve and explain Luau scripts. It supports Roblox Studio Lite on phones and Roblox Studio on computers.'],['How the AI works','Requests are answered by Claude through your own Claude account. This page does not contain an API key and has no server of its own.'],['How data is stored','Profiles, saved scripts, posts, comments and likes are stored in this app\'s database, so they stay after you close the page.'],['Not affiliated','This is an independent tool. It is not made by or endorsed by Roblox Corporation.']],
page_privacy:[['What is stored','Your chosen username, bio and color; scripts you save or publish; comments, likes and messages you send; and how many scripts and which generators you used.'],['Who can see it','Profiles, published scripts, comments and likes are visible to everyone who can open this app. Saved scripts are private to you. Contact messages are readable by the app owner only.'],['AI requests','When you press Generate, Improve, Fix or Explain, your prompt and the code in the editor are sent to Claude using your account. Do not put passwords or private keys in scripts.'],['Your control','You can edit your profile, unpublish scripts, or delete all your data in Settings at any time.']],
page_terms:[['Using the app','Use the app for making Roblox experiences. Do not publish scripts meant to steal accounts, harass players or break Roblox rules.'],['Your scripts','You keep the rights to what you write. By publishing, you allow other members to read, copy and open your script.'],['AI output','Generated code can contain mistakes. Test it in Studio before you publish your game. The quick syntax check is not a compiler.'],['Changes and removal','Content that breaks these terms may be removed by the app owner. The app is provided as is, without warranty.']]
});
Object.assign(I.ar,{
someone:'شخص ما',err_full:'مساحتك في التطبيق ممتلئة. احذف شيئًا وحاول مجددًا.',err_db:'تعذّر الوصول إلى قاعدة البيانات. حاول بعد قليل.',need_db:'قاعدة البيانات غير متاحة في هذا العرض، لذلك لا يمكن حفظ هذا الإجراء.',db_wait:'ما زال الاتصال بقاعدة البيانات جاريًا. حاول بعد ثوانٍ.',
create_account:'إنشاء حساب',signup_title:'أنشئ حسابك',signup_note:'ملفك الشخصي مرتبط بحساب Claude الذي فتحت به الصفحة. اختر اسمًا عامًا ولونًا.',username:'اسم المستخدم',bio:'الوصف',avatar_color:'لون الصورة الشخصية',cancel:'إلغاء',welcome:'تم إنشاء الحساب. أهلًا بك!',
err_username:'استخدم من 3 إلى 20 حرفًا أو رقمًا أو شرطة سفلية.',err_taken:'اسم المستخدم مستخدم بالفعل.',
l_comment:'تعليق متعدد الأسطر لم يُغلق.',l_string:'نص بين علامتي اقتباس لم يُغلق في هذا السطر.',l_bracket:'قوس غير متوقع "{0}".',l_end:'كلمة "end" زائدة ولا يوجد ما تغلقه.',l_until:'يجب إغلاق "repeat" بـ "until" وليس "end".',l_until2:'كلمة "until" بدون "repeat" مقابلة.',l_open:'القوس "{0}" لم يُغلق.',l_missing:'كتلة "{2}" هذه تنقصها "{1}".',line:'السطر',
lint_ok:'فحص سريع: لا توجد أخطاء صياغة واضحة. هذا ليس مترجمًا كاملًا، فجرّب الكود في Studio.',
e_not_granted:'تم رفض إذن Claude لهذه الصفحة. اسمح به لاستخدام ميزات الذكاء الاصطناعي.',e_rate:'طلبات كثيرة الآن. انتظر قليلًا ثم حاول.',e_disabled:'Claude غير متاح لهذا الحساب.',e_refused:'رفض Claude هذا الطلب. غيّر ما تطلبه.',e_big:'السكريبت طويل جدًا للإرسال. استخدم جزءًا أقصر.',e_session:'انتهت الجلسة. سجّل الدخول مجددًا.',e_upstream:'فشل طلب الذكاء الاصطناعي. حاول مرة أخرى.',
ai_unavailable:'الذكاء الاصطناعي غير متاح في هذا العرض. افتح الصفحة داخل Claude.',need_prompt:'اكتب وصف ما تريده أولًا أو اختر أداة.',need_code:'لا يوجد كود في المحرر بعد.',truncated:'انقطعت الإجابة. اطلب جزءًا أصغر.',
busy_generate:'Claude يكتب السكريبت. قد يستغرق ذلك حتى دقيقة.',busy_improve:'Claude يراجع السكريبت ويحسّنه.',busy_fix:'Claude يبحث عن الخطأ.',busy_explain:'Claude يقرأ السكريبت.',
studio_title:'إنشاء',studio_sub:'صف ما تريد، عدّل النتيجة، ثم الصقها في Roblox Studio.',describe:'ماذا يجب أن يفعل السكريبت؟',prompt_ph:'مثال: باب يُفتح عندما يضغط اللاعب E ويُغلق بعد 5 ثوانٍ',auto:'تلقائي',script_type:'نوع السكريبت',platform:'المنصة',plat_lite:'Studio Lite (الهاتف)',plat_studio:'Studio (الكمبيوتر)',generate:'إنشاء',improve:'تحسين',stop:'إيقاف',
ai_note:'الإجابات من Claude عبر حسابك أنت. لا يُخزَّن أي مفتاح API في هذه الصفحة.',explanation:'الشرح وطريقة الاستخدام',script_name:'اسم السكريبت',copy:'نسخ السكريبت',download:'تنزيل',clear:'مسح',fix_error:'إصلاح الخطأ',explain_code:'شرح الكود',err_paste:'الصق الخطأ من نافذة Output (اختياري)',save_lib:'حفظ في مكتبتي',publish:'نشر في المجتمع',
copied:'تم النسخ.',copy_manual:'تم حظر النسخ. الكود محدد، انسخه من لوحة المفاتيح.',dl_na:'التنزيل غير متاح في هذا العرض. استخدم نسخ السكريبت.',saved:'تم الحفظ.',need_name:'اكتب اسمًا للسكريبت من 3 أحرف على الأقل قبل النشر.',err_long:'يمكن نشر سكريبتات حتى 12000 حرف.',published:'تم النشر.',clear_tool:'إزالة الأداة',
tools_title:'مولّدات السكريبتات',tools_sub:'اختر نظامًا. يُفتح في صفحة الإنشاء مع وصف جاهز ويمكنك إضافة تفاصيلك.',
no_desc:'بدون وصف.',no_results:'لا توجد سكريبتات تطابق بحثك.',no_posts:'لم يُنشر أي سكريبت بعد.',start_creating:'ابدأ الإنشاء',n_scripts:'{0} سكريبت',comments:'التعليقات',community_title:'المجتمع',community_sub:'سكريبتات نشرها مطورون آخرون. انسخها وافتحها في المحرر وأعجب وعلّق.',search_ph:'ابحث في العنوان أو الوصف أو الكود أو الكاتب',sort_new:'الأحدث',sort_likes:'الأكثر إعجابًا',
post_missing:'لم يُعثر على هذا السكريبت. ربما حُذف.',loading:'جارٍ التحميل...',back:'رجوع',like:'إعجاب',share:'مشاركة',link_copied:'تم نسخ الرابط.',open_studio:'فتح في المحرر',unpublish:'إلغاء النشر',deleted:'تم الحذف.',comment_ph:'اكتب تعليقًا',send:'إرسال',delete:'حذف',no_comments:'لا توجد تعليقات بعد.',
no_account:'لم تنشئ حسابًا بعد.',user_missing:'لم يُعثر على هذا المستخدم.',edit_profile:'تعديل الملف الشخصي',no_bio:'لا يوجد وصف بعد.',st_created:'سكريبتات أنشأها',st_published:'منشورة',st_saved:'محفوظة',st_likes:'إعجابات تلقاها',my_saved:'سكريبتاتي المحفوظة',no_saved:'لم تحفظ أي سكريبت.',published_list:'السكريبتات المنشورة',no_posts_user:'لا شيء منشور بعد.',
account_title:'إعدادات الحساب',language:'اللغة',save:'حفظ',your_data:'بياناتك',your_data_note:'يمكنك تنزيل سكريبتاتك أو حذف ملفك الشخصي والسكريبتات المحفوظة والمنشورات والتعليقات والإعجابات من هذا التطبيق.',export_data:'تنزيل بياناتي',delete_data:'حذف بيانات حسابي',confirm_delete:'اضغط مرة أخرى لحذف كل شيء',
hero_title:'اكتب سكريبتات Roblox مع <em>ذكاء اصطناعي يعرف Luau</em>',hero_sub:'صف النظام، واحصل على سكريبت كامل، وأصلح الأخطاء، وشاركه. مناسب لـ Roblox Studio Lite على الهاتف وRoblox Studio على الكمبيوتر.',explore_scripts:'استكشف السكريبتات',my_profile:'ملفي الشخصي',example:'مثال لناتج',
features:'ماذا يمكنك أن تفعل',f1:'إنشاء السكريبتات',f1d:'صف الميزة بكلماتك واحصل على سكريبت كامل مع نوعه ومكان وضعه.',f2:'إصلاح الأخطاء',f2d:'الصق خطأ Output والسكريبت. يجد Claude السبب ويعيد كودًا يعمل.',f3:'التحسين والشرح',f3d:'اجعل الكود الحالي أكثر أمانًا وسرعة، أو احصل على شرح مبسط لكل جزء.',f4:'15 مولّدًا',f4d:'لوبي وانتقال وذكاء وحوش وإيجاد طريق وكاميرا ورعب مفاجئ وواجهات وحقيبة ومهام وغيرها.',f5:'محرر أكواد',f5d:'Luau ملوّن وفحص سريع للصياغة ونسخ وتنزيل ومسح في مكان واحد.',f6:'المجتمع',f6d:'انشر السكريبتات وابحث فيما صنعه الآخرون وأعجب وعلّق وشارك الملفات الشخصية.',
top_tools:'أكثر المولّدات استخدامًا',no_usage:'لم يُستخدم أي مولّد بعد. يُحسب الاستخدام من السكريبتات التي ينشئها أعضاء هذا التطبيق.',latest:'آخر السكريبتات المنشورة',
contact_title:'اتصل بنا',contact_sub:'أرسل رسالة إلى مالك هذا التطبيق. تُحفظ الرسائل في قاعدة بيانات التطبيق ولا يقرأها إلا المالك.',subject:'الموضوع',message:'الرسالة',err_contact:'اكتب موضوعًا (3 أحرف فأكثر) ورسالة (10 أحرف فأكثر).',sent:'تم إرسال الرسالة.',
grp_main:'الأدوات',grp_you:'أنت',nav_home:'الرئيسية',nav_studio:'إنشاء',nav_tools:'المولّدات',nav_community:'المجتمع',nav_profile:'ملفي الشخصي',nav_account:'الإعدادات',nav_about:'من نحن',nav_contact:'اتصل بنا',nav_privacy:'سياسة الخصوصية',nav_terms:'شروط الخدمة',guest:'زائر',signed_in:'مسجّل الدخول',offline:'غير متصل',
b_nodb:'قاعدة البيانات غير متاحة هنا، لذلك الحسابات والحفظ والمجتمع متوقفة. افتح الصفحة داخل Claude لاستخدامها.',b_dberr:'أعادت قاعدة البيانات خطأ. قد تنقص بعض البيانات.',b_slow:'ما زال الاتصال بقاعدة البيانات جاريًا. قد تكون البيانات المعروضة قديمة.',b_nosample:'إنشاء الذكاء الاصطناعي غير متاح في هذا العرض. ما زال بإمكانك قراءة السكريبتات وتعديلها.',
page_about:[['ما هذا','Roblox Studio AI Assistant يساعد مطوري Roblox على كتابة سكريبتات Luau وإصلاحها وتحسينها وشرحها. يدعم Roblox Studio Lite على الهاتف وRoblox Studio على الكمبيوتر.'],['كيف يعمل الذكاء الاصطناعي','يجيب Claude على الطلبات عبر حسابك أنت. لا تحتوي الصفحة على مفتاح API وليس لها خادم خاص.'],['كيف تُخزَّن البيانات','الملفات الشخصية والسكريبتات المحفوظة والمنشورات والتعليقات والإعجابات تُحفظ في قاعدة بيانات التطبيق، فتبقى بعد إغلاق الصفحة.'],['غير تابع','هذه أداة مستقلة. لم تصنعها شركة Roblox ولا تدعمها.']],
page_privacy:[['ما الذي يُخزَّن','اسم المستخدم والوصف واللون الذي تختاره، والسكريبتات التي تحفظها أو تنشرها، والتعليقات والإعجابات والرسائل التي ترسلها، وعدد السكريبتات التي أنشأتها وأي المولّدات استخدمتها.'],['من يستطيع رؤيته','الملفات الشخصية والسكريبتات المنشورة والتعليقات والإعجابات ظاهرة لكل من يستطيع فتح هذا التطبيق. السكريبتات المحفوظة خاصة بك. رسائل التواصل يقرؤها مالك التطبيق فقط.'],['طلبات الذكاء الاصطناعي','عند الضغط على إنشاء أو تحسين أو إصلاح أو شرح، يُرسل وصفك والكود الموجود في المحرر إلى Claude عبر حسابك. لا تضع كلمات مرور أو مفاتيح خاصة في السكريبتات.'],['تحكمك','يمكنك تعديل ملفك الشخصي أو إلغاء نشر السكريبتات أو حذف كل بياناتك من الإعدادات في أي وقت.']],
page_terms:[['استخدام التطبيق','استخدم التطبيق لصنع تجارب Roblox. لا تنشر سكريبتات هدفها سرقة الحسابات أو مضايقة اللاعبين أو كسر قواعد Roblox.'],['سكريبتاتك','تبقى حقوق ما تكتبه لك. بالنشر تسمح للأعضاء الآخرين بقراءة سكريبتك ونسخه وفتحه.'],['ناتج الذكاء الاصطناعي','قد يحتوي الكود المولَّد على أخطاء. جرّبه في Studio قبل نشر لعبتك. الفحص السريع للصياغة ليس مترجمًا.'],['التغييرات والإزالة','قد يزيل مالك التطبيق المحتوى المخالف لهذه الشروط. يُقدَّم التطبيق كما هو دون ضمان.']]
});
boot();
</script>
