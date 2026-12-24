param([string]$Project = (Get-Location).Path)
$ErrorActionPreference = 'Stop'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$css = @'
<style id="weconnect-responsive-header">
/* WeConnect header: shared navigation on marketing pages */
#navbar,#navbar.is-scrolled,#navbar.cw-mobile-open{
  background:#172c35!important;color:#fff!important;
  border-bottom:1px solid rgba(255,255,255,.12)!important;
  z-index:10000!important;white-space:normal!important;
}
#navbar .navbar-wrapper{background:transparent!important;box-sizing:border-box;max-width:1600px;margin:0 auto;}
#navbar .w-nav-brand,#navbar .cw-wordmark,#navbar .navbar-list-item-link,
#navbar .navbar-list-item-toggle,#navbar .navbar-dropdown-text,
#navbar .navbar-dropdown-item-link-text,#navbar .navbar-dropdown-group-item-child,
#navbar .navbar-dropdown-group-title-container,#navbar .navbar-dropdown-item-image,
#navbar .navbar-burger-icon,#navbar .link-icon,#navbar .w-locales-item a,
#navbar .button-label,#navbar .secondary-button-label{color:#fff!important}
#navbar .cw-wordmark{font-style:normal!important;letter-spacing:-.05em!important}
#navbar .navbar-list-item-link,#navbar .navbar-list-item-toggle{white-space:nowrap!important;font-size:.9rem}
#navbar .navbar-list-item-link:hover,#navbar .navbar-list-item-toggle:hover,
#navbar .navbar-dropdown-group-item-child:hover{background:#ffffff16!important;color:#fff!important}
#navbar .navbar-menu-open2,#navbar .navbar-menu-open2.w--open,
#navbar .navbar-menu-open2 .navbar-menu-open-column{background:#203942!important;color:#fff!important}
#navbar .w-dropdown.cw-open>.navbar-menu-open2{display:flex!important}
#navbar .navbar-menu-open2 .navbar-dropdown-group-item-child{white-space:normal!important;line-height:1.35}
#navbar .navbar-menu-open2 .navbar-dropdown-item-link-text{color:#fff!important}
#navbar .navbar-menu-open2 .navbar-dropdown-group-title-container .text-accent{color:#a9e3d7!important}
#navbar .navbar-menu-open2 .navbar-dropdown-group-item-child-container{padding:8px!important;border-radius:8px}
#navbar .secondary-button{background:transparent!important;border:1px solid #ffffff80!important;color:#fff!important}
#navbar .button{background:#087d73!important;border-color:#087d73!important;color:#fff!important}
#navbar .button-icon,#navbar .icon.mobile{filter:brightness(0) invert(1)}
#navbar a:focus-visible,#navbar [role="button"]:focus-visible{outline:2px solid #a9e3d7!important;outline-offset:3px}
@media(min-width:1151px){
 #navbar .navbar-wrapper{gap:16px;padding:14px clamp(16px,2.1vw,40px)!important}
 #navbar .navbar-list{gap:4px!important}
 #navbar .navbar-list-item-link,#navbar .navbar-list-item-toggle{padding-left:8px!important;padding-right:8px!important}
 #navbar .navbar-list-item-toggle.w-dropdown-toggle{padding-right:24px!important}
 #navbar .navbar-desktop-buttons{gap:8px!important}
 #navbar .navbar-menu-open2{max-width:min(92vw,820px)}
}
@media(max-width:1150px){
 #navbar{position:fixed!important;top:0!important;left:0!important;right:0!important;width:100%!important}
 #navbar .navbar-wrapper{display:flex!important;align-items:center!important;justify-content:flex-start!important;gap:12px!important;padding:10px 16px!important;min-height:64px!important;height:auto!important;overflow:visible!important}
 #navbar .w-nav-brand{order:0!important;position:relative!important;display:flex!important;align-items:center!important;min-width:0!important;margin:0!important;padding:0!important;flex:1 1 auto!important;color:#fff!important}
 #navbar .cw-wordmark{font-size:1.4rem!important;max-width:100%;white-space:nowrap!important}
 #navbar .navbar-buttons{order:1!important;display:flex!important;flex:0 0 auto!important;margin:0!important;padding:0!important;gap:0!important}
 #navbar .navbar-desktop-buttons{display:none!important}
 #navbar .navbar-buttons>.link-icon{display:grid!important;place-items:center;width:44px!important;height:44px!important;margin:0!important;color:#fff!important}
 #navbar .navbar-burger-icon{order:2!important;display:grid!important;place-items:center!important;position:relative!important;flex:0 0 44px!important;width:44px!important;height:44px!important;margin:0!important;padding:9px!important;border-radius:8px!important;background:#ffffff12!important;cursor:pointer;float:none!important;color:#fff!important}
 #navbar .navbar-burger-icon-open{display:block!important}
 #navbar .navbar-burger-icon-close{display:none!important}
 #navbar.cw-mobile-open .navbar-burger-icon-open{display:none!important}
 #navbar.cw-mobile-open .navbar-burger-icon-close{display:block!important}
 #navbar .w-nav-overlay{display:none!important}
 #navbar .nav-menu.w-nav-menu{display:none!important;visibility:hidden!important;position:fixed!important;inset:var(--wc-header-height,64px) 0 auto 0!important;transform:none!important;transition:none!important;opacity:1!important;width:100%!important;max-width:100%!important;max-height:calc(100vh - var(--wc-header-height,64px))!important;max-height:calc(100dvh - var(--wc-header-height,64px))!important;overflow-x:hidden!important;overflow-y:auto!important;overscroll-behavior:contain;box-sizing:border-box!important;background:#172c35!important;color:#fff!important;padding:10px 16px max(20px,env(safe-area-inset-bottom))!important;margin:0!important;z-index:10001!important;box-shadow:0 14px 24px #06151d33!important}
 #navbar.cw-mobile-open .nav-menu.w-nav-menu{display:flex!important;visibility:visible!important;flex-direction:column!important;align-items:stretch!important;justify-content:flex-start!important;gap:8px!important}
 #navbar .navbar-list{display:flex!important;flex-direction:column!important;align-items:stretch!important;width:100%!important;min-width:0!important;gap:0!important;margin:0!important;padding:0!important}
 #navbar .navbar-list-item{display:block!important;width:100%!important;min-width:0!important;border-bottom:1px solid #ffffff18!important;padding:0!important;margin:0!important}
 #navbar .navbar-list-item>.w-dropdown{display:block!important;width:100%!important;margin:0!important}
 #navbar .navbar-list-item-link,#navbar .navbar-list-item-toggle{display:flex!important;align-items:center!important;justify-content:space-between!important;padding:13px 10px!important;width:100%!important;min-height:48px!important;min-width:0!important;color:#fff!important;font-size:1rem!important;box-sizing:border-box!important;white-space:normal!important;margin:0!important}
 #navbar .navbar-dropdown-text{width:auto!important;flex:1!important}
 #navbar .navbar-list-item-toggle .w-icon-dropdown-toggle{position:relative!important;margin:0 8px!important;inset:auto!important;color:#fff!important;order:1}
 #navbar .navbar-list-item-toggle .icon.mobile{display:none!important}
 #navbar .navbar-list-item-toggle[aria-expanded="true"] .w-icon-dropdown-toggle{transform:rotate(180deg)!important}
 #navbar .navbar-menu-open2,#navbar .navbar-menu-open2.w--open{display:none!important;position:static!important;inset:auto!important;transform:none!important;float:none!important;min-width:0!important;width:100%!important;max-width:100%!important;padding:8px!important;margin:0 0 10px!important;box-sizing:border-box!important;background:#203942!important;box-shadow:none!important;border-radius:8px!important;overflow:visible!important}
 #navbar .w-dropdown.cw-open>.navbar-menu-open2{display:flex!important;flex-direction:column!important;align-items:stretch!important;gap:8px!important}
 #navbar .navbar-menu-open2 .navbar-menu-open-column,#navbar .navbar-menu-open2 .navbar-dropdown-group-items,#navbar .navbar-menu-open2 .slot-2{display:flex!important;flex-direction:column!important;align-items:stretch!important;min-width:0!important;width:100%!important;padding:0!important;gap:4px!important}
 #navbar .navbar-menu-open2 .navbar-dropdown-group-title-container{padding:9px 8px 4px!important;min-width:0!important}
 #navbar .navbar-menu-open2 .navbar-dropdown-group-item-child{display:block!important;width:100%!important;padding:0!important;min-width:0!important}
 #navbar .navbar-menu-open2 .navbar-dropdown-group-item-child-container{display:flex!important;align-items:center!important;min-height:44px!important;gap:8px!important}
 #navbar .navbar-menu-open2 .navbar-dropdown-item-link-text{font-size:.9rem!important;white-space:normal!important;overflow-wrap:anywhere!important}
 #navbar .navbar-menu-open2>a.w-inline-block:has(>img){display:none!important}
 #navbar .navbar-mobile-section{display:flex!important;flex-direction:column!important;gap:12px!important;padding:12px 0 0!important;margin:0!important;width:100%!important}
 #navbar .navbar-mobile-buttons{display:flex!important;flex-direction:column!important;gap:8px!important;width:100%!important}
 #navbar .navbar-mobile-buttons>a{width:100%!important;min-height:46px!important;justify-content:center!important;box-sizing:border-box!important}
 #navbar .navbar-mobile-languages{padding:6px 0!important;color:#fff!important}
 #navbar .navbar-mobile-languages a{color:#fff!important}
}
</style>
'@
$js = @'
<script id="weconnect-responsive-header-js">
(function(){
  function init(){
    const nav=document.getElementById('navbar');
    if(!nav)return;
    const burger=nav.querySelector('.w-nav-button'),panel=nav.querySelector('.nav-menu.w-nav-menu');
    if(!burger||!panel)return;
    const mq=window.matchMedia('(max-width:1150px)');
    panel.id=panel.id||'weconnect-mobile-navigation';
    burger.setAttribute('aria-controls',panel.id);
    const toggles=Array.from(nav.querySelectorAll('.navbar-list-item-toggle.w-dropdown-toggle'));
    function measure(){nav.style.setProperty('--wc-header-height',Math.ceil(nav.getBoundingClientRect().height)+'px')}
    function setDrop(toggle,open){const parent=toggle.closest('.w-dropdown');if(!parent)return;parent.classList.toggle('cw-open',open);toggle.setAttribute('aria-expanded',String(open));}
    function closeDrops(){toggles.forEach(t=>setDrop(t,false))}
    function setOpen(open,focus){nav.classList.toggle('cw-mobile-open',open);burger.setAttribute('aria-expanded',String(open));burger.setAttribute('aria-label',open?'Fermer le menu':'Ouvrir le menu');if(!open){closeDrops();if(focus)burger.focus()}measure();}
    burger.addEventListener('click',function(e){if(!mq.matches)return;e.preventDefault();e.stopImmediatePropagation();setOpen(!nav.classList.contains('cw-mobile-open'));},true);
    burger.addEventListener('keydown',function(e){if(!mq.matches||!(e.key==='Enter'||e.key===' '))return;e.preventDefault();e.stopImmediatePropagation();setOpen(!nav.classList.contains('cw-mobile-open'));},true);
    toggles.forEach(function(t){
      const action=function(e){if(!mq.matches)return;if(e.type==='keydown'&&!(e.key==='Enter'||e.key===' '))return;e.preventDefault();e.stopImmediatePropagation();const d=t.closest('.w-dropdown'),was=d&&d.classList.contains('cw-open');closeDrops();setDrop(t,!was)};
      t.addEventListener('click',action,true);t.addEventListener('keydown',action,true);
    });
    panel.addEventListener('click',function(e){if(mq.matches&&e.target.closest('a[href]'))setOpen(false);});
    document.addEventListener('pointerdown',function(e){if(mq.matches&&nav.classList.contains('cw-mobile-open')&&!nav.contains(e.target))setOpen(false);});
    document.addEventListener('keydown',function(e){if(e.key==='Escape'&&nav.classList.contains('cw-mobile-open'))setOpen(false,true);});
    if(mq.addEventListener)mq.addEventListener('change',()=>setOpen(false));else mq.addListener(()=>setOpen(false));
    window.addEventListener('resize',measure,{passive:true});
    if(window.ResizeObserver)new ResizeObserver(measure).observe(nav);
    setOpen(false);
  }
  if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',init,{once:true});else init();
})();
</script>
'@
$files = @(Get-ChildItem -LiteralPath $Project -Filter '*.html' -File)
if ($files.Count -eq 0) { throw "No HTML pages found in $Project" }
$prepared = @()
foreach ($file in $files) {
  $s = [IO.File]::ReadAllText($file.FullName)
  if ($s -notmatch 'id\s*=\s*["'']navbar["'']' -or $s -notmatch 'navbar-burger-icon') { continue }
  $s = [regex]::Replace($s,'(?is)<style\b[^>]*\bid=["'']weconnect-responsive-header["''][^>]*>.*?</style>','')
  $s = [regex]::Replace($s,'(?is)<script\b[^>]*\bid=["'']weconnect-responsive-header-js["''][^>]*>.*?</script>','')
  $head = $s.LastIndexOf('</head>',[StringComparison]::OrdinalIgnoreCase)
  $body = $s.LastIndexOf('</body>',[StringComparison]::OrdinalIgnoreCase)
  if ($head -lt 0 -or $body -lt 0) { throw "Invalid HTML: $($file.Name)" }
  $s = $s.Insert($body,"`r`n"+$js+"`r`n").Insert($head,"`r`n"+$css+"`r`n")
  $prepared += [PSCustomObject]@{File=$file; Text=$s}
}
if ($prepared.Count -eq 0) { throw 'No matching navigation found. Check your project folder.' }
$backup=Join-Path (Split-Path -Parent $Project) ('WeConnect-header-backup-'+(Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $backup | Out-Null
foreach ($item in $prepared) { Copy-Item -LiteralPath $item.File.FullName -Destination (Join-Path $backup $item.File.Name) }
foreach ($item in $prepared) { [IO.File]::WriteAllText($item.File.FullName,$item.Text,$utf8); Write-Host "Updated: $($item.File.Name)" }
Write-Host "Responsive header applied to $($prepared.Count) pages. Backup: $backup"
Write-Host 'Open index.html and review on mobile. No deployment performed.'
