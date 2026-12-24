(()=>{
const canvas=document.querySelector('.wc-approche-canvas'),c=canvas.getContext('2d'),imgs={};
const ready=Promise.all(Object.entries({card:'assets/djilani-carte-demo.png',profile:'assets/djilani-profil-approche.png'}).map(([k,src])=>new Promise((resolve,reject)=>{const i=new Image;i.onload=()=>{imgs[k]=i;resolve()};i.onerror=reject;i.src=src})));
const ease=x=>{x=Math.max(0,Math.min(1,x));return x*x*(3-2*x)};
function box(x,y,w,h,r,fill){c.beginPath();c.roundRect(x,y,w,h,r);c.fillStyle=fill;c.fill()}
function text(s,x,y,n,color='#fff'){c.fillStyle=color;c.font=n+'px Arial';c.fillText(s,x,y)}
function card(t,behind){const near=ease((t-.7)/1.1),away=ease((t-3.3)/1.2),p=near-away;let flip=ease((t-.1)/.7)-ease((t-3.5)/.8);c.save();c.translate(430-55*p,220-22*p);c.rotate(.29-.22*p);c.scale(Math.cos(flip*Math.PI),1);c.shadowColor='#0007';c.shadowBlur=22;c.shadowOffsetY=14;box(-205,-129,410,258,14,'#eee');c.shadowColor='transparent';c.beginPath();c.roundRect(-205,-129,410,258,14);c.clip();const im=imgs.card;const back=flip>.5;c.drawImage(im,3,back?130:3,184,back?119:119,-205,-129,410,258);c.restore()}
function phone(t){c.save();c.translate(280,605);c.transform(1,.04,-.18,.97,0,0);c.rotate(.035);c.shadowColor='#0008';c.shadowBlur=32;c.shadowOffsetY=16;box(-177,-355,354,710,52,'#111519');c.shadowColor='transparent';c.strokeStyle='#62676b';c.lineWidth=3;c.stroke();c.save();c.beginPath();c.roundRect(-164,-342,328,684,41);c.clip();box(-164,-342,328,684,0,'#edf1f4');text('WeConnect',-110,-125,30,'#0b3f58');text('Approchez votre carte NFC',-135,-80,19,'#0b3f58');
const reveal=ease((t-3)/.6);if(reveal){c.save();c.globalAlpha=reveal;const im=imgs.profile;c.fillStyle='white';c.fillRect(-164,-342,328,684);c.drawImage(im,297,0,430,1008,-164,-327,328,769);c.restore()}
if(t>1.7&&t<3.4){box(-153,-295,306,70,17,'#fff');text('Carte NFC détectée',-138,-268,18,'#082b3a');text('Ouvrir le profil de Djilani',-138,-245,15,'#38536a')}
box(-45,-333,90,19,10,'#111519');box(-45,326,90,5,3,'#111519');c.restore();c.restore()}
function draw(t){c.clearRect(0,0,720,1036);if(t>.8&&t<3.8)card(t,true);phone(t);if(t<=.8||t>=3.8)card(t,false);if(t>1.4&&t<2.9){c.save();c.strokeStyle='#58e0d0';c.lineWidth=5;c.globalAlpha=Math.sin((t-1.4)/1.5*Math.PI);c.beginPath();c.arc(350,259,30+(t-1.4)*35,0,Math.PI*2);c.stroke();c.restore()}}

ready.then(()=>{const reduced=matchMedia("(prefers-reduced-motion: reduce)");const start=performance.now();function frame(now){draw(reduced.matches?5:((now-start)/1000%10)*.6);requestAnimationFrame(frame)}requestAnimationFrame(frame)}).catch(console.error);})();