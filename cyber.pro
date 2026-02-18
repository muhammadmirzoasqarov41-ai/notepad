<!DOCTYPE html>
<html lang="uz">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0">
<title>Cyber-Notes Pro</title>
<link href="https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@300;400;600;700&family=Syne:wght@400;600;800&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
:root{
  --bg:#080c10;
  --bg2:#0d1318;
  --bg3:#111820;
  --card:#131b24;
  --border:#1e2d3d;
  --border2:#2a3f52;
  --text:#cdd9e5;
  --text2:#8da3b9;
  --text3:#506070;
  --green:#39d353;
  --blue:#58a6ff;
  --purple:#a371f7;
  --orange:#f0883e;
  --red:#f85149;
  --yellow:#e3b341;
  --cyan:#76e3ea;
  --accent:#0d419d;
  --glow: 0 0 20px rgba(88,166,255,0.15);
  --font-mono:'JetBrains Mono',monospace;
  --font-ui:'Syne',sans-serif;
}
html{scroll-behavior:smooth;}
body{
  font-family:var(--font-mono);
  background:var(--bg);
  color:var(--text);
  min-height:100vh;
  overflow-x:hidden;
}

/* SCROLLBAR */
::-webkit-scrollbar{width:5px;height:5px;}
::-webkit-scrollbar-track{background:var(--bg);}
::-webkit-scrollbar-thumb{background:var(--border2);border-radius:10px;}
::-webkit-scrollbar-thumb:hover{background:var(--blue);}

/* SCANLINE overlay */
body::before{
  content:'';position:fixed;top:0;left:0;width:100%;height:100%;
  background:repeating-linear-gradient(0deg,transparent,transparent 2px,rgba(0,0,0,0.03) 2px,rgba(0,0,0,0.03) 4px);
  pointer-events:none;z-index:9999;
}

/* NOISE texture */
body::after{
  content:'';position:fixed;top:0;left:0;width:100%;height:100%;
  background-image:url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.03'/%3E%3C/svg%3E");
  pointer-events:none;z-index:9998;opacity:0.4;
}

/* LAYOUT */
#app{display:grid;grid-template-rows:auto 1fr;min-height:100vh;max-width:1400px;margin:0 auto;padding:0 10px;}

/* HEADER */
header{
  padding:12px 0 10px;
  border-bottom:1px solid var(--border);
  position:sticky;top:0;z-index:100;
  background:rgba(8,12,16,0.95);
  backdrop-filter:blur(20px);
}
.header-inner{display:flex;align-items:center;justify-content:space-between;gap:10px;flex-wrap:wrap;}
.logo{
  font-family:var(--font-ui);
  font-weight:800;
  font-size:1.3rem;
  color:var(--blue);
  display:flex;align-items:center;gap:8px;
  text-shadow:0 0 20px rgba(88,166,255,0.5);
  letter-spacing:-0.5px;
}
.logo span{color:var(--green);font-size:0.85rem;font-weight:400;font-family:var(--font-mono);}
.header-actions{display:flex;gap:6px;align-items:center;flex-wrap:wrap;}
.hbtn{
  background:var(--bg3);border:1px solid var(--border);color:var(--text2);
  padding:6px 10px;border-radius:6px;cursor:pointer;font-size:12px;
  font-family:var(--font-mono);transition:all 0.2s;white-space:nowrap;
}
.hbtn:hover{border-color:var(--blue);color:var(--blue);}
#themeBtn{font-size:16px;padding:6px 8px;}

/* MAIN GRID */
.main-grid{
  display:grid;
  grid-template-columns:240px 1fr;
  gap:0;
  height:calc(100vh - 65px);
  overflow:hidden;
}
@media(max-width:768px){
  .main-grid{grid-template-columns:1fr;height:auto;overflow:visible;}
  #sidebar{display:none;position:fixed;top:0;left:0;width:85%;max-width:300px;height:100vh;z-index:500;transform:translateX(-100%);transition:transform 0.3s;}
  #sidebar.open{display:flex;transform:translateX(0);}
  .sidebar-overlay{display:none;position:fixed;inset:0;background:rgba(0,0,0,0.6);z-index:499;}
  .sidebar-overlay.show{display:block;}
}

/* SIDEBAR */
#sidebar{
  background:var(--bg2);
  border-right:1px solid var(--border);
  display:flex;flex-direction:column;
  overflow:hidden;
}
.sidebar-section{padding:12px;border-bottom:1px solid var(--border);}
.sidebar-section h3{
  font-family:var(--font-ui);font-size:10px;font-weight:600;
  color:var(--text3);letter-spacing:2px;text-transform:uppercase;margin-bottom:8px;
}
.sidebar-search{
  width:100%;background:var(--bg3);border:1px solid var(--border);
  color:var(--text);padding:7px 10px;border-radius:6px;font-size:12px;
  font-family:var(--font-mono);transition:border-color 0.2s;
}
.sidebar-search:focus{outline:none;border-color:var(--blue);}
.sidebar-search::placeholder{color:var(--text3);}

/* CATEGORY LIST */
.cat-list{display:flex;flex-direction:column;gap:2px;}
.cat-item{
  display:flex;align-items:center;justify-content:space-between;
  padding:7px 10px;border-radius:6px;cursor:pointer;
  font-size:12px;color:var(--text2);transition:all 0.15s;
  border:1px solid transparent;
}
.cat-item:hover{background:var(--bg3);color:var(--text);}
.cat-item.active{background:rgba(88,166,255,0.1);border-color:rgba(88,166,255,0.3);color:var(--blue);}
.cat-count{
  background:var(--bg3);color:var(--text3);
  padding:1px 6px;border-radius:10px;font-size:10px;
}
.cat-item.active .cat-count{background:rgba(88,166,255,0.2);color:var(--blue);}

/* TAGS */
.tags-cloud{display:flex;flex-wrap:wrap;gap:4px;}
.tag-chip{
  font-size:10px;padding:2px 7px;border-radius:4px;cursor:pointer;
  border:1px solid var(--border);color:var(--text2);background:var(--bg3);
  transition:all 0.15s;
}
.tag-chip:hover,.tag-chip.active{border-color:var(--purple);color:var(--purple);background:rgba(163,113,247,0.1);}

/* STATS */
.stats-grid{display:grid;grid-template-columns:1fr 1fr;gap:6px;}
.stat-box{
  background:var(--bg3);border:1px solid var(--border);
  border-radius:6px;padding:8px 10px;text-align:center;
}
.stat-num{font-family:var(--font-ui);font-size:1.4rem;font-weight:800;color:var(--blue);}
.stat-lbl{font-size:9px;color:var(--text3);letter-spacing:1px;text-transform:uppercase;margin-top:1px;}

/* POMODORO */
.pomo-display{
  text-align:center;
  background:var(--bg3);border:1px solid var(--border);
  border-radius:8px;padding:10px;
}
.pomo-time{
  font-family:var(--font-ui);font-size:2rem;font-weight:800;
  color:var(--green);text-shadow:0 0 15px rgba(57,211,83,0.3);
  letter-spacing:2px;transition:color 0.3s;
}
.pomo-time.warning{color:var(--orange);text-shadow:0 0 15px rgba(240,136,62,0.4);}
.pomo-time.danger{color:var(--red);text-shadow:0 0 15px rgba(248,81,73,0.4);}
.pomo-label{font-size:10px;color:var(--text3);margin-bottom:6px;letter-spacing:1px;}
.pomo-progress{
  width:100%;height:3px;background:var(--border);
  border-radius:10px;margin:6px 0;overflow:hidden;
}
.pomo-bar{height:100%;background:var(--green);border-radius:10px;transition:width 1s linear,background 0.3s;}
.pomo-btns{display:flex;gap:4px;justify-content:center;margin-top:6px;}
.pomo-btn{
  flex:1;padding:5px;border:1px solid var(--border);background:var(--bg);
  color:var(--text2);border-radius:5px;cursor:pointer;font-size:11px;
  font-family:var(--font-mono);transition:all 0.15s;
}
.pomo-btn:hover{border-color:var(--green);color:var(--green);}
.pomo-btn.active-btn{background:rgba(57,211,83,0.1);border-color:var(--green);color:var(--green);}

/* CONTENT AREA */
#content{
  display:flex;flex-direction:column;
  overflow:hidden;
}

