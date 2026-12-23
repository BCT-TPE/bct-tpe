/* BCT design system — shared behaviour for the case pages.
   Adaptive header: samples the screen under the fixed #bctnav while scrolling.
   The bar is painted with that screen's background colour, and the light or
   .on-dark theme (logo and text) follows the same sample so the header matches
   the section it sits on. The static class in the HTML is just the initial guess. */
(function(){
  var nav=document.getElementById('bctnav');
  if(!nav) return;
  var logo=nav.querySelector('.logo img');

  function parseColor(value){
    var m=value&&value.match(/rgba?\(([\d.]+),\s*([\d.]+),\s*([\d.]+)(?:,\s*([\d.]+))?\)/);
    if(!m) return null;
    if(m[4]!==undefined&&parseFloat(m[4])<=0.4) return null;
    return [Math.round(+m[1]),Math.round(+m[2]),Math.round(+m[3])];
  }
  function paintedColor(el){
    return parseColor(getComputedStyle(el).backgroundColor);
  }
  function screenColor(x,y){
    var stack=document.elementsFromPoint(x,y);
    for(var i=0;i<stack.length;i++){
      var hit=stack[i];
      if(hit===nav||nav.contains(hit)||!document.body.contains(hit)) continue;
      var screen=hit.closest&&hit.closest('section, footer, #bctftr');
      if(!screen&&hit!==document.body) continue;
      var node=hit;
      while(node&&node!==document.body){
        var color=paintedColor(node);
        if(color) return color;
        node=node.parentElement;
      }
      var bodyColor=paintedColor(document.body);
      if(bodyColor) return bodyColor;
    }
    return paintedColor(document.body)||[255,255,255];
  }
  function luminance(rgb){return (0.2126*rgb[0]+0.7152*rgb[1]+0.0722*rgb[2])/255;}
  function cssColor(rgb){return 'rgb('+rgb[0]+', '+rgb[1]+', '+rgb[2]+')';}

  var current=null;
  var currentBg='';
  function apply(dark,rgb){
    var bg=cssColor(rgb);
    if(bg!==currentBg){
      currentBg=bg;
      nav.style.setProperty('background',bg,'important');
    }
    if(dark===current) return;
    current=dark;
    nav.classList.toggle('on-dark',dark);
    if(logo) logo.src=logo.src.replace(/logo_(white|black)\.svg/, dark?'logo_white.svg':'logo_black.svg');
  }
  function update(){
    var y=Math.min(38,innerHeight/2);
    /* sample under the logo, the centre and the menu area; majority wins */
    var xs=[innerWidth*0.12,innerWidth*0.5,innerWidth*0.82],votes=0,colors=[];
    for(var i=0;i<xs.length;i++){
      var rgb=screenColor(xs[i],y);
      colors.push(rgb);
      if(luminance(rgb)<0.55) votes++;
    }
    apply(votes>=2, colors[1]);
  }
  var raf=null;
  function kick(){ if(raf) return; raf=requestAnimationFrame(function(){ raf=null; update(); }); }
  addEventListener('scroll',kick,{passive:true});
  addEventListener('resize',kick);
  addEventListener('load',update);
  update();

  /* Mark the open page in the menu, and underline its parent tab in BCT Blue. */
  var here=location.pathname.replace(/\/index\.html$/,'/');
  nav.querySelectorAll('.dropmenu a, .nm-sub a').forEach(function(a){
    var href=a.getAttribute('href');
    if(!href || /^(https?:|mailto:|tel:)/.test(href)) return;
    var url=new URL(href, location.href);
    if(url.pathname.replace(/\/index\.html$/,'/')!==here || url.hash) return;
    a.classList.add('current');
    a.setAttribute('aria-current','page');
    var drop=a.closest('.navdrop');
    if(drop){ var trig=drop.querySelector('.droptrig'); if(trig) trig.classList.add('active'); }
    var work=a.closest('.nm-work');
    if(work) work.classList.add('open');
  });
})();