/* TOOLBAR */
.toolbar{
  display:flex;align-items:center;gap:6px;
  padding:10px 12px;border-bottom:1px solid var(--border);
  flex-wrap:wrap;background:var(--bg2);
}
.toolbar-group{display:flex;gap:4px;align-items:center;}
.toolbar-sep{width:1px;height:20px;background:var(--border);margin:0 2px;}
.tbtn{
  background:transparent;border:1px solid transparent;color:var(--text2);
  padding:5px 8px;border-radius:5px;cursor:pointer;font-size:12px;
  font-family:var(--font-mono);transition:all 0.15s;white-space:nowrap;
}
.tbtn:hover{background:var(--bg3);border-color:var(--border);color:var(--text);}
.tbtn.active{background:rgba(88,166,255,0.1);border-color:rgba(88,166,255,0.3);color:var(--blue);}
select.tbtn{appearance:none;padding-right:20px;background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='10' height='6'%3E%3Cpath d='M0 0l5 6 5-6z' fill='%23506070'/%3E%3C/svg%3E");background-repeat:no-repeat;background-position:right 6px center;}

/* EDITOR PANEL */
.editor-panel{
  display:flex;flex-direction:column;
  flex:1;overflow:hidden;
  position:relative;
}
.editor-meta{
  display:flex;align-items:center;gap:8px;
  padding:8px 12px;border-bottom:1px solid var(--border);
  flex-wrap:wrap;background:var(--bg2);
}
#noteTitleInput{
  flex:1;min-width:150px;background:transparent;border:none;
  color:var(--text);font-family:var(--font-ui);font-size:1rem;
  font-weight:600;outline:none;
}
#noteTitleInput::placeholder{color:var(--text3);}
.meta-pill{
  font-size:10px;color:var(--text3);background:var(--bg3);
  border:1px solid var(--border);padding:2px 8px;border-radius:10px;
  white-space:nowrap;
}
.editor-body{
  flex:1;display:grid;
  grid-template-columns:1fr;
  overflow:hidden;
  position:relative;
}
.editor-body.split{grid-template-columns:1fr 1fr;}
#noteInput{
  width:100%;height:100%;
  background:var(--bg2);color:var(--text);
  border:none;padding:15px;resize:none;
  font-family:var(--font-mono);font-size:13px;line-height:1.8;
  outline:none;tab-size:2;
}
#noteInput::placeholder{color:var(--text3);}
#previewPanel{
  border-left:1px solid var(--border);
  padding:15px;overflow-y:auto;
  background:var(--bg2);font-size:13px;line-height:1.8;
  display:none;
}
.editor-body.split #previewPanel{display:block;}
/* Markdown preview styles */
#previewPanel h1{font-family:var(--font-ui);font-size:1.5rem;color:var(--blue);margin:0 0 10px;border-bottom:1px solid var(--border);padding-bottom:6px;}
#previewPanel h2{font-family:var(--font-ui);font-size:1.2rem;color:var(--purple);margin:12px 0 6px;}
#previewPanel h3{font-size:1rem;color:var(--cyan);margin:10px 0 5px;}
#previewPanel strong{color:var(--yellow);}
#previewPanel em{color:var(--orange);font-style:italic;}
#previewPanel code{background:var(--bg3);color:var(--green);padding:1px 5px;border-radius:3px;font-size:12px;}
#previewPanel pre{background:var(--bg3);border:1px solid var(--border);border-radius:6px;padding:10px;overflow-x:auto;margin:8px 0;}
#previewPanel pre code{background:none;padding:0;color:var(--text);}
#previewPanel blockquote{border-left:3px solid var(--blue);padding-left:12px;color:var(--text2);margin:8px 0;}
#previewPanel a{color:var(--blue);}
#previewPanel ul,#previewPanel ol{padding-left:20px;margin:6px 0;}
#previewPanel li{margin:2px 0;}
#previewPanel table{border-collapse:collapse;width:100%;margin:8px 0;}
#previewPanel th{background:var(--bg3);color:var(--blue);padding:6px 10px;border:1px solid var(--border);text-align:left;}
#previewPanel td{padding:5px 10px;border:1px solid var(--border);}
#previewPanel hr{border:none;border-top:1px solid var(--border);margin:12px 0;}

/* EDITOR FOOTER */
.editor-footer{
  display:flex;align-items:center;gap:8px;
  padding:8px 12px;border-top:1px solid var(--border);
  background:var(--bg2);flex-wrap:wrap;
}
#tagInput{
  flex:1;min-width:100px;background:transparent;border:none;
  color:var(--purple);font-family:var(--font-mono);font-size:12px;outline:none;
}
#tagInput::placeholder{color:var(--text3);}
.tag-display{display:flex;flex-wrap:wrap;gap:4px;}
.note-tag{
  font-size:10px;padding:2px 7px;border-radius:3px;
  background:rgba(163,113,247,0.1);border:1px solid rgba(163,113,247,0.3);
  color:var(--purple);cursor:pointer;
}
.note-tag:hover{background:rgba(248,81,73,0.1);border-color:var(--red);color:var(--red);}
.save-btn-main{
  background:var(--green);color:#000;border:none;
  padding:7px 16px;border-radius:6px;cursor:pointer;
  font-family:var(--font-mono);font-size:12px;font-weight:700;
  transition:all 0.2s;white-space:nowrap;
  box-shadow:0 0 15px rgba(57,211,83,0.2);
}
.save-btn-main:hover{background:#45e060;box-shadow:0 0 20px rgba(57,211,83,0.4);}
.save-btn-main:active{transform:scale(0.97);}

/* NOTES LIST */
#notesList{
  flex:1;overflow-y:auto;
  padding:12px;
  display:none;
}
#notesList.visible{display:block;}

/* NOTE CARDS */
.note-card{
  background:var(--card);
  border:1px solid var(--border);
  border-radius:8px;padding:12px 14px;
  margin-bottom:10px;cursor:pointer;
  transition:all 0.2s;position:relative;
  animation:fadeIn 0.3s ease;
}
@keyframes fadeIn{from{opacity:0;transform:translateY(-8px);}to{opacity:1;transform:translateY(0);}}
.note-card:hover{border-color:var(--border2);background:#161e28;box-shadow:var(--glow);}
.note-card.selected{border-color:var(--blue);background:rgba(88,166,255,0.05);}
.note-card.pinned{border-left:3px solid var(--yellow);}
.card-top{display:flex;align-items:flex-start;justify-content:space-between;gap:8px;margin-bottom:6px;}
.card-title{
  font-family:var(--font-ui);font-size:13px;font-weight:600;
  color:var(--text);flex:1;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;
}
.card-actions{display:flex;gap:4px;opacity:0;transition:opacity 0.2s;}
.note-card:hover .card-actions{opacity:1;}
.card-btn{
  background:none;border:none;color:var(--text3);cursor:pointer;
  font-size:13px;padding:2px 4px;border-radius:3px;transition:color 0.15s;
}
.card-btn:hover{color:var(--text);}
.card-btn.pin-btn:hover{color:var(--yellow);}
.card-btn.del-btn:hover{color:var(--red);}
.card-preview{
  font-size:11px;color:var(--text2);
  overflow:hidden;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;
  line-height:1.6;margin-bottom:6px;
}
.card-footer{display:flex;align-items:center;gap:6px;flex-wrap:wrap;}
.card-cat{
  font-size:9px;padding:2px 6px;border-radius:3px;
  letter-spacing:0.5px;text-transform:uppercase;font-weight:600;
}
.card-date{font-size:10px;color:var(--text3);}
.card-tag{font-size:9px;color:var(--purple);background:rgba(163,113,247,0.08);border:1px solid rgba(163,113,247,0.2);padding:1px 5px;border-radius:3px;}
.card-wordcount{font-size:10px;color:var(--text3);margin-left:auto;}

/* CATEGORY COLORS */
.cat-cyber{background:rgba(248,81,73,0.1);color:var(--red);border:1px solid rgba(248,81,73,0.2);}
.cat-english{background:rgba(88,166,255,0.1);color:var(--blue);border:1px solid rgba(88,166,255,0.2);}
.cat-general{background:rgba(57,211,83,0.1);color:var(--green);border:1px solid rgba(57,211,83,0.2);}
.cat-code{background:rgba(163,113,247,0.1);color:var(--purple);border:1px solid rgba(163,113,247,0.2);}
.cat-idea{background:rgba(227,179,65,0.1);color:var(--yellow);border:1px solid rgba(227,179,65,0.2);}
.cat-link{background:rgba(118,227,234,0.1);color:var(--cyan);border:1px solid rgba(118,227,234,0.2);}

/* MODAL */
.modal-overlay{
  display:none;position:fixed;inset:0;background:rgba(0,0,0,0.7);
  z-index:1000;align-items:center;justify-content:center;padding:20px;
  backdrop-filter:blur(4px);
}
.modal-overlay.show{display:flex;}
.modal{
  background:var(--bg2);border:1px solid var(--border2);
  border-radius:12px;padding:20px;width:100%;max-width:500px;
  max-height:85vh;overflow-y:auto;
  animation:modalIn 0.25s ease;
}
@keyframes modalIn{from{opacity:0;transform:scale(0.95) translateY(-10px);}to{opacity:1;transform:none;}}
.modal h2{font-family:var(--font-ui);font-size:1.1rem;margin-bottom:15px;color:var(--blue);}
.modal-close{float:right;background:none;border:none;color:var(--text3);cursor:pointer;font-size:18px;}
.modal-close:hover{color:var(--red);}
.form-group{margin-bottom:12px;}
.form-label{display:block;font-size:11px;color:var(--text3);letter-spacing:1px;text-transform:uppercase;margin-bottom:5px;}
.form-input{
  width:100%;background:var(--bg3);border:1px solid var(--border);
  color:var(--text);padding:8px 10px;border-radius:6px;font-size:13px;
  font-family:var(--font-mono);transition:border-color 0.2s;
}
.form-input:focus{outline:none;border-color:var(--blue);}
.form-textarea{height:120px;resize:vertical;}

/* TOAST */
.toast-container{position:fixed;bottom:20px;right:20px;z-index:2000;display:flex;flex-direction:column;gap:8px;}
.toast{
  background:var(--bg2);border:1px solid var(--border2);
  color:var(--text);padding:10px 16px;border-radius:8px;
  font-size:12px;font-family:var(--font-mono);
  animation:toastIn 0.3s ease;min-width:200px;
  display:flex;align-items:center;gap:8px;
  box-shadow:0 4px 20px rgba(0,0,0,0.4);
}
@keyframes toastIn{from{opacity:0;transform:translateX(20px);}to{opacity:1;transform:none;}}
.toast.success{border-left:3px solid var(--green);}
.toast.error{border-left:3px solid var(--red);}
.toast.info{border-left:3px solid var(--blue);}
.toast.warning{border-left:3px solid var(--yellow);}

/* EMPTY STATE */
.empty-state{
  display:flex;flex-direction:column;align-items:center;justify-content:center;
  height:300px;color:var(--text3);text-align:center;gap:10px;
}
.empty-state .icon{font-size:3rem;opacity:0.3;}
.empty-state p{font-size:13px;}

/* SHORTCUTS PANEL */
.shortcuts-grid{display:grid;grid-template-columns:1fr 1fr;gap:6px;}
.shortcut-item{
  display:flex;align-items:center;justify-content:space-between;
  padding:6px 8px;background:var(--bg3);border-radius:5px;font-size:11px;
}
.shortcut-key{
  background:var(--bg);border:1px solid var(--border2);
  padding:1px 5px;border-radius:3px;font-size:10px;color:var(--blue);
  white-space:nowrap;
}

/* CHAR COUNTER */
.char-counter{font-size:10px;color:var(--text3);font-family:var(--font-mono);}

/* IMPORT/EXPORT */
.ie-grid{display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-top:10px;}
.ie-btn{
  background:var(--bg3);border:1px solid var(--border);color:var(--text2);
  padding:10px;border-radius:6px;cursor:pointer;font-size:12px;
  font-family:var(--font-mono);text-align:center;transition:all 0.2s;
}
.ie-btn:hover{border-color:var(--blue);color:var(--blue);}

/* MOBILE MENU BTN */
#menuBtn{display:none;}
@media(max-width:768px){
  #menuBtn{display:flex;}
  .main-grid{height:auto;min-height:calc(100vh - 65px);}
  #content{min-height:calc(100vh - 65px);}
  .editor-body{min-height:300px;}
  #noteInput{min-height:200px;}
  .toolbar{gap:4px;}
  .stats-grid{grid-template-columns:1fr 1fr;}
  .shortcuts-grid{grid-template-columns:1fr;}
}

/* FOCUS MODE */
body.focus-mode header{opacity:0.2;}
body.focus-mode #sidebar{opacity:0.1;}
body.focus-mode .toolbar{opacity:0.2;}
body.focus-mode .editor-footer{opacity:0.2;}
body.focus-mode header:hover,body.focus-mode #sidebar:hover,body.focus-mode .toolbar:hover,body.focus-mode .editor-footer:hover{opacity:1;transition:opacity 0.3s;}
body.focus-mode #noteInput{font-size:15px;line-height:2;}

/* LIGHT THEME */
body.light{
  --bg:#f0f4f8;--bg2:#ffffff;--bg3:#e8ecf0;--card:#ffffff;
  --border:#d0d9e3;--border2:#b0bfcc;
  --text:#1a2332;--text2:#3d5166;--text3:#7a909f;
}
body.light header{background:rgba(240,244,248,0.95);}

/* WORD COUNT HIGHLIGHT */
.highlight-match{background:rgba(227,179,65,0.3);border-radius:2px;}

/* ENCRYPTED NOTE */
.note-card.encrypted .card-preview::after{content:'🔒 Encrypted';display:block;color:var(--text3);font-style:italic;}

/* LOADING */
.loading{display:inline-block;width:12px;height:12px;border:2px solid var(--border);border-top-color:var(--blue);border-radius:50%;animation:spin 0.6s linear infinite;}
@keyframes spin{to{transform:rotate(360deg);}}

/* VERSION HISTORY */
.version-item{
  padding:8px;background:var(--bg3);border-radius:6px;margin-bottom:6px;
  cursor:pointer;border:1px solid transparent;transition:all 0.15s;
}
.version-item:hover{border-color:var(--blue);}
.version-date{font-size:10px;color:var(--text3);}
.version-preview{font-size:11px;color:var(--text2);margin-top:3px;overflow:hidden;white-space:nowrap;text-overflow:ellipsis;}
</style>
</head>
<body>
<div id="app">
  <header>
    <div class="header-inner">
      <div class="logo">
        <span>⬡</span> Cyber-Notes <span>v2.0</span>
      </div>
      <div class="header-actions">
        <button class="hbtn" id="menuBtn" onclick="toggleSidebar()">☰ Menu</button>
        <button class="hbtn" onclick="openModal('searchModal')">🔍 Qidirish</button>
        <button class="hbtn" onclick="newNote()">+ Yangi</button>
        <button class="hbtn" onclick="openModal('shortcutsModal')">⌨️</button>
        <button class="hbtn" onclick="openModal('exportModal')">📤 Export</button>
        <button class="hbtn" id="focusBtn" onclick="toggleFocus()">🎯 Focus</button>
        <button class="hbtn" id="themeBtn" onclick="toggleTheme()">🌙</button>
      </div>
    </div>
  </header>

  <div class="main-grid">
    <!-- SIDEBAR -->
    <div id="sidebar">
      <div class="sidebar-section">
        <h3>Qidirish</h3>
        <input type="text" class="sidebar-search" id="sidebarSearch" placeholder="Qaydlarni qidirish..." oninput="filterNotes()">
      </div>

      <div class="sidebar-section">
        <h3>Kategoriyalar</h3>
        <div class="cat-list" id="catList">
          <div class="cat-item active" onclick="setFilter('all',this)" data-filter="all">
            <span>📋 Hammasi</span><span class="cat-count" id="cnt-all">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('Cybersecurity',this)" data-filter="Cybersecurity">
            <span>🛡️ Cybersecurity</span><span class="cat-count" id="cnt-cyber">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('English',this)" data-filter="English">
            <span>🇬🇧 English</span><span class="cat-count" id="cnt-english">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('Code',this)" data-filter="Code">
            <span>💻 Code</span><span class="cat-count" id="cnt-code">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('Idea',this)" data-filter="Idea">
            <span>💡 Idea</span><span class="cat-count" id="cnt-idea">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('Links',this)" data-filter="Links">
            <span>🔗 Links</span><span class="cat-count" id="cnt-links">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('General',this)" data-filter="General">
            <span>📝 Umumiy</span><span class="cat-count" id="cnt-general">0</span>
          </div>
          <div class="cat-item" onclick="setFilter('pinned',this)" data-filter="pinned">
            <span>📌 Pinlangan</span><span class="cat-count" id="cnt-pinned">0</span>
          </div>
        </div>
      </div>

      <div class="sidebar-section">
        <h3>Teglar</h3>
        <div class="tags-cloud" id="tagsCloud"></div>
      </div>

      <div class="sidebar-section">
        <h3>Statistika</h3>
        <div class="stats-grid">
          <div class="stat-box"><div class="stat-num" id="statNotes">0</div><div class="stat-lbl">Qaydlar</div></div>
          <div class="stat-box"><div class="stat-num" id="statWords">0</div><div class="stat-lbl">So'zlar</div></div>
          <div class="stat-box"><div class="stat-num" id="statToday">0</div><div class="stat-lbl">Bugun</div></div>
          <div class="stat-box"><div class="stat-num" id="statStreak">0</div><div class="stat-lbl">Kun streak</div></div>
        </div>
      </div>

      <div class="sidebar-section">
        <h3>Pomodoro Taymer</h3>
        <div class="pomo-display">
          <div class="pomo-label" id="pomoLabel">ISHLA • 25 DAQIQA</div>
          <div class="pomo-time" id="pomoDisplay">25:00</div>
          <div class="pomo-progress"><div class="pomo-bar" id="pomoBar" style="width:100%"></div></div>
          <div class="pomo-btns">
            <button class="pomo-btn" id="pomoBtnStart" onclick="pomoAction()">▶ Start</button>
            <button class="pomo-btn" onclick="pomoReset()">↺ Reset</button>
            <button class="pomo-btn" onclick="pomoSkip()">⏭ Skip</button>
          </div>
          <div style="font-size:10px;color:var(--text3);margin-top:6px;">
            🍅 <span id="pomoCount">0</span> session bugun
          </div>
        </div>
      </div>

      <div class="sidebar-section" style="flex:1;overflow-y:auto;">
        <h3>Tezkor havolalar</h3>
        <div style="display:flex;flex-direction:column;gap:4px;">
          <a href="https://translate.google.com" target="_blank" class="cat-item" style="text-decoration:none;font-size:11px;">🌐 Google Translate</a>
          <a href="https://developer.mozilla.org" target="_blank" class="cat-item" style="text-decoration:none;font-size:11px;">📚 MDN Docs</a>
          <a href="https://github.com" target="_blank" class="cat-item" style="text-decoration:none;font-size:11px;">🐙 GitHub</a>
          <a href="https://stackoverflow.com" target="_blank" class="cat-item" style="text-decoration:none;font-size:11px;">💬 StackOverflow</a>
          <a href="https://chatgpt.com" target="_blank" class="cat-item" style="text-decoration:none;font-size:11px;">🤖 ChatGPT</a>
          <a href="https://regexr.com" target="_blank" class="cat-item" style="text-decoration:none;font-size:11px;">🔣 RegExr</a>
        </div>
      </div>
    </div>

    <!-- CONTENT -->
    <div id="content">
      <!-- TOOLBAR -->
      <div class="toolbar">
        <div class="toolbar-group">
          <button class="tbtn active" id="editorViewBtn" onclick="switchView('editor')" title="Editor">✏️ Yozish</button>
          <button class="tbtn" id="listViewBtn" onclick="switchView('list')" title="Notes List">📋 Qaydlar</button>
        </div>
        <div class="toolbar-sep"></div>
        <div class="toolbar-group">
          <select class="tbtn" id="categorySelect">
            <option value="Cybersecurity">🛡️ Cybersecurity</option>
            <option value="English">🇬🇧 English</option>
            <option value="Code">💻 Code</option>
            <option value="Idea">💡 Idea</option>
            <option value="Links">🔗 Links</option>
            <option value="General">📝 Umumiy</option>
          </select>
        </div>
        <div class="toolbar-sep"></div>
        <div class="toolbar-group" id="formatBtns">
          <button class="tbtn" onclick="wrapText('**','**')" title="Bold">𝐁</button>
          <button class="tbtn" onclick="wrapText('*','*')" title="Italic">𝐼</button>
          <button class="tbtn" onclick="wrapText('`','`')" title="Code">&lt;/&gt;</button>
          <button class="tbtn" onclick="insertHeading()" title="Heading">H</button>
          <button class="tbtn" onclick="insertList()" title="List">≡</button>
          <button class="tbtn" onclick="insertTable()" title="Table">⊞</button>
          <button class="tbtn" onclick="insertLink()" title="Link">🔗</button>
          <button class="tbtn" onclick="insertDivider()" title="Divider">—</button>
        </div>
        <div class="toolbar-sep"></div>
        <div class="toolbar-group">
          <button class="tbtn" id="splitBtn" onclick="toggleSplit()" title="Split View">⊟ Split</button>
          <button class="tbtn" onclick="encryptNote()" title="Encrypt">🔒</button>
          <button class="tbtn" onclick="openVersionHistory()" title="Version History">⏳ Tarix</button>
          <button class="tbtn" onclick="duplicateNote()" title="Duplicate">⎘</button>
        </div>
        <div class="toolbar-sep"></div>
        <span class="char-counter" id="charCounter">0 harf · 0 so'z · 0 satr</span>
      </div>

      <!-- EDITOR -->
      <div id="editorPanel" style="display:flex;flex-direction:column;flex:1;overflow:hidden;">
        <div class="editor-meta">
          <input type="text" id="noteTitleInput" placeholder="Sarlavha kiriting..." maxlength="100">
          <span class="meta-pill" id="lastSavedPill">Saqlanmagan</span>
          <span class="meta-pill" id="readTimePill">~0 daqiqa</span>
          <span class="meta-pill" id="currentDatePill"></span>
        </div>
        <div class="editor-body" id="editorBody">
          <textarea id="noteInput" placeholder="Markdown yozing... (# Sarlavha, **qalin**, *kursiv*, `kod`, ---)" oninput="handleInput()" onkeydown="handleKeydown(event)"></textarea>
          <div id="previewPanel"></div>
        </div>
        <div class="editor-footer">
          <span style="font-size:12px;color:var(--text3)">🏷️</span>
          <input type="text" id="tagInput" placeholder="Tag qo'shing (Enter bilan)..." onkeydown="handleTagInput(event)">
          <div class="tag-display" id="tagDisplay"></div>
          <button class="save-btn-main" onclick="saveNote()">💾 SAQLASH</button>
        </div>
      </div>

      <!-- NOTES LIST -->
      <div id="notesList"></div>
    </div>
  </div>
</div>

<!-- SEARCH MODAL -->
<div class="modal-overlay" id="searchModal">
  <div class="modal">
    <button class="modal-close" onclick="closeModal('searchModal')">✕</button>
    <h2>🔍 Kengaytirilgan qidirish</h2>
    <div class="form-group">
      <input type="text" class="form-input" id="searchInput" placeholder="Qidiruv so'zi..." oninput="doSearch()">
    </div>
    <div class="form-group">
      <label class="form-label">Kategoriya</label>
      <select class="form-input" id="searchCat" onchange="doSearch()">
        <option value="">Hammasi</option>
        <option value="Cybersecurity">Cybersecurity</option>
        <option value="English">English</option>
        <option value="Code">Code</option>
        <option value="Idea">Idea</option>
        <option value="Links">Links</option>
        <option value="General">Umumiy</option>
      </select>
    </div>
    <div class="form-group">
      <label class="form-label">Saralash</label>
      <select class="form-input" id="searchSort" onchange="doSearch()">
        <option value="newest">Eng yangi</option>
        <option value="oldest">Eng eski</option>
        <option value="az">A-Z</option>
        <option value="za">Z-A</option>
        <option value="longest">Eng uzun</option>
      </select>
    </div>
    <div id="searchResults" style="margin-top:10px;max-height:300px;overflow-y:auto;"></div>
  </div>
</div>

<!-- SHORTCUTS MODAL -->
<div class="modal-overlay" id="shortcutsModal">
  <div class="modal">
    <button class="modal-close" onclick="closeModal('shortcutsModal')">✕</button>
    <h2>⌨️ Klaviatura yorliqlari</h2>
    <div class="shortcuts-grid">
      <div class="shortcut-item"><span>Saqlash</span><span class="shortcut-key">Ctrl+S</span></div>
      <div class="shortcut-item"><span>Yangi qayd</span><span class="shortcut-key">Ctrl+N</span></div>
      <div class="shortcut-item"><span>Qidirish</span><span class="shortcut-key">Ctrl+F</span></div>
      <div class="shortcut-item"><span>Bold</span><span class="shortcut-key">Ctrl+B</span></div>
      <div class="shortcut-item"><span>Italic</span><span class="shortcut-key">Ctrl+I</span></div>
      <div class="shortcut-item"><span>Code</span><span class="shortcut-key">Ctrl+`</span></div>
      <div class="shortcut-item"><span>Split view</span><span class="shortcut-key">Ctrl+P</span></div>
      <div class="shortcut-item"><span>Focus rejim</span><span class="shortcut-key">Ctrl+.</span></div>
      <div class="shortcut-item"><span>Tema almashtir</span><span class="shortcut-key">Ctrl+T</span></div>
      <div class="shortcut-item"><span>Export</span><span class="shortcut-key">Ctrl+E</span></div>
      <div class="shortcut-item"><span>Yorliqlar</span><span class="shortcut-key">?</span></div>
      <div class="shortcut-item"><span>Qaydlar ro'yxati</span><span class="shortcut-key">Ctrl+L</span></div>
    </div>
  </div>
</div>

<!-- EXPORT MODAL -->
<div class="modal-overlay" id="exportModal">
  <div class="modal">
    <button class="modal-close" onclick="closeModal('exportModal')">✕</button>
    <h2>📤 Import / Export</h2>
    <p style="font-size:12px;color:var(--text2);margin-bottom:10px;">Barcha qaydlaringizni saqlash yoki import qilish</p>
    <div class="ie-grid">
      <button class="ie-btn" onclick="exportJSON()">📦 JSON Export</button>
      <button class="ie-btn" onclick="exportMarkdown()">📝 Markdown Export</button>
      <button class="ie-btn" onclick="exportTXT()">📄 TXT Export</button>
      <button class="ie-btn" onclick="document.getElementById('importFile').click()">📥 Import JSON</button>
    </div>
    <input type="file" id="importFile" accept=".json" style="display:none" onchange="importJSON(event)">
    <hr style="border-color:var(--border);margin:15px 0;">
    <h3 style="font-size:12px;color:var(--text2);margin-bottom:8px;">Hozirgi qaydni yuklab olish</h3>
    <div class="ie-grid">
      <button class="ie-btn" onclick="downloadCurrentMD()">⬇️ Markdown</button>
      <button class="ie-btn" onclick="downloadCurrentTXT()">⬇️ TXT</button>
    </div>
    <hr style="border-color:var(--border);margin:15px 0;">
    <button class="ie-btn" onclick="clearAllNotes()" style="width:100%;color:var(--red);border-color:rgba(248,81,73,0.3);">🗑️ Barcha qaydlarni o'chirish</button>
  </div>
</div>

<!-- VERSION HISTORY MODAL -->
<div class="modal-overlay" id="versionModal">
  <div class="modal">
    <button class="modal-close" onclick="closeModal('versionModal')">✕</button>
    <h2>⏳ Versiyalar tarixi</h2>
    <p style="font-size:11px;color:var(--text3);margin-bottom:10px;">So'nggi 10 ta saqlangan versiya</p>
    <div id="versionList"></div>
  </div>
</div>

<!-- ENCRYPT MODAL -->
<div class="modal-overlay" id="encryptModal">
  <div class="modal">
    <button class="modal-close" onclick="closeModal('encryptModal')">✕</button>
    <h2>🔒 Qaydni shifrlash</h2>
    <div class="form-group">
      <label class="form-label">Parol</label>
      <input type="password" class="form-input" id="encryptPassword" placeholder="Parol kiriting...">
    </div>
    <div class="form-group">
      <label class="form-label">Tasdiqlash</label>
      <input type="password" class="form-input" id="encryptPassword2" placeholder="Parolni qayta kiriting...">
    </div>
    <button class="save-btn-main" style="width:100%;margin-top:10px" onclick="doEncrypt()">🔒 Shifrlash</button>
  </div>
</div>

<!-- DECRYPT MODAL -->
<div class="modal-overlay" id="decryptModal">
  <div class="modal">
    <button class="modal-close" onclick="closeModal('decryptModal')">✕</button>
    <h2>🔓 Qaydni ochish</h2>
    <div class="form-group">
      <label class="form-label">Parol</label>
      <input type="password" class="form-input" id="decryptPassword" placeholder="Parolni kiriting...">
    </div>
    <button class="save-btn-main" style="width:100%;margin-top:10px" onclick="doDecrypt()">🔓 Ochish</button>
  </div>
</div>

<!-- SIDEBAR OVERLAY -->
<div class="sidebar-overlay" id="sidebarOverlay" onclick="toggleSidebar()"></div>

<!-- TOAST CONTAINER -->
<div class="toast-container" id="toastContainer"></div>

<script>
// ============================================================
// STATE
// ============================================================
let notes = [];
let currentNoteId = null;
let currentFilter = 'all';
let currentTags = [];
let activeTagFilter = null;
let searchQuery = '';
let isDirty = false;
let autoSaveTimer = null;
let currentView = 'editor';
let isSplit = false;
let isFocus = false;
let pendingEncryptId = null;
let pendingDecryptId = null;

// Pomodoro
let pomoTimer = null;
let pomoSeconds = 25 * 60;
let pomoTotal = 25 * 60;
let pomoRunning = false;
let pomoMode = 'work'; // work | short | long
let pomoSessionCount = parseInt(localStorage.getItem('pomoCount_' + today()) || '0');
let pomoCycleCount = 0;

// Version history
let versionHistory = {};

// ============================================================
// INIT
// ============================================================
function init() {
  loadData();
  updateUI();
  updateCurrentDatePill();
  renderTagsCloud();
  updateStats();
  setInterval(autoSave, 30000);
  setInterval(updateCurrentDatePill, 60000);
  setupKeyboardShortcuts();
  newNote();
  showToast('Cyber-Notes Pro yuklandi! 🚀', 'success');
}

function today() {
  return new Date().toISOString().split('T')[0];
}

function loadData() {
  try {
    notes = JSON.parse(localStorage.getItem('cyberNotes_v2') || '[]');
    versionHistory = JSON.parse(localStorage.getItem('cyberNotes_versions') || '{}');
    // Migration from old format
    let oldNotes = JSON.parse(localStorage.getItem('myNotes') || '[]');
    if (oldNotes.length > 0 && notes.length === 0) {
      notes = oldNotes.map(n => ({
        ...n,
        title: n.text.split('\n')[0].slice(0, 60) || 'Qayd',
        tags: [],
        pinned: false,
        encrypted: false,
        wordCount: n.text.split(/\s+/).filter(Boolean).length,
        lastModified: n.id
      }));
      saveData();
      localStorage.removeItem('myNotes');
      showToast('Eski qaydlar ko\'chirildi!', 'info');
    }
  } catch(e) { notes = []; }
}

function saveData() {
  localStorage.setItem('cyberNotes_v2', JSON.stringify(notes));
  localStorage.setItem('cyberNotes_versions', JSON.stringify(versionHistory));
}

function updateCurrentDatePill() {
  const now = new Date();
  document.getElementById('currentDatePill').textContent =
    now.toLocaleDateString('uz-UZ', {day:'2-digit',month:'short',year:'numeric'}) +
    ' ' + now.toLocaleTimeString('uz-UZ', {hour:'2-digit',minute:'2-digit'});
}

// ============================================================
// NOTE CRUD
// ============================================================
function newNote() {
  if (isDirty) {
    autoSave();
  }
  currentNoteId = null;
  currentTags = [];
  document.getElementById('noteTitleInput').value = '';
  document.getElementById('noteInput').value = '';
  document.getElementById('tagDisplay').innerHTML = '';
  document.getElementById('tagInput').value = '';
  document.getElementById('categorySelect').value = 'General';
  document.getElementById('lastSavedPill').textContent = 'Yangi qayd';
  updateCharCounter();
  updatePreview();
  isDirty = false;
  switchView('editor');
  document.getElementById('noteInput').focus();
}

function saveNote() {
  const title = document.getElementById('noteTitleInput').value.trim();
  const text = document.getElementById('noteInput').value;
  const category = document.getElementById('categorySelect').value;

  if (!text && !title) {
    showToast('Qayd bo\'sh bo\'lishi mumkin emas!', 'error');
    return;
  }

  const now = Date.now();
  const wordCount = text.split(/\s+/).filter(Boolean).length;

  if (currentNoteId) {
    // Update existing
    const idx = notes.findIndex(n => n.id === currentNoteId);
    if (idx !== -1) {
      // Save to version history
      saveVersion(currentNoteId, notes[idx].text);
      notes[idx] = {
        ...notes[idx],
        title: title || text.split('\n')[0].slice(0, 60) || 'Qayd',
        text, category,
        tags: [...currentTags],
        wordCount,
        lastModified: now
      };
    }
  } else {
    // Create new
    const note = {
      id: now,
      title: title || text.split('\n')[0].slice(0, 60) || 'Qayd',
      text, category,
      tags: [...currentTags],
      wordCount,
      pinned: false,
      encrypted: false,
      date: new Date().toLocaleDateString('uz-UZ'),
      dateKey: today(),
      created: now,
      lastModified: now
    };
    notes.unshift(note);
    currentNoteId = now;
  }

  saveData();
  updateUI();
  isDirty = false;
  document.getElementById('lastSavedPill').textContent = '✅ Saqlandi';
  updateStreak();
  showToast('Qayd saqlandi! 💾', 'success');
}

function deleteNote(id, e) {
  if (e) e.stopPropagation();
  if (!confirm('Bu qaydni o\'chirishni xohlaysizmi?')) return;
  notes = notes.filter(n => n.id !== id);
  if (currentNoteId === id) newNote();
  saveData();
  updateUI();
  showToast('Qayd o\'chirildi 🗑️', 'warning');
}

function duplicateNote() {
  const text = document.getElementById('noteInput').value;
  if (!text) { showToast('Nusxa ko\'chiriladigan qayd yo\'q!', 'error'); return; }
  saveNote();
  const orig = notes.find(n => n.id === currentNoteId);
  if (!orig) return;
  const copy = {
    ...orig,
    id: Date.now(),
    title: orig.title + ' (nusxa)',
    created: Date.now(),
    lastModified: Date.now(),
    pinned: false
  };
  notes.unshift(copy);
  saveData();
  updateUI();
  openNote(copy.id);
  showToast('Qayd nusxalandi! ⎘', 'info');
}

function openNote(id) {
  const note = notes.find(n => n.id === id);
  if (!note) return;
  if (isDirty) autoSave();

  currentNoteId = id;
  currentTags = [...(note.tags || [])];

  if (note.encrypted) {
    pendingDecryptId = id;
    openModal('decryptModal');
    return;
  }

  document.getElementById('noteTitleInput').value = note.title || '';
  document.getElementById('noteInput').value = note.text;
  document.getElementById('categorySelect').value = note.category || 'General';
  renderTagDisplay();
  updateCharCounter();
  updatePreview();
  document.getElementById('lastSavedPill').textContent = '✅ Saqlangan';
  isDirty = false;
  switchView('editor');
}

function togglePin(id, e) {
  if (e) e.stopPropagation();
  const note = notes.find(n => n.id === id);
  if (!note) return;
  note.pinned = !note.pinned;
  saveData();
  updateUI();
  showToast(note.pinned ? 'Qayd pinlandi 📌' : 'Pin olib tashlandi', 'info');
}

// ============================================================
// VERSION HISTORY
// ============================================================
function saveVersion(id, text) {
  if (!versionHistory[id]) versionHistory[id] = [];
  versionHistory[id].unshift({ text, saved: Date.now() });
  if (versionHistory[id].length > 10) versionHistory[id] = versionHistory[id].slice(0, 10);
}

function openVersionHistory() {
  if (!currentNoteId) { showToast('Avval qayd ochining!', 'error'); return; }
  const versions = versionHistory[currentNoteId] || [];
  const list = document.getElementById('versionList');
  if (versions.length === 0) {
    list.innerHTML = '<p style="font-size:12px;color:var(--text3);text-align:center;padding:20px">Versiyalar tarixi yo\'q</p>';
  } else {
    list.innerHTML = versions.map((v, i) => `
      <div class="version-item" onclick="restoreVersion(${i})">
        <div class="version-date">${new Date(v.saved).toLocaleString('uz-UZ')} — v${versions.length - i}</div>
        <div class="version-preview">${v.text.slice(0, 80)}...</div>
      </div>
    `).join('');
  }
  openModal('versionModal');
}

function restoreVersion(idx) {
  if (!currentNoteId) return;
  const versions = versionHistory[currentNoteId] || [];
  if (!versions[idx]) return;
  if (!confirm('Bu versiyani tiklashni xohlaysizmi?')) return;
  document.getElementById('noteInput').value = versions[idx].text;
  updateCharCounter();
  updatePreview();
  isDirty = true;
  closeModal('versionModal');
  showToast('Versiya tiklandi! ⏳', 'success');
}

// ============================================================
// ENCRYPTION (simple XOR-based)
// ============================================================
function xorEncrypt(text, key) {
  let result = '';
  for (let i = 0; i < text.length; i++) {
    result += String.fromCharCode(text.charCodeAt(i) ^ key.charCodeAt(i % key.length));
  }
  return btoa(unescape(encodeURIComponent(result)));
}

function xorDecrypt(encoded, key) {
  try {
    const text = decodeURIComponent(escape(atob(encoded)));
    let result = '';
    for (let i = 0; i < text.length; i++) {
      result += String.fromCharCode(text.charCodeAt(i) ^ key.charCodeAt(i % key.length));
    }
    return result;
  } catch { return null; }
}

function encryptNote() {
  if (!currentNoteId) { showToast('Avval qaydni saqlang!', 'error'); return; }
  const note = notes.find(n => n.id === currentNoteId);
  if (!note) return;
  if (note.encrypted) { showToast('Qayd allaqachon shifrlangan!', 'warning'); return; }
  openModal('encryptModal');
}

function doEncrypt() {
  const p1 = document.getElementById('encryptPassword').value;
  const p2 = document.getElementById('encryptPassword2').value;
  if (!p1 || p1 !== p2) { showToast('Parollar mos emas!', 'error'); return; }
  const note = notes.find(n => n.id === currentNoteId);
  if (!note) return;
  note.text = xorEncrypt(note.text, p1);
  note.encrypted = true;
  saveData();
  document.getElementById('noteInput').value = '';
  closeModal('encryptModal');
  document.getElementById('encryptPassword').value = '';
  document.getElementById('encryptPassword2').value = '';
  updateUI();
  showToast('Qayd shifrlandi! 🔒', 'success');
  newNote();
}

function doDecrypt() {
  const p = document.getElementById('decryptPassword').value;
  if (!p) return;
  const note = notes.find(n => n.id === pendingDecryptId);
  if (!note) return;
  const decrypted = xorDecrypt(note.text, p);
  if (decrypted === null) { showToast('Noto\'g\'ri parol!', 'error'); return; }
  currentNoteId = note.id;
  currentTags = [...(note.tags || [])];
  document.getElementById('noteTitleInput').value = note.title || '';
  document.getElementById('noteInput').value = decrypted;
  document.getElementById('categorySelect').value = note.category || 'General';
  renderTagDisplay();
  updateCharCounter();
  updatePreview();
  closeModal('decryptModal');
  document.getElementById('decryptPassword').value = '';
  showToast('Qayd ochildi! 🔓', 'success');
  switchView('editor');
}

// ============================================================
// UI UPDATE
// ============================================================
function updateUI() {
  updateCounts();
  renderNotesList();
  renderTagsCloud();
  updateStats();
}

function updateCounts() {
  const cats = {all:0,Cybersecurity:0,English:0,Code:0,Idea:0,Links:0,General:0,pinned:0};
  notes.forEach(n => {
    cats.all++;
    if (cats[n.category] !== undefined) cats[n.category]++;
    if (n.pinned) cats.pinned++;
  });
  document.getElementById('cnt-all').textContent = cats.all;
  document.getElementById('cnt-cyber').textContent = cats.Cybersecurity || 0;
  document.getElementById('cnt-english').textContent = cats.English || 0;
  document.getElementById('cnt-code').textContent = cats.Code || 0;
  document.getElementById('cnt-idea').textContent = cats.Idea || 0;
  document.getElementById('cnt-links').textContent = cats.Links || 0;
  document.getElementById('cnt-general').textContent = cats.General || 0;
  document.getElementById('cnt-pinned').textContent = cats.pinned;
}

function renderNotesList() {
  const list = document.getElementById('notesList');
  let filtered = getFilteredNotes();

  if (filtered.length === 0) {
    list.innerHTML = `
      <div class="empty-state">
        <div class="icon">📭</div>
        <p>Qaydlar topilmadi</p>
        <p style="font-size:11px">Yangi qayd yozing!</p>
      </div>`;
    return;
  }

  // Pinned first
  filtered = [...filtered.filter(n => n.pinned), ...filtered.filter(n => !n.pinned)];

  list.innerHTML = filtered.map(note => {
    const catClass = {
      Cybersecurity:'cat-cyber',English:'cat-english',Code:'cat-code',
      Idea:'cat-idea',Links:'cat-link',General:'cat-general'
    }[note.category] || 'cat-general';

    const preview = note.encrypted ? '[🔒 Shifrlangan]' :
      (note.text || '').replace(/[#*`_>\[\]]/g,'').slice(0,120);

    const tagsHtml = (note.tags||[]).slice(0,3).map(t =>
      `<span class="card-tag">#${t}</span>`).join('');

    return `
      <div class="note-card ${note.pinned?'pinned':''} ${note.encrypted?'encrypted':''} ${currentNoteId===note.id?'selected':''}"
           onclick="openNote(${note.id})">
        <div class="card-top">
          <div class="card-title">${note.pinned?'📌 ':''}${escHtml(note.title||'Sarlavsiz')}</div>
          <div class="card-actions">
            <button class="card-btn pin-btn" onclick="togglePin(${note.id},event)" title="Pin">${note.pinned?'📌':'📍'}</button>
            <button class="card-btn" onclick="duplicateAndOpen(${note.id},event)" title="Nusxa">⎘</button>
            <button class="card-btn del-btn" onclick="deleteNote(${note.id},event)" title="O'chirish">✕</button>
          </div>
        </div>
        <div class="card-preview">${escHtml(preview)}</div>
        <div class="card-footer">
          <span class="card-cat ${catClass}">${note.category}</span>
          <span class="card-date">${note.date}</span>
          ${tagsHtml}
          <span class="card-wordcount">${note.wordCount||0} so'z</span>
        </div>
      </div>`;
  }).join('');
}

function duplicateAndOpen(id, e) {
  if (e) e.stopPropagation();
  const note = notes.find(n => n.id === id);
  if (!note) return;
  const copy = { ...note, id: Date.now(), title: note.title + ' (nusxa)', created: Date.now(), lastModified: Date.now(), pinned: false };
  notes.unshift(copy);
  saveData();
  updateUI();
  openNote(copy.id);
  showToast('Nusxa yaratildi!', 'info');
}

function getFilteredNotes() {
  let filtered = [...notes];
  if (searchQuery) {
    const q = searchQuery.toLowerCase();
    filtered = filtered.filter(n =>
      (n.title||'').toLowerCase().includes(q) ||
      (n.text||'').toLowerCase().includes(q) ||
      (n.tags||[]).some(t => t.toLowerCase().includes(q))
    );
  }
  if (currentFilter !== 'all') {
    if (currentFilter === 'pinned') filtered = filtered.filter(n => n.pinned);
    else filtered = filtered.filter(n => n.category === currentFilter);
  }
  if (activeTagFilter) {
    filtered = filtered.filter(n => (n.tags||[]).includes(activeTagFilter));
  }
  return filtered;
}

function escHtml(s) {
  return (s||'').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}

// ============================================================
// MARKDOWN PREVIEW
// ============================================================
function updatePreview() {
  if (!isSplit) return;
  const text = document.getElementById('noteInput').value;
  document.getElementById('previewPanel').innerHTML = parseMarkdown(text);
}

function parseMarkdown(text) {
  if (!text) return '<span style="color:var(--text3);font-style:italic">Preview bu yerda ko\'rinadi...</span>';
  let html = escHtml(text);
  // Headings
  html = html.replace(/^### (.+)$/gm, '<h3>$1</h3>');
  html = html.replace(/^## (.+)$/gm, '<h2>$1</h2>');
  html = html.replace(/^# (.+)$/gm, '<h1>$1</h1>');
  // Bold, italic
  html = html.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
  html = html.replace(/\*(.+?)\*/g, '<em>$1</em>');
  html = html.replace(/_(.+?)_/g, '<em>$1</em>');
  // Code blocks
  html = html.replace(/```(\w*)\n([\s\S]*?)```/g, '<pre><code>$2</code></pre>');
  html = html.replace(/`(.+?)`/g, '<code>$1</code>');
  // Blockquote
  html = html.replace(/^&gt; (.+)$/gm, '<blockquote>$1</blockquote>');
  // Links
  html = html.replace(/\[(.+?)\]\((.+?)\)/g, '<a href="$2" target="_blank">$1</a>');
  // Images
  html = html.replace(/!\[(.+?)\]\((.+?)\)/g, '<img src="$2" alt="$1" style="max-width:100%;border-radius:6px">');
  // Horizontal rule
  html = html.replace(/^(---|\*\*\*)$/gm, '<hr>');
  // Lists
  html = html.replace(/^\s*[-*+] (.+)$/gm, '<li>$1</li>');
  html = html.replace(/(<li>[\s\S]+?<\/li>)/g, '<ul>$1</ul>');
  html = html.replace(/^\d+\. (.+)$/gm, '<li>$1</li>');
  // Tables
  html = html.replace(/^\|(.+)\|$/gm, (match, content) => {
    const cells = content.split('|').map(c => c.trim());
    if (cells.every(c => /^[-:]+$/.test(c))) return '';
    const tag = 'td';
    return '<tr>' + cells.map(c => `<${tag}>${c}</${tag}>`).join('') + '</tr>';
  });
  html = html.replace(/(<tr>[\s\S]+?<\/tr>)/g, '<table>$1</table>');
  // Paragraphs
  html = html.replace(/\n\n/g, '</p><p>');
  html = '<p>' + html + '</p>';
  html = html.replace(/<p><\/p>/g, '');
  return html;
}

// ============================================================
// EDITOR HELPERS
// ============================================================
function handleInput() {
  isDirty = true;
  updateCharCounter();
  updatePreview();
  clearTimeout(autoSaveTimer);
  autoSaveTimer = setTimeout(() => {
    if (isDirty && currentNoteId) autoSave();
  }, 5000);
}

function autoSave() {
  if (!isDirty) return;
  const text = document.getElementById('noteInput').value;
  if (!text && !document.getElementById('noteTitleInput').value) return;
  if (currentNoteId) {
    saveNote();
    document.getElementById('lastSavedPill').textContent = '🔄 Auto-saqlandi';
  }
}

function updateCharCounter() {
  const text = document.getElementById('noteInput').value;
  const chars = text.length;
  const words = text.trim() ? text.trim().split(/\s+/).length : 0;
  const lines = text.split('\n').length;
  const readTime = Math.max(1, Math.ceil(words / 200));
  document.getElementById('charCounter').textContent = `${chars} harf · ${words} so'z · ${lines} satr`;
  document.getElementById('readTimePill').textContent = `~${readTime} daqiqa`;
}

function handleKeydown(e) {
  if (e.key === 'Tab') {
    e.preventDefault();
    const ta = document.getElementById('noteInput');
    const start = ta.selectionStart;
    const end = ta.selectionEnd;
    ta.value = ta.value.substring(0, start) + '  ' + ta.value.substring(end);
    ta.selectionStart = ta.selectionEnd = start + 2;
  }
}

function wrapText(before, after) {
  const ta = document.getElementById('noteInput');
  const start = ta.selectionStart;
  const end = ta.selectionEnd;
  const sel = ta.value.substring(start, end);
  const replacement = before + (sel || 'matn') + after;
  ta.value = ta.value.substring(0, start) + replacement + ta.value.substring(end);
  ta.selectionStart = start + before.length;
  ta.selectionEnd = start + before.length + (sel || 'matn').length;
  ta.focus();
  handleInput();
}

function insertHeading() {
  const ta = document.getElementById('noteInput');
  const pos = ta.selectionStart;
  const lineStart = ta.value.lastIndexOf('\n', pos - 1) + 1;
  ta.value = ta.value.substring(0, lineStart) + '## ' + ta.value.substring(lineStart);
  ta.focus();
  handleInput();
}

function insertList() {
  const ta = document.getElementById('noteInput');
  const pos = ta.selectionStart;
  ta.value = ta.value.substring(0, pos) + '\n- element 1\n- element 2\n- element 3\n' + ta.value.substring(pos);
  ta.focus();
  handleInput();
}

function insertTable() {
  const ta = document.getElementById('noteInput');
  const pos = ta.selectionStart;
  const table = '\n| Ustun 1 | Ustun 2 | Ustun 3 |\n|---------|---------|----------|\n| Qiymat  | Qiymat  | Qiymat   |\n';
  ta.value = ta.value.substring(0, pos) + table + ta.value.substring(pos);
  ta.focus();
  handleInput();
}

function insertLink() {
  const url = prompt('URL kiriting:','https://');
  if (!url) return;
  const ta = document.getElementById('noteInput');
  const sel = ta.value.substring(ta.selectionStart, ta.selectionEnd) || 'havola matni';
  wrapText(`[${sel}](`, `) `);
}

function insertDivider() {
  const ta = document.getElementById('noteInput');
  const pos = ta.selectionStart;
  ta.value = ta.value.substring(0, pos) + '\n\n---\n\n' + ta.value.substring(pos);
  ta.focus();
  handleInput();
}

// ============================================================
// TAGS
// ============================================================
function handleTagInput(e) {
  if (e.key === 'Enter' || e.key === ',') {
    e.preventDefault();
    const val = document.getElementById('tagInput').value.trim().replace(/,/g,'').replace(/\s/g,'-').toLowerCase();
    if (val && !currentTags.includes(val)) {
      currentTags.push(val);
      renderTagDisplay();
      isDirty = true;
    }
    document.getElementById('tagInput').value = '';
  }
}

function renderTagDisplay() {
  document.getElementById('tagDisplay').innerHTML = currentTags.map(t =>
    `<span class="note-tag" onclick="removeTag('${t}')" title="O'chirish uchun bosing">#${t}</span>`
  ).join('');
}

function removeTag(tag) {
  currentTags = currentTags.filter(t => t !== tag);
  renderTagDisplay();
  isDirty = true;
}

function renderTagsCloud() {
  const allTags = {};
  notes.forEach(n => (n.tags||[]).forEach(t => { allTags[t] = (allTags[t]||0)+1; }));
  const cloud = document.getElementById('tagsCloud');
  const sorted = Object.entries(allTags).sort((a,b) => b[1]-a[1]).slice(0,20);
  if (sorted.length === 0) {
    cloud.innerHTML = '<span style="font-size:11px;color:var(--text3)">Teglar yo\'q</span>';
    return;
  }
  cloud.innerHTML = sorted.map(([tag, count]) =>
    `<span class="tag-chip ${activeTagFilter===tag?'active':''}" onclick="filterByTag('${tag}')">#${tag} <small>${count}</small></span>`
  ).join('');
}

function filterByTag(tag) {
  activeTagFilter = activeTagFilter === tag ? null : tag;
  renderTagsCloud();
  renderNotesList();
}

// ============================================================
// FILTERS & SEARCH
// ============================================================
function setFilter(filter, el) {
  currentFilter = filter;
  activeTagFilter = null;
  document.querySelectorAll('.cat-item').forEach(e => e.classList.remove('active'));
  el.classList.add('active');
  renderNotesList();
  if (window.innerWidth <= 768) toggleSidebar();
}

function filterNotes() {
  searchQuery = document.getElementById('sidebarSearch').value;
  renderNotesList();
}

function doSearch() {
  const q = document.getElementById('searchInput').value.toLowerCase();
  const cat = document.getElementById('searchCat').value;
  const sort = document.getElementById('searchSort').value;

  let results = notes.filter(n => {
    const matchQ = !q || (n.title||'').toLowerCase().includes(q) || (n.text||'').toLowerCase().includes(q) || (n.tags||[]).some(t=>t.includes(q));
    const matchCat = !cat || n.category === cat;
    return matchQ && matchCat;
  });

  results = results.sort((a,b) => {
    if (sort==='newest') return b.lastModified - a.lastModified;
    if (sort==='oldest') return a.lastModified - b.lastModified;
    if (sort==='az') return (a.title||'').localeCompare(b.title||'');
    if (sort==='za') return (b.title||'').localeCompare(a.title||'');
    if (sort==='longest') return (b.wordCount||0) - (a.wordCount||0);
    return 0;
  });

  const container = document.getElementById('searchResults');
  if (results.length === 0) {
    container.innerHTML = '<p style="font-size:12px;color:var(--text3);text-align:center;padding:15px">Hech narsa topilmadi</p>';
    return;
  }
  container.innerHTML = results.map(n => `
    <div style="padding:8px;border-bottom:1px solid var(--border);cursor:pointer;border-radius:6px;margin-bottom:4px;transition:background 0.15s"
         onmouseover="this.style.background='var(--bg3)'" onmouseout="this.style.background=''"
         onclick="openNote(${n.id});closeModal('searchModal')">
      <div style="font-size:12px;font-weight:600;color:var(--text)">${escHtml(n.title||'Sarlavsiz')}</div>
      <div style="font-size:10px;color:var(--text3)">${n.category} · ${n.date} · ${n.wordCount||0} so'z</div>
    </div>
  `).join('');
}

// ============================================================
// VIEW SWITCHING
// ============================================================
function switchView(view) {
  currentView = view;
  const editor = document.getElementById('editorPanel');
  const list = document.getElementById('notesList');
  const edBtn = document.getElementById('editorViewBtn');
  const lstBtn = document.getElementById('listViewBtn');

  if (view === 'editor') {
    editor.style.display = 'flex';
    list.classList.remove('visible');
    edBtn.classList.add('active');
    lstBtn.classList.remove('active');
  } else {
    editor.style.display = 'none';
    list.classList.add('visible');
    edBtn.classList.remove('active');
    lstBtn.classList.add('active');
    renderNotesList();
  }
}

function toggleSplit() {
  isSplit = !isSplit;
  const body = document.getElementById('editorBody');
  body.classList.toggle('split', isSplit);
  document.getElementById('splitBtn').classList.toggle('active', isSplit);
  if (isSplit) updatePreview();
  showToast(isSplit ? 'Split view yoqildi' : 'Split view o\'chirildi', 'info');
}

function toggleFocus() {
  isFocus = !isFocus;
  document.body.classList.toggle('focus-mode', isFocus);
  document.getElementById('focusBtn').classList.toggle('active', isFocus);
  showToast(isFocus ? '🎯 Focus rejim yoqildi' : 'Focus rejim o\'chirildi', 'info');
}

function toggleTheme() {
  document.body.classList.toggle('light');
  document.getElementById('themeBtn').textContent = document.body.classList.contains('light') ? '🌙' : '☀️';
  localStorage.setItem('cyberNotes_theme', document.body.classList.contains('light') ? 'light' : 'dark');
}

function toggleSidebar() {
  const sidebar = document.getElementById('sidebar');
  const overlay = document.getElementById('sidebarOverlay');
  sidebar.classList.toggle('open');
  overlay.classList.toggle('show');
}

// ============================================================
// STATS
// ============================================================
function updateStats() {
  const total = notes.length;
  const words = notes.reduce((s, n) => s + (n.wordCount||0), 0);
  const todayCount = notes.filter(n => n.dateKey === today()).length;
  const streak = calcStreak();

  document.getElementById('statNotes').textContent = total;
  document.getElementById('statWords').textContent = words > 999 ? (words/1000).toFixed(1)+'k' : words;
  document.getElementById('statToday').textContent = todayCount;
  document.getElementById('statStreak').textContent = streak;
}

function calcStreak() {
  const dates = [...new Set(notes.map(n => n.dateKey).filter(Boolean))].sort().reverse();
  if (!dates.length) return 0;
  let streak = 0;
  let d = new Date();
  for (let i = 0; i < 365; i++) {
    const key = d.toISOString().split('T')[0];
    if (dates.includes(key)) { streak++; d.setDate(d.getDate()-1); }
    else if (i > 0) break;
    else d.setDate(d.getDate()-1);
  }
  return streak;
}

function updateStreak() {
  const key = 'cyberNotes_lastActive';
  localStorage.setItem(key, today());
}

// ============================================================
// POMODORO
// ============================================================
const POMO_MODES = {
  work: { label: 'ISHLA', seconds: 25*60, color: 'var(--green)' },
  short: { label: 'QISQA DAM', seconds: 5*60, color: 'var(--blue)' },
  long: { label: 'UZOQ DAM', seconds: 15*60, color: 'var(--purple)' }
};

function pomoAction() {
  if (pomoRunning) {
    clearInterval(pomoTimer);
    pomoRunning = false;
    document.getElementById('pomoBtnStart').textContent = '▶ Start';
    document.getElementById('pomoBtnStart').classList.remove('active-btn');
  } else {
    pomoRunning = true;
    document.getElementById('pomoBtnStart').textContent = '⏸ Pause';
    document.getElementById('pomoBtnStart').classList.add('active-btn');
    pomoTimer = setInterval(pomoTick, 1000);
  }
}

function pomoTick() {
  if (pomoSeconds <= 0) {
    clearInterval(pomoTimer);
    pomoRunning = false;
    document.getElementById('pomoBtnStart').textContent = '▶ Start';
    document.getElementById('pomoBtnStart').classList.remove('active-btn');
    pomoCycleCount++;

    if (pomoMode === 'work') {
      pomoSessionCount++;
      localStorage.setItem('pomoCount_' + today(), pomoSessionCount);
      document.getElementById('pomoCount').textContent = pomoSessionCount;
      if (pomoCycleCount % 4 === 0) { setPomoMode('long'); }
      else { setPomoMode('short'); }
      showToast('🍅 Sessiya tugadi! Dam oling!', 'success');
    } else {
      setPomoMode('work');
      showToast('⏰ Dam olish tugadi! Ishga qaytish!', 'warning');
    }
    try { new Audio('data:audio/wav;base64,UklGRl9vT19XQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YU').play(); } catch(e) {}
    return;
  }
  pomoSeconds--;
  updatePomoDisplay();
}

function setPomoMode(mode) {
  pomoMode = mode;
  const m = POMO_MODES[mode];
  pomoSeconds = m.seconds;
  pomoTotal = m.seconds;
  document.getElementById('pomoLabel').textContent = m.label;
  document.getElementById('pomoBar').style.background = m.color;
  updatePomoDisplay();
  pomoRunning = false;
  document.getElementById('pomoBtnStart').textContent = '▶ Start';
  document.getElementById('pomoBtnStart').classList.remove('active-btn');
  clearInterval(pomoTimer);
}

function pomoReset() {
  clearInterval(pomoTimer);
  pomoRunning = false;
  setPomoMode(pomoMode);
}

function pomoSkip() {
  clearInterval(pomoTimer);
  pomoSeconds = 0;
  pomoTick();
}

function updatePomoDisplay() {
  const m = Math.floor(pomoSeconds / 60).toString().padStart(2,'0');
  const s = (pomoSeconds % 60).toString().padStart(2,'0');
  const pct = (pomoSeconds / pomoTotal) * 100;
  const el = document.getElementById('pomoDisplay');
  el.textContent = `${m}:${s}`;
  el.className = 'pomo-time';
  if (pct < 20) el.classList.add('danger');
  else if (pct < 40) el.classList.add('warning');
  document.getElementById('pomoBar').style.width = pct + '%';
}

// ============================================================
// EXPORT / IMPORT
// ============================================================
function exportJSON() {
  const blob = new Blob([JSON.stringify(notes, null, 2)], {type:'application/json'});
  downloadBlob(blob, `cyber-notes-${today()}.json`);
  showToast('JSON export qilindi!', 'success');
  closeModal('exportModal');
}

function exportMarkdown() {
  let md = `# Cyber-Notes Export\n**Sana:** ${new Date().toLocaleDateString('uz-UZ')}\n**Jami:** ${notes.length} qayd\n\n---\n\n`;
  notes.forEach(n => {
    md += `# ${n.title||'Sarlavsiz'}\n`;
    md += `**Kategoriya:** ${n.category} | **Sana:** ${n.date} | **So'zlar:** ${n.wordCount||0}\n`;
    if (n.tags?.length) md += `**Teglar:** ${n.tags.map(t=>'#'+t).join(' ')}\n`;
    md += `\n${n.encrypted ? '[🔒 Shifrlangan]' : n.text}\n\n---\n\n`;
  });
  downloadBlob(new Blob([md],{type:'text/markdown'}), `cyber-notes-${today()}.md`);
  showToast('Markdown export qilindi!', 'success');
  closeModal('exportModal');
}

function exportTXT() {
  let txt = `CYBER-NOTES EXPORT | ${new Date().toLocaleDateString('uz-UZ')}\n${'='.repeat(50)}\n\n`;
  notes.forEach((n,i) => {
    txt += `[${i+1}] ${n.title||'Sarlavsiz'}\n`;
    txt += `Kategoriya: ${n.category} | Sana: ${n.date}\n`;
    txt += `${'-'.repeat(40)}\n`;
    txt += n.encrypted ? '[SHIFRLANGAN]\n' : n.text + '\n';
    txt += '\n';
  });
  downloadBlob(new Blob([txt],{type:'text/plain'}), `cyber-notes-${today()}.txt`);
  showToast('TXT export qilindi!', 'success');
  closeModal('exportModal');
}

function importJSON(e) {
  const file = e.target.files[0];
  if (!file) return;
  const reader = new FileReader();
  reader.onload = (ev) => {
    try {
      const imported = JSON.parse(ev.target.result);
      if (!Array.isArray(imported)) throw new Error('Format noto\'g\'ri');
      const merged = [...imported, ...notes.filter(n => !imported.find(i => i.id === n.id))];
      notes = merged;
      saveData();
      updateUI();
      closeModal('exportModal');
      showToast(`${imported.length} ta qayd import qilindi!`, 'success');
    } catch(err) {
      showToast('Import xatoligi: ' + err.message, 'error');
    }
  };
  reader.readAsText(file);
}

function downloadCurrentMD() {
  const title = document.getElementById('noteTitleInput').value || 'qayd';
  const text = document.getElementById('noteInput').value;
  downloadBlob(new Blob([text],{type:'text/markdown'}), `${title}.md`);
  closeModal('exportModal');
}

function downloadCurrentTXT() {
  const title = document.getElementById('noteTitleInput').value || 'qayd';
  const text = document.getElementById('noteInput').value;
  downloadBlob(new Blob([text],{type:'text/plain'}), `${title}.txt`);
  closeModal('exportModal');
}

function downloadBlob(blob, filename) {
  const a = document.createElement('a');
  a.href = URL.createObjectURL(blob);
  a.download = filename;
  a.click();
  URL.revokeObjectURL(a.href);
}

function clearAllNotes() {
  if (!confirm(`Barcha ${notes.length} ta qaydni o'chirishni xohlaysizmi? Bu amalni qaytarib bo'lmaydi!`)) return;
  notes = [];
  versionHistory = {};
  saveData();
  updateUI();
  newNote();
  closeModal('exportModal');
  showToast('Barcha qaydlar o\'chirildi!', 'warning');
}

// ============================================================
// MODALS
// ============================================================
function openModal(id) {
  document.getElementById(id).classList.add('show');
  if (id === 'searchModal') setTimeout(() => document.getElementById('searchInput').focus(), 100);
}

function closeModal(id) {
  document.getElementById(id).classList.remove('show');
}

document.querySelectorAll('.modal-overlay').forEach(m => {
  m.addEventListener('click', (e) => { if (e.target === m) m.classList.remove('show'); });
});

// ============================================================
// TOAST
// ============================================================
function showToast(msg, type='info') {
  const icons = {success:'✅',error:'❌',warning:'⚠️',info:'ℹ️'};
  const toast = document.createElement('div');
  toast.className = `toast ${type}`;
  toast.innerHTML = `<span>${icons[type]||'ℹ️'}</span><span>${msg}</span>`;
  document.getElementById('toastContainer').appendChild(toast);
  setTimeout(() => { toast.style.opacity='0'; toast.style.transform='translateX(20px)'; toast.style.transition='all 0.3s'; setTimeout(() => toast.remove(), 300); }, 3000);
}

// ============================================================
// KEYBOARD SHORTCUTS
// ============================================================
function setupKeyboardShortcuts() {
  document.addEventListener('keydown', (e) => {
    if (e.ctrlKey || e.metaKey) {
      switch(e.key.toLowerCase()) {
        case 's': e.preventDefault(); saveNote(); break;
        case 'n': e.preventDefault(); newNote(); break;
        case 'f': e.preventDefault(); openModal('searchModal'); break;
        case 'b': if(document.activeElement===document.getElementById('noteInput')){e.preventDefault();wrapText('**','**');} break;
        case 'i': if(document.activeElement===document.getElementById('noteInput')){e.preventDefault();wrapText('*','*');} break;
        case '`': if(document.activeElement===document.getElementById('noteInput')){e.preventDefault();wrapText('`','`');} break;
        case 'p': e.preventDefault(); toggleSplit(); break;
        case '.': e.preventDefault(); toggleFocus(); break;
        case 't': e.preventDefault(); toggleTheme(); break;
        case 'e': e.preventDefault(); openModal('exportModal'); break;
        case 'l': e.preventDefault(); switchView(currentView==='editor'?'list':'editor'); break;
      }
    }
    if (e.key === '?' && document.activeElement !== document.getElementById('noteInput') && document.activeElement !== document.getElementById('noteTitleInput')) {
      openModal('shortcutsModal');
    }
    if (e.key === 'Escape') {
      document.querySelectorAll('.modal-overlay.show').forEach(m => m.classList.remove('show'));
    }
  });
}

// ============================================================
// THEME RESTORE
// ============================================================
if (localStorage.getItem('cyberNotes_theme') === 'light') {
  document.body.classList.add('light');
  document.getElementById('themeBtn').textContent = '☀️';
}

// ============================================================
// START
// ============================================================
init();
</script>
</body>
</html>
