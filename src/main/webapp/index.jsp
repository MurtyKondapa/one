<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#f8f5ef">
<title>NexusShop — Discover your next favourite</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,500;0,600;1,500;1,600&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
<style>
:root{
  --bg:#f8f5ef;
  --surface:#fffdf9;
  --surface-2:#f0ebe1;
  --ink:#231c18;
  --muted:#6d6157;
  --line:#e4dccf;
  --brand:#b65c3a;
  --brand-dark:#97492c;
  --brand-soft:rgba(182,92,58,.10);
  --brand-ring:rgba(182,92,58,.20);
  --brand-glow:rgba(182,92,58,.24);
  --olive:#3d4d3e;
  --gold:#c99658;
  --gold-soft:rgba(201,150,88,.14);
  --header-bg:rgba(248,245,239,.88);
  --marquee-bg:#231c18;
  --max:1280px;
  --ease:cubic-bezier(.22,1,.36,1);
  --shadow-sm:0 4px 16px rgba(35,28,24,.045);
  --shadow-md:0 16px 40px rgba(35,28,24,.08);
  --shadow-lg:0 28px 64px rgba(35,28,24,.13);
  color-scheme:light;
}
html[data-theme="dark"]{
  color-scheme:dark;
  --bg:#14110f;
  --surface:#1c1815;
  --surface-2:#25201c;
  --ink:#f3ede4;
  --muted:#a69889;
  --line:#312a24;
  --brand:#d9845f;
  --brand-dark:#c6724e;
  --brand-soft:rgba(217,132,95,.14);
  --brand-ring:rgba(217,132,95,.24);
  --brand-glow:rgba(217,132,95,.26);
  --olive:#7c917d;
  --gold:#d8ad74;
  --gold-soft:rgba(216,173,116,.15);
  --header-bg:rgba(20,17,15,.88);
  --marquee-bg:#0d0b09;
  --shadow-sm:0 4px 16px rgba(0,0,0,.32);
  --shadow-md:0 16px 40px rgba(0,0,0,.44);
  --shadow-lg:0 28px 64px rgba(0,0,0,.58);
}

*{box-sizing:border-box}
html{scroll-behavior:smooth;scroll-padding-top:96px}
body{
  margin:0;
  background:var(--bg);
  color:var(--ink);
  font-family:"Plus Jakarta Sans",sans-serif;
  line-height:1.58;
  letter-spacing:-0.005em;
  -webkit-font-smoothing:antialiased;
  transition:background .3s var(--ease),color .3s var(--ease);
}
button,input,select{font:inherit;color:inherit}
a{color:inherit;text-decoration:none}
button{cursor:pointer}
img{display:block;max-width:100%}
.container{width:min(var(--max),calc(100% - 48px));margin:auto}

/* Infinite Marquee Announcement Bar */
.marquee{
  background:var(--marquee-bg);
  color:#e8eae9;
  overflow:hidden;
  white-space:nowrap;
  padding:9px 0;
  font-size:10.5px;
  letter-spacing:.14em;
  text-transform:uppercase;
  font-weight:600;
  border-bottom:1px solid rgba(255,255,255,.06);
}
.marquee-track{
  display:inline-flex;
  gap:52px;
  animation:scroll 32s linear infinite;
}
.marquee b{color:var(--gold);font-weight:700}
@keyframes scroll{
  from{transform:translateX(0)}
  to{transform:translateX(-50%)}
}

/* Glassmorphic Sticky Header */
header{
  position:sticky;
  top:0;
  z-index:40;
  background:var(--header-bg);
  backdrop-filter:blur(20px);
  -webkit-backdrop-filter:blur(20px);
  border-bottom:1px solid var(--line);
}
.header{
  height:76px;
  display:flex;
  align-items:center;
  justify-content:space-between;
  gap:20px;
}
.brand{
  display:flex;
  align-items:center;
  gap:11px;
  font-weight:800;
  font-size:20px;
  letter-spacing:-.04em;
  white-space:nowrap;
}
.brand i{
  width:34px;
  height:34px;
  border-radius:10px;
  background:var(--brand);
  color:#f8f7f4;
  display:grid;
  place-items:center;
  font-size:14px;
  box-shadow:0 6px 16px var(--brand-glow);
}
html[data-theme="dark"] .brand i{color:#0e1111}
.brand em{
  font-family:"Playfair Display",serif;
  font-style:italic;
  font-weight:600;
  color:var(--brand);
}
nav{
  display:flex;
  gap:2px;
  align-items:center;
  background:var(--surface);
  border:1px solid var(--line);
  padding:4px;
  border-radius:999px;
  box-shadow:var(--shadow-sm);
}
nav a{
  font-size:12px;
  font-weight:600;
  color:var(--muted);
  padding:7px 16px;
  border-radius:999px;
  transition:.22s var(--ease);
}
nav a:hover{color:var(--ink);background:var(--surface-2)}
.tools{display:flex;align-items:center;gap:8px}
.search{
  height:40px;
  width:210px;
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:999px;
  display:flex;
  align-items:center;
  padding:0 15px;
  gap:9px;
  color:var(--muted);
  transition:.25s var(--ease);
}
.search:focus-within{
  border-color:var(--brand);
  width:250px;
  box-shadow:0 0 0 3px var(--brand-ring);
}
.search input{
  width:100%;
  border:0;
  outline:0;
  background:transparent;
  font-size:12px;
  color:var(--ink);
}
.search input::placeholder{color:var(--muted)}
.icon-btn{
  width:40px;
  height:40px;
  border:1px solid var(--line);
  border-radius:50%;
  background:var(--surface);
  display:grid;
  place-items:center;
  position:relative;
  font-size:14px;
  transition:.22s var(--ease);
}
.icon-btn:hover{
  background:var(--ink);
  color:var(--bg);
  border-color:var(--ink);
  transform:translateY(-1px);
}
.icon-btn.active-wish{
  border-color:var(--brand);
  color:var(--brand);
  background:var(--brand-soft);
}
.count{
  position:absolute;
  right:-3px;
  top:-4px;
  min-width:18px;
  height:18px;
  border-radius:999px;
  background:var(--brand);
  color:#f8f7f4;
  font-size:10px;
  font-weight:800;
  display:grid;
  place-items:center;
  padding:0 5px;
  border:2px solid var(--bg);
}
html[data-theme="dark"] .count{color:#0e1111}
.menu,.mobile-nav{display:none}

/* Full-Bleed Editorial Hero */
.hero{padding:24px 0 18px}
.hero-panel{
  min-height:570px;
  border-radius:28px;
  overflow:hidden;
  position:relative;
  background:#1f1916;
  display:flex;
  align-items:center;
  justify-content:space-between;
  padding:56px 7%;
  gap:40px;
  border:1px solid rgba(255,255,255,.07);
  box-shadow:var(--shadow-lg);
}
.hero-panel::before{
  content:"";
  position:absolute;
  inset:0;
  background:
    linear-gradient(102deg,rgba(24,19,16,.93) 0%,rgba(24,19,16,.68) 46%,rgba(24,19,16,.24) 100%),
    url("https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1800&q=90") center/cover;
  transform:scale(1.015);
}
.hero-copy{position:relative;z-index:2;color:#f7f2ea;max-width:590px}
.eyebrow{
  display:inline-flex;
  align-items:center;
  gap:8px;
  font-size:10px;
  font-weight:700;
  letter-spacing:.18em;
  text-transform:uppercase;
  color:#e2be8f;
  background:rgba(255,255,255,.07);
  border:1px solid rgba(226,190,143,.30);
  padding:7px 15px;
  border-radius:999px;
  backdrop-filter:blur(10px);
}
.hero h1{
  font-size:clamp(44px,5.8vw,74px);
  font-weight:800;
  line-height:1.02;
  letter-spacing:-0.04em;
  margin:22px 0 18px;
}
.hero h1 span{
  font-family:"Playfair Display",serif;
  font-style:italic;
  font-weight:500;
  color:#e2be8f;
  letter-spacing:-0.01em;
}
.hero p{
  max-width:430px;
  color:rgba(247,242,234,.82);
  font-size:14.5px;
  line-height:1.75;
  margin:0 0 30px;
}
.hero-actions{display:flex;align-items:center;gap:12px;flex-wrap:wrap}
.btn{
  display:inline-flex;
  align-items:center;
  justify-content:center;
  gap:9px;
  border:0;
  border-radius:999px;
  padding:13px 26px;
  font-size:12px;
  font-weight:700;
  letter-spacing:.01em;
  transition:.24s var(--ease);
}
.btn:hover{transform:translateY(-2px)}
.primary{
  background:var(--brand);
  color:#f8f7f4;
  box-shadow:0 12px 26px var(--brand-glow);
}
html[data-theme="dark"] .primary{color:#0e1111}
.primary:hover{background:var(--brand-dark)}
.ghost{
  background:rgba(255,255,255,.1);
  color:#f5f4f0;
  border:1px solid rgba(255,255,255,.24);
  backdrop-filter:blur(10px);
}
.ghost:hover{background:rgba(255,255,255,.18)}
.hero-stats{
  display:flex;
  gap:34px;
  margin-top:42px;
  padding-top:22px;
  border-top:1px solid rgba(255,255,255,.14);
}
.hero-stats b{display:block;font-size:21px;font-weight:800;letter-spacing:-.02em}
.hero-stats small{font-size:11px;color:rgba(245,244,240,.68)}

/* Floating Animated Hero Spotlight Card */
.hero-card{
  position:relative;
  z-index:2;
  width:268px;
  flex-shrink:0;
  background:rgba(255,253,249,.95);
  color:#231c18;
  border:1px solid rgba(228,220,207,.8);
  border-radius:22px;
  padding:11px;
  backdrop-filter:blur(18px);
  box-shadow:0 24px 54px rgba(15,12,10,.34);
  animation:float 6s ease-in-out infinite;
}
html[data-theme="dark"] .hero-card{
  background:rgba(28,24,21,.93);
  color:#f3ede4;
  border-color:rgba(216,173,116,.18);
}
@keyframes float{
  0%,100%{transform:translateY(0)}
  50%{transform:translateY(-8px)}
}
.hero-card img{
  width:100%;
  aspect-ratio:4/4.2;
  object-fit:cover;
  border-radius:14px;
}
.hero-card-meta{
  padding:12px 6px 4px;
  display:flex;
  justify-content:space-between;
  align-items:center;
}
.hero-card-meta small{
  display:block;
  font-size:9px;
  letter-spacing:.14em;
  text-transform:uppercase;
  color:var(--muted);
  font-weight:700;
}
.hero-card-meta b{font-size:13px;font-weight:700}
.hero-card-btn{
  width:34px;
  height:34px;
  border-radius:50%;
  border:0;
  background:var(--brand);
  color:#f8f7f4;
  display:grid;
  place-items:center;
  font-size:12px;
  transition:.22s var(--ease);
}
html[data-theme="dark"] .hero-card-btn{color:#0e1111}
.hero-card-btn:hover{background:var(--brand-dark);transform:scale(1.06)}

/* Benefits Strip */
.benefits{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;padding:16px 0 8px}
.benefit{
  display:flex;
  align-items:center;
  gap:14px;
  padding:18px 20px;
  border-radius:18px;
  background:var(--surface);
  border:1px solid var(--line);
  box-shadow:var(--shadow-sm);
}
.benefit i{
  width:42px;
  height:42px;
  flex-shrink:0;
  display:grid;
  place-items:center;
  border-radius:12px;
  background:var(--brand-soft);
  color:var(--brand);
  font-size:15px;
}
.benefit strong{font-size:12.5px;font-weight:700;display:block}
.benefit small{font-size:11px;color:var(--muted)}

/* Sections */
.section{padding:54px 0}
.section-head{
  display:flex;
  align-items:end;
  justify-content:space-between;
  gap:18px;
  margin-bottom:26px;
}
.kicker{
  font-size:10px;
  text-transform:uppercase;
  letter-spacing:.18em;
  color:var(--brand);
  font-weight:800;
  display:block;
}
.section h2{
  font-size:clamp(27px,3.2vw,38px);
  font-weight:800;
  line-height:1.12;
  letter-spacing:-0.032em;
  margin:7px 0 0;
}
.sub{font-size:13px;color:var(--muted);margin:6px 0 0}
.link{
  font-size:12px;
  font-weight:700;
  border-bottom:1.5px solid var(--brand);
  padding-bottom:3px;
  white-space:nowrap;
  transition:.2s;
}
.link:hover{color:var(--brand)}

/* Categories */
.categories{display:grid;grid-template-columns:repeat(6,1fr);gap:14px}
.category{
  border:1px solid var(--line);
  background:var(--surface);
  border-radius:20px;
  padding:24px 12px;
  text-align:center;
  transition:.28s var(--ease);
}
.category:hover,.category.active{
  transform:translateY(-4px);
  border-color:var(--brand);
  box-shadow:var(--shadow-md);
}
.category i{
  width:54px;
  height:54px;
  margin:0 auto 13px;
  border-radius:16px;
  background:var(--surface-2);
  color:var(--brand);
  display:grid;
  place-items:center;
  font-size:19px;
  transition:.28s var(--ease);
}
.category:hover i,.category.active i{
  background:var(--brand);
  color:#f8f7f4;
  transform:scale(1.04);
}
html[data-theme="dark"] .category:hover i,
html[data-theme="dark"] .category.active i{color:#0e1111}
.category strong{font-size:13px;font-weight:700;display:block}
.category small{font-size:10.5px;color:var(--muted);display:block;margin-top:3px}

/* Toolbar & Product Catalog */
.toolbar{
  display:flex;
  justify-content:space-between;
  align-items:center;
  gap:14px;
  margin-bottom:24px;
  flex-wrap:wrap;
}
.filters{display:flex;gap:8px;flex-wrap:wrap}
.filter{
  border:1px solid var(--line);
  background:var(--surface);
  border-radius:999px;
  padding:8px 18px;
  font-size:11.5px;
  font-weight:600;
  color:var(--muted);
  transition:.2s var(--ease);
}
.filter.active,.filter:hover{
  background:var(--olive);
  border-color:var(--olive);
  color:#f8f5ef;
}
html[data-theme="dark"] .filter.active,
html[data-theme="dark"] .filter:hover{
  background:var(--brand);
  border-color:var(--brand);
  color:#14110f;
}
.sort{
  border:1px solid var(--line);
  border-radius:999px;
  background:var(--surface);
  padding:8px 17px;
  font-size:11.5px;
  font-weight:600;
  outline:0;
  cursor:pointer;
}
.sort:focus{border-color:var(--brand)}
.products{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.product{
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:20px;
  overflow:hidden;
  display:flex;
  flex-direction:column;
  transition:.3s var(--ease);
  min-width:0;
}
.product:hover{
  transform:translateY(-4px);
  box-shadow:var(--shadow-md);
  border-color:color-mix(in srgb,var(--brand) 30%,var(--line));
}
.photo{
  aspect-ratio:4/4.5;
  position:relative;
  overflow:hidden;
  background:var(--surface-2);
}
.photo img{
  width:100%;
  height:100%;
  object-fit:cover;
  transition:transform .65s var(--ease);
}
.product:hover .photo img{transform:scale(1.05)}
.badges{
  position:absolute;
  top:12px;
  left:12px;
  display:flex;
  gap:6px;
  flex-wrap:wrap;
  z-index:2;
}
.tag{
  background:rgba(255,255,255,.92);
  color:#1a1d20;
  border:1px solid rgba(26,29,32,.06);
  border-radius:999px;
  padding:4px 10px;
  font-size:9px;
  font-weight:700;
  letter-spacing:.08em;
  backdrop-filter:blur(8px);
}
.tag.sale{background:var(--brand);color:#f8f7f4;border-color:transparent}
html[data-theme="dark"] .tag.sale{color:#0e1111}
.wish{
  position:absolute;
  right:12px;
  top:12px;
  width:34px;
  height:34px;
  border:1px solid rgba(26,29,32,.08);
  border-radius:50%;
  background:rgba(255,255,255,.92);
  color:#3c424a;
  display:grid;
  place-items:center;
  backdrop-filter:blur(8px);
  box-shadow:0 4px 12px rgba(0,0,0,.06);
  transition:.2s var(--ease);
  z-index:2;
}
.wish:hover{transform:scale(1.07)}
.wish.on{color:var(--brand);border-color:var(--brand)}
.quick-add{
  position:absolute;
  left:12px;
  right:12px;
  bottom:12px;
  z-index:2;
  border:0;
  border-radius:12px;
  background:rgba(22,26,29,.88);
  color:#f5f4f0;
  padding:11px;
  font-size:11.5px;
  font-weight:700;
  backdrop-filter:blur(10px);
  display:flex;
  align-items:center;
  justify-content:center;
  gap:8px;
  opacity:0;
  transform:translateY(8px);
  transition:.26s var(--ease);
}
.product:hover .quick-add{opacity:1;transform:translateY(0)}
.quick-add:hover{background:var(--brand);color:#f8f7f4}
html[data-theme="dark"] .quick-add:hover{color:#0e1111}
.info{padding:16px 18px 18px;display:flex;flex-direction:column;flex:1}
.cat{
  font-size:9.5px;
  color:var(--muted);
  text-transform:uppercase;
  letter-spacing:.14em;
  font-weight:700;
}
.name{font-size:14px;font-weight:700;margin:5px 0 6px;line-height:1.35}
.rating{font-size:10.5px;color:var(--gold);display:flex;align-items:center;gap:5px}
.rating span{color:var(--muted);font-weight:500}
.price-row{display:flex;align-items:baseline;gap:8px;margin-top:auto;padding-top:10px}
.price{font-size:17px;font-weight:800;letter-spacing:-.02em}
.old{font-size:12px;color:var(--muted);text-decoration:line-through}
.empty{
  grid-column:1/-1;
  text-align:center;
  padding:60px 24px;
  background:var(--surface);
  border:1px dashed var(--line);
  border-radius:20px;
  color:var(--muted);
}
.empty i{
  width:52px;
  height:52px;
  margin:0 auto 14px;
  border-radius:50%;
  background:var(--brand-soft);
  color:var(--brand);
  display:grid;
  place-items:center;
  font-size:19px;
}
.empty h3{margin:0 0 6px;color:var(--ink);font-size:16px;font-weight:700}
.empty p{margin:0 0 18px;font-size:13px}

/* Editorial Split Grid */
.editorial{display:grid;grid-template-columns:1.2fr 1fr;gap:20px}
.editorial-card{
  height:360px;
  position:relative;
  overflow:hidden;
  border-radius:24px;
  background:#1c2120;
  border:1px solid var(--line);
  box-shadow:var(--shadow-sm);
}
.editorial-card img{
  width:100%;
  height:100%;
  object-fit:cover;
  transition:transform .8s var(--ease);
}
.editorial-card:hover img{transform:scale(1.045)}
.editorial-card::after{
  content:"";
  position:absolute;
  inset:0;
  background:linear-gradient(0deg,rgba(14,19,17,.84) 0%,rgba(14,19,17,.18) 55%,transparent 100%);
}
.editorial-copy{position:absolute;z-index:1;bottom:30px;left:32px;color:#f5f4f0}
.editorial-copy small{
  font-size:10px;
  text-transform:uppercase;
  letter-spacing:.18em;
  color:#d9c7ad;
  font-weight:700;
}
.editorial-copy h3{
  font-size:30px;
  font-weight:800;
  letter-spacing:-.025em;
  margin:7px 0;
}
.editorial-copy span{
  font-size:12px;
  font-weight:600;
  border-bottom:1px solid rgba(245,244,240,.55);
  padding-bottom:3px;
}

/* Weekly Deal Section */
.deal{
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:28px;
  display:grid;
  grid-template-columns:1.05fr 1fr;
  overflow:hidden;
  min-height:410px;
  box-shadow:var(--shadow-md);
}
.deal-copy{
  padding:48px 8%;
  display:flex;
  flex-direction:column;
  align-items:flex-start;
  justify-content:center;
}
.deal-copy h2{
  font-size:clamp(30px,3.8vw,46px);
  font-weight:800;
  line-height:1.07;
  letter-spacing:-0.032em;
  margin:10px 0;
}
.deal-copy h2 em{
  font-family:"Playfair Display",serif;
  font-style:italic;
  font-weight:600;
  color:var(--brand);
}
.deal-copy p{font-size:13px;color:var(--muted);max-width:400px;margin:0 0 18px}
.deal-price{font-size:28px;font-weight:800;letter-spacing:-.03em;margin-bottom:18px}
.deal-price del{font-size:15px;font-weight:500;color:var(--muted);margin-left:8px}
.timer{display:flex;gap:10px;margin-bottom:24px}
.time{
  background:var(--surface-2);
  border:1px solid var(--line);
  border-radius:14px;
  min-width:66px;
  padding:11px 8px;
  text-align:center;
}
.time b{font-size:21px;font-weight:800;display:block;line-height:1.1}
.time small{font-size:9px;color:var(--muted);text-transform:uppercase;letter-spacing:.1em}
.deal-photo img{width:100%;height:100%;object-fit:cover}

/* Reviews Section */
.reviews{display:grid;grid-template-columns:repeat(3,1fr);gap:20px}
.review{
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:20px;
  padding:28px;
  box-shadow:var(--shadow-sm);
  transition:.25s var(--ease);
}
.review:hover{transform:translateY(-3px);box-shadow:var(--shadow-md)}
.stars{color:var(--gold);font-size:12px;letter-spacing:3px}
.review blockquote{font-size:13px;line-height:1.8;opacity:.92;margin:14px 0 20px}
.person{display:flex;align-items:center;gap:12px}
.avatar{
  width:38px;
  height:38px;
  border-radius:50%;
  background:var(--brand-soft);
  color:var(--brand);
  font-size:11.5px;
  font-weight:800;
  display:grid;
  place-items:center;
}
.person b{font-size:12.5px;display:block}
.person small{font-size:10.5px;color:var(--muted)}

/* Newsletter Section */
.newsletter{
  background:linear-gradient(135deg,#2a231e 0%,#181412 100%);
  color:#f3ede4;
  border:1px solid rgba(216,173,116,.20);
  border-radius:28px;
  padding:52px 6%;
  display:flex;
  align-items:center;
  justify-content:space-between;
  gap:30px;
  box-shadow:var(--shadow-lg);
}
.newsletter .kicker{color:#e2be8f}
.newsletter h2{font-size:32px;font-weight:800;letter-spacing:-.025em;margin:7px 0}
.newsletter p{font-size:13px;color:rgba(243,237,228,.76);margin:0}
.newsletter form{display:flex;gap:10px;width:min(450px,100%)}
.newsletter input{
  min-width:0;
  flex:1;
  border:1px solid rgba(243,237,228,.20);
  border-radius:999px;
  background:rgba(255,255,255,.06);
  padding:13px 20px;
  color:#fff;
  font-size:12px;
  outline:0;
  transition:.2s;
}
.newsletter input::placeholder{color:rgba(243,237,228,.54)}
.newsletter input:focus{border-color:#e2be8f;background:rgba(255,255,255,.1)}
.newsletter .btn.primary{background:#d9845f;color:#14110f;box-shadow:0 12px 26px rgba(217,132,95,.26)}
.newsletter .btn.primary:hover{background:#e2be8f}
.message{font-size:11.5px;color:#e2be8f;margin-top:9px;min-height:16px}
footer{padding:46px 0 30px}
.footer-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:34px;padding-bottom:34px}
.footer-about p{font-size:12px;color:var(--muted);max-width:290px;line-height:1.75;margin-top:14px}
.footer-col b{font-size:12px;font-weight:800;display:block;margin-bottom:14px}
.footer-col a{display:block;font-size:12px;color:var(--muted);margin:10px 0;transition:.2s}
.footer-col a:hover{color:var(--brand)}
.footer-bottom{
  border-top:1px solid var(--line);
  padding-top:20px;
  display:flex;
  justify-content:space-between;
  color:var(--muted);
  font-size:11px;
}

/* Slide-Out Shopping Bag Drawer */
.drawer-backdrop{
  position:fixed;
  inset:0;
  background:rgba(14,17,17,.45);
  backdrop-filter:blur(4px);
  z-index:50;
  opacity:0;
  pointer-events:none;
  transition:.25s;
}
.drawer-backdrop.open{opacity:1;pointer-events:auto}
.drawer{
  position:fixed;
  top:0;
  right:0;
  bottom:0;
  width:min(410px,94vw);
  background:var(--surface);
  border-left:1px solid var(--line);
  z-index:51;
  display:flex;
  flex-direction:column;
  transform:translateX(100%);
  transition:transform .34s var(--ease);
  box-shadow:var(--shadow-lg);
}
.drawer.open{transform:translateX(0)}
.drawer-head{
  padding:20px 22px;
  border-bottom:1px solid var(--line);
  display:flex;
  align-items:center;
  justify-content:space-between;
}
.drawer-head h3{margin:0;font-size:15.5px;font-weight:800}
.ship-bar{padding:12px 22px;background:var(--surface-2);font-size:11px;color:var(--muted);border-bottom:1px solid var(--line)}
.ship-track{height:5px;background:var(--line);border-radius:999px;overflow:hidden;margin-top:7px}
.ship-fill{height:100%;background:var(--brand);width:0%;transition:width .35s var(--ease)}
.drawer-body{flex:1;overflow:auto;padding:18px 22px;display:flex;flex-direction:column;gap:12px}
.cart-item{display:flex;gap:12px;align-items:center;padding:10px;border-radius:14px;background:var(--surface-2);border:1px solid var(--line)}
.cart-item img{width:62px;height:62px;border-radius:10px;object-fit:cover}
.cart-item-info{flex:1;min-width:0}
.cart-item-info b{
  font-size:12px;
  display:block;
  white-space:nowrap;
  overflow:hidden;
  text-overflow:ellipsis;
}
.cart-item-info small{font-size:11px;color:var(--muted)}
.qty-ctrl{display:flex;align-items:center;gap:6px;margin-top:6px}
.qty-ctrl button{
  width:24px;
  height:24px;
  border-radius:7px;
  border:1px solid var(--line);
  background:var(--surface);
  font-size:11px;
  font-weight:800;
  display:grid;
  place-items:center;
}
.cart-remove{border:0;background:transparent;color:var(--muted);padding:6px;font-size:12px}
.cart-remove:hover{color:var(--brand)}
.drawer-foot{padding:20px 22px;border-top:1px solid var(--line);background:var(--surface)}
.subtotal-row{display:flex;justify-content:space-between;font-weight:800;font-size:15.5px;margin-bottom:14px}

/* Toast Notification */
.toast{
  position:fixed;
  right:22px;
  bottom:22px;
  z-index:60;
  background:var(--ink);
  color:var(--bg);
  border-radius:12px;
  padding:12px 18px;
  font-size:12px;
  font-weight:600;
  box-shadow:var(--shadow-lg);
  opacity:0;
  transform:translateY(12px);
  pointer-events:none;
  transition:.24s var(--ease);
}
.toast.show{opacity:1;transform:none}

/* Responsive Breakpoints */
@media(max-width:1060px){
  .products{grid-template-columns:repeat(3,1fr)}
  .categories{grid-template-columns:repeat(3,1fr)}
  .benefits{grid-template-columns:repeat(2,1fr)}
  .hero-card{display:none}
}
@media(max-width:780px){
  .container{width:calc(100% - 32px)}
  .header{height:66px}
  .header nav{display:none}
  .menu{display:grid}
  .search{width:40px;height:40px;padding:0;justify-content:center}
  .search input{display:none}
  .search:focus-within{width:40px}
  .hero-panel{min-height:460px;padding:40px 24px;border-radius:22px}
  .quick-add{opacity:1;transform:none}
  .products{grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
  .editorial,.deal,.reviews{grid-template-columns:1fr}
  .deal-photo{height:240px;order:-1}
  .deal-copy{padding:30px 24px}
  .newsletter{flex-direction:column;align-items:flex-start;padding:34px 24px}
  .footer-grid{grid-template-columns:1fr 1fr;gap:24px}
  .footer-about{grid-column:1/-1}
  .footer-bottom{flex-direction:column;gap:6px}
  .mobile-nav{
    position:absolute;
    top:66px;
    left:0;
    right:0;
    background:var(--surface);
    border-bottom:1px solid var(--line);
    padding:12px 20px;
    box-shadow:var(--shadow-md);
  }
  .mobile-nav.open{display:grid;gap:4px}
  .mobile-nav a{padding:11px;font-size:13px;font-weight:700;border-radius:10px}
  .mobile-nav a:hover{background:var(--surface-2)}
}
@media(max-width:440px){
  .categories{grid-template-columns:repeat(2,1fr)}
  .benefits{grid-template-columns:1fr}
  .newsletter form{flex-direction:column}
  .newsletter form button{width:100%}
}
</style>
</head>
<body>

<!-- Infinite Scrolling Top Marquee -->
<div class="marquee" aria-label="Announcements">
  <div class="marquee-track">
    <span>✦ Free express shipping on orders over <b>$50</b></span>
    <span>✦ New season drop: <b>The Good Things Edit 2026</b></span>
    <span>✦ 30-day effortless returns on every piece</span>
    <span>✦ Free express shipping on orders over <b>$50</b></span>
    <span>✦ New season drop: <b>The Good Things Edit 2026</b></span>
    <span>✦ 30-day effortless returns on every piece</span>
  </div>
</div>

<!-- Glassmorphic Sticky Header -->
<header>
  <div class="container header">
    <button class="icon-btn menu" id="menuToggle" aria-label="Toggle navigation"><i class="fa-solid fa-bars"></i></button>
    <a class="brand" href="#top"><i class="fa-solid fa-n"></i><span>Nexus<em>Shop.</em></span></a>
    <nav aria-label="Main navigation">
      <a href="#top">Home</a>
      <a href="#categories">Categories</a>
      <a href="#products">Shop</a>
      <a href="#story">Our Edit</a>
      <a href="#reviews">Reviews</a>
    </nav>
    <div class="tools">
      <label class="search" aria-label="Search products">
        <i class="fa-solid fa-magnifying-glass"></i>
        <input id="searchInput" type="search" placeholder="Search pieces...">
      </label>
      <button class="icon-btn" id="themeToggle" aria-label="Switch theme"><i class="fa-solid fa-moon"></i></button>
      <button class="icon-btn" id="wishlistTop" aria-label="Wishlist"><i class="fa-regular fa-heart"></i></button>
      <button class="icon-btn" id="cartButton" aria-label="Shopping bag">
        <i class="fa-solid fa-bag-shopping"></i>
        <span class="count" id="cartCount">0</span>
      </button>
    </div>
  </div>
  <nav class="mobile-nav" id="mobileNav" aria-label="Mobile navigation">
    <a href="#top">Home</a>
    <a href="#categories">Categories</a>
    <a href="#products">Shop</a>
    <a href="#story">Our Edit</a>
    <a href="#reviews">Reviews</a>
  </nav>
</header>

<main id="top">
  <!-- 1. Editorial Hero -->
  <section class="hero">
    <div class="container">
      <div class="hero-panel">
        <div class="hero-copy">
          <span class="eyebrow"><i class="fa-solid fa-sparkles"></i> The Good Things Edit · 2026</span>
          <h1>Find your<br>next <span>favourite.</span></h1>
          <p>Thoughtful finds, everyday icons, and little luxuries. Explore a curated collection designed to bring quiet elegance to the everyday.</p>
          <div class="hero-actions">
            <a class="btn primary" href="#products">Explore collection <i class="fa-solid fa-arrow-right"></i></a>
            <a class="btn ghost" href="#deals">Weekly deal</a>
          </div>
          <div class="hero-stats">
            <div><b>12k+</b><small>Happy shoppers</small></div>
            <div><b>4.9/5</b><small>Average rating</small></div>
            <div><b>30 Days</b><small>Easy returns</small></div>
          </div>
        </div>
        <!-- Floating Spotlight Card -->
        <div class="hero-card">
          <img src="https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=700&q=85" alt="Featured Leather Tote">
          <div class="hero-card-meta">
            <div><small>Bestseller</small><b>Leather Tote · $89</b></div>
            <button class="hero-card-btn" id="heroQuickAdd" aria-label="Quick add Leather Tote"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- 2. Benefits Strip -->
  <div class="container benefits">
    <div class="benefit"><i class="fa-solid fa-truck-fast"></i><div><strong>Free delivery</strong><small>On orders over $50</small></div></div>
    <div class="benefit"><i class="fa-solid fa-arrow-rotate-left"></i><div><strong>Easy returns</strong><small>30-day return window</small></div></div>
    <div class="benefit"><i class="fa-solid fa-shield-heart"></i><div><strong>Secure checkout</strong><small>Encrypted &amp; protected</small></div></div>
    <div class="benefit"><i class="fa-solid fa-headset"></i><div><strong>Here to help</strong><small>Friendly customer care</small></div></div>
  </div>

  <!-- 3. Shop by Category -->
  <section class="section" id="categories">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">A world of good finds</span>
          <h2>Shop by category</h2>
          <p class="sub">Curated inspiration for whatever you're into.</p>
        </div>
        <a class="link" href="#products">Explore all →</a>
      </div>
      <div class="categories" id="categoryGrid"></div>
    </div>
  </section>

  <!-- 4. Product Catalog -->
  <section class="section" id="products">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">Picked for you</span>
          <h2>The latest &amp; greatest</h2>
          <p class="sub">Good design, lasting quality, and pieces you'll reach for daily.</p>
        </div>
        <a class="link" href="#products" id="clearFilters">View everything →</a>
      </div>
      <div class="toolbar">
        <div class="filters" id="filters">
          <button class="filter active" data-filter="All">All finds</button>
          <button class="filter" data-filter="Fashion">Fashion</button>
          <button class="filter" data-filter="Tech">Tech</button>
          <button class="filter" data-filter="Accessories">Accessories</button>
          <button class="filter" data-filter="Home">Home</button>
        </div>
        <select class="sort" id="sortSelect" aria-label="Sort products">
          <option value="featured">Sort: Featured</option>
          <option value="low">Price: Low to high</option>
          <option value="high">Price: High to low</option>
        </select>
      </div>
      <div class="products" id="productGrid" aria-live="polite"></div>
    </div>
  </section>

  <!-- 5. Editorial Split Grid -->
  <section class="section" id="story">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">A little inspiration</span>
          <h2>Make room for good things.</h2>
          <p class="sub">Considered collections for every corner of your life.</p>
        </div>
      </div>
      <div class="editorial">
        <a class="editorial-card" href="#products">
          <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1000&q=85" alt="Curated fashion collection" loading="lazy">
          <div class="editorial-copy"><small>Wear it well</small><h3>Everyday, elevated.</h3><span>Discover the edit →</span></div>
        </a>
        <a class="editorial-card" href="#products">
          <img src="https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=1000&q=85" alt="Beautiful home details" loading="lazy">
          <div class="editorial-copy"><small>Live beautifully</small><h3>Details make a home.</h3><span>Find your little luxuries →</span></div>
        </a>
      </div>
    </div>
  </section>

  <!-- 6. Weekly Deal Section -->
  <section class="section" id="deals">
    <div class="container">
      <div class="deal">
        <div class="deal-copy">
          <span class="kicker">Limited-time drop</span>
          <h2>A little tech.<br>A lot of <em>magic.</em></h2>
          <p>Powerful performance meets beautifully simple design. Make this week's standout find yours before the timer runs out.</p>
          <div class="deal-price">$999 <del>$1,199</del></div>
          <div class="timer">
            <div class="time"><b id="hours">23</b><small>Hours</small></div>
            <div class="time"><b id="minutes">59</b><small>Mins</small></div>
            <div class="time"><b id="seconds">59</b><small>Secs</small></div>
          </div>
          <button class="btn primary" id="dealButton">Add the deal to bag <i class="fa-solid fa-arrow-right"></i></button>
        </div>
        <div class="deal-photo">
          <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1100&q=85" alt="Creator Studio Laptop on desk" loading="lazy">
        </div>
      </div>
    </div>
  </section>

  <!-- 7. Reviews Section -->
  <section class="section" id="reviews">
    <div class="container">
      <div class="section-head">
        <div>
          <span class="kicker">Kind words</span>
          <h2>Good things get shared.</h2>
          <p class="sub">Notes from the NexusShop community.</p>
        </div>
      </div>
      <div class="reviews">
        <article class="review">
          <div class="stars">★★★★★</div>
          <blockquote>“Beautifully curated products and a really smooth shopping experience. My new favourite place to browse.”</blockquote>
          <div class="person"><div class="avatar">OB</div><div><b>Olivia Bennett</b><small>Verified customer</small></div></div>
        </article>
        <article class="review">
          <div class="stars">★★★★★</div>
          <blockquote>“The quality exceeded my expectations. Everything arrived quickly and felt thoughtfully packaged.”</blockquote>
          <div class="person"><div class="avatar">JW</div><div><b>James Wilson</b><small>Verified customer</small></div></div>
        </article>
        <article class="review">
          <div class="stars">★★★★★</div>
          <blockquote>“Easy to find what I needed, lovely design, and genuinely helpful service. I'll definitely be back.”</blockquote>
          <div class="person"><div class="avatar">SC</div><div><b>Sophia Carter</b><small>Verified customer</small></div></div>
        </article>
      </div>
    </div>
  </section>

  <!-- 8. Newsletter Section -->
  <section class="section">
    <div class="container">
      <div class="newsletter">
        <div>
          <span class="kicker">A good email, occasionally</span>
          <h2>Stay in the know.</h2>
          <p>Fresh finds, thoughtful ideas, and 10% off your first order.</p>
        </div>
        <div>
          <form id="newsletterForm">
            <input id="newsletterEmail" type="email" placeholder="Your email address" required>
            <button class="btn primary" type="submit">Join us →</button>
          </form>
          <div class="message" id="newsletterMessage" role="status"></div>
        </div>
      </div>
    </div>
  </section>
</main>

<!-- 9. Footer -->
<footer>
  <div class="container">
    <div class="footer-grid">
      <div class="footer-about">
        <a class="brand" href="#top"><i class="fa-solid fa-n"></i><span>Nexus<em>Shop.</em></span></a>
        <p>Good finds for good days. Discover thoughtful essentials, everyday favourites, and a little inspiration for wherever life takes you.</p>
      </div>
      <div class="footer-col">
        <b>Explore</b>
        <a href="#products">New arrivals</a>
        <a href="#categories">Categories</a>
        <a href="#deals">Special offers</a>
        <a href="#story">Our edit</a>
      </div>
      <div class="footer-col">
        <b>Customer care</b>
        <a href="#reviews">Reviews</a>
        <a href="#top">Shipping &amp; delivery</a>
        <a href="#top">Returns &amp; exchanges</a>
        <a href="#top">Contact us</a>
      </div>
      <div class="footer-col">
        <b>Say hello</b>
        <a href="mailto:hello@nexusshop.example">hello@nexusshop.example</a>
        <a href="#top">Monday – Friday</a>
        <a href="#top">9:00 AM – 6:00 PM</a>
      </div>
    </div>
    <div class="footer-bottom">
      <span>© <span id="year"></span> NexusShop. All good things reserved.</span>
      <span>Made for the everyday.</span>
    </div>
  </div>
</footer>

<!-- Slide-Out Shopping Bag Drawer -->
<div class="drawer-backdrop" id="drawerBackdrop"></div>
<aside class="drawer" id="cartDrawer" aria-label="Shopping bag">
  <div class="drawer-head">
    <h3>Your bag</h3>
    <button class="icon-btn" id="closeDrawer" aria-label="Close bag"><i class="fa-solid fa-xmark"></i></button>
  </div>
  <div class="ship-bar">
    <span id="shipText">Add $50 more for free express shipping</span>
    <div class="ship-track"><div class="ship-fill" id="shipFill"></div></div>
  </div>
  <div class="drawer-body" id="cartItems"></div>
  <div class="drawer-foot">
    <div class="subtotal-row"><span>Subtotal</span><span id="cartSubtotal">$0</span></div>
    <button class="btn primary" style="width:100%" id="checkoutBtn">Checkout →</button>
  </div>
</aside>

<!-- Toast Notification -->
<div class="toast" id="toast" role="status" aria-live="polite"></div>

<script>
// Curated product catalog
const products = [
  {id:1,name:"The Everyday Leather Tote",category:"Fashion",price:89,old:119,rating:4.9,reviews:128,tag:"BESTSELLER",image:"https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=700&q=85"},
  {id:2,name:"Studio Wireless Headphones",category:"Tech",price:149,old:189,rating:4.8,reviews:96,tag:"POPULAR",image:"https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=700&q=85"},
  {id:3,name:"Minimal Ceramic Table Set",category:"Home",price:54,old:69,rating:4.7,reviews:74,tag:"NEW",image:"https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=700&q=85"},
  {id:4,name:"Classic Everyday Sneakers",category:"Fashion",price:78,old:99,rating:4.9,reviews:211,tag:"",image:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=700&q=85"},
  {id:5,name:"Sculpted Desk Lamp",category:"Home",price:64,old:82,rating:4.6,reviews:58,tag:"SALE",image:"https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=700&q=85"},
  {id:6,name:"Modern Timepiece",category:"Accessories",price:125,old:159,rating:4.8,reviews:87,tag:"LIMITED",image:"https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=700&q=85"},
  {id:7,name:"Compact Instant Camera",category:"Tech",price:99,old:129,rating:4.7,reviews:103,tag:"TRENDING",image:"https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=700&q=85"},
  {id:8,name:"Soft Knit Weekend Throw",category:"Home",price:48,old:65,rating:4.9,reviews:142,tag:"",image:"https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=700&q=85"}
];

const dealProduct = {
  id:99,
  name:"Creator Studio Laptop (Deal)",
  price:999,
  image:"https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=500&q=80"
};

const categories = [
  ["Fashion","fa-shirt","Style essentials"],
  ["Tech","fa-headphones","Smart everyday"],
  ["Accessories","fa-gem","Finishing touches"],
  ["Home","fa-house","Make it yours"],
  ["Beauty","fa-spa","Feel-good finds"],
  ["Gifts","fa-gift","Made to delight"]
];

let cart = [];
let currentFilter = "All";
let showingWishlist = false;
let wishlist = new Set();
let toastTimer;

const grid = document.getElementById("productGrid");
const search = document.getElementById("searchInput");
const wishlistBtn = document.getElementById("wishlistTop");

// Show toast notification
function toast(msg){
  const el = document.getElementById("toast");
  el.textContent = msg;
  el.classList.add("show");
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => el.classList.remove("show"), 2200);
}

// Keep top wishlist icon synced with current view & saved state
function syncWishlistIcon(){
  wishlistBtn.classList.toggle("active-wish", showingWishlist);
  wishlistBtn.innerHTML = `<i class="${showingWishlist || wishlist.size > 0 ? "fa-solid" : "fa-regular"} fa-heart"></i>`;
}

// Render category cards
function renderCategories(){
  document.getElementById("categoryGrid").innerHTML = categories.map(c => `
    <button class="category ${!showingWishlist && currentFilter === c[0] ? "active" : ""}" data-category="${c[0]}">
      <i class="fa-solid ${c[1]}"></i>
      <strong>${c[0]}</strong>
      <small>${c[2]}</small>
    </button>
  `).join("");
}

// Render product card HTML
function productCardHTML(p){
  const off = Math.round((1 - p.price / p.old) * 100);
  return `
    <article class="product">
      <div class="photo">
        <img src="${p.image}" alt="${p.name}" loading="lazy" onerror="this.src='https://placehold.co/600x675/f0eee9/1a1d20?text=NexusShop'">
        <div class="badges">
          ${p.tag ? `<span class="tag ${p.tag === "SALE" ? "sale" : ""}">${p.tag}</span>` : ""}
          ${off > 0 ? `<span class="tag sale">-${off}%</span>` : ""}
        </div>
        <button class="wish ${wishlist.has(p.id) ? "on" : ""}" data-wish="${p.id}" aria-label="Wishlist ${p.name}">
          <i class="${wishlist.has(p.id) ? "fa-solid" : "fa-regular"} fa-heart"></i>
        </button>
        <button class="quick-add" data-add="${p.id}"><i class="fa-solid fa-plus"></i> Quick Add</button>
      </div>
      <div class="info">
        <div class="cat">${p.category}</div>
        <div class="name">${p.name}</div>
        <div class="rating">★★★★★ <span>${p.rating} (${p.reviews})</span></div>
        <div class="price-row">
          <span class="price">$${p.price}</span>
          <span class="old">$${p.old}</span>
        </div>
      </div>
    </article>
  `;
}

// Render product catalog with active filter, wishlist mode, search query, and sorting
function renderProducts(){
  const query = search.value.trim().toLowerCase();
  let list = products.filter(p => {
    const matchesSource = showingWishlist ? wishlist.has(p.id) : (currentFilter === "All" || p.category === currentFilter);
    const matchesQuery = (p.name + " " + p.category).toLowerCase().includes(query);
    return matchesSource && matchesQuery;
  });

  const sort = document.getElementById("sortSelect").value;
  if(sort === "low") list.sort((a,b) => a.price - b.price);
  if(sort === "high") list.sort((a,b) => b.price - a.price);

  if(list.length){
    grid.innerHTML = list.map(productCardHTML).join("");
    return;
  }

  // Clean empty states for coming-soon categories (Beauty, Gifts), empty wishlist, or search
  if(showingWishlist){
    grid.innerHTML = `
      <div class="empty">
        <i class="fa-regular fa-heart"></i>
        <h3>Your wishlist is empty</h3>
        <p>Tap the heart icon on any piece to save your favourites here.</p>
        <button class="btn primary" data-reset-view="true">Browse all finds</button>
      </div>
    `;
  } else if(currentFilter === "Beauty" || currentFilter === "Gifts"){
    grid.innerHTML = `
      <div class="empty">
        <i class="fa-solid ${currentFilter === "Beauty" ? "fa-spa" : "fa-gift"}"></i>
        <h3>${currentFilter} edit arriving soon</h3>
        <p>We are carefully curating our upcoming ${currentFilter.toLowerCase()} collection. Explore the rest of the edit in the meantime.</p>
        <button class="btn primary" data-reset-view="true">Explore all finds</button>
      </div>
    `;
  } else {
    grid.innerHTML = `
      <div class="empty">
        <i class="fa-solid fa-magnifying-glass"></i>
        <h3>No matching finds</h3>
        <p>Try a different search term or browse another category.</p>
        <button class="btn primary" data-reset-view="true">Clear filters</button>
      </div>
    `;
  }
}

// Update slide-out shopping bag UI & free shipping bar
function updateCartUI(){
  const totalQty = cart.reduce((s,i) => s + i.qty, 0);
  const subtotal = cart.reduce((s,i) => s + i.price * i.qty, 0);
  document.getElementById("cartCount").textContent = totalQty;
  document.getElementById("cartSubtotal").textContent = "$" + subtotal.toLocaleString();

  const rem = Math.max(0, 50 - subtotal);
  document.getElementById("shipText").textContent = rem > 0
    ? `Add $${rem} more for free express shipping`
    : "You've unlocked free express shipping!";
  document.getElementById("shipFill").style.width = Math.min(100, (subtotal / 50) * 100) + "%";

  document.getElementById("cartItems").innerHTML = cart.length ? cart.map(i => `
    <div class="cart-item">
      <img src="${i.image}" alt="${i.name}">
      <div class="cart-item-info">
        <b>${i.name}</b>
        <small>$${i.price}</small>
        <div class="qty-ctrl">
          <button data-dec="${i.id}" aria-label="Decrease quantity">−</button>
          <span>${i.qty}</span>
          <button data-inc="${i.id}" aria-label="Increase quantity">+</button>
        </div>
      </div>
      <button class="cart-remove" data-remove="${i.id}" aria-label="Remove item"><i class="fa-solid fa-trash-can"></i></button>
    </div>
  `).join("") : '<p style="color:var(--muted);font-size:13px;text-align:center;margin-top:44px">Your bag is empty. Add something lovely!</p>';
}

function addToCart(item){
  const found = cart.find(x => x.id === item.id);
  if(found) found.qty++;
  else cart.push({...item, qty:1});
  updateCartUI();
  toast(item.name + " added to your bag");
}

function openDrawer(open){
  document.getElementById("cartDrawer").classList.toggle("open", open);
  document.getElementById("drawerBackdrop").classList.toggle("open", open);
}

function setFilter(value){
  showingWishlist = false;
  currentFilter = value;
  document.querySelectorAll(".filter").forEach(b => b.classList.toggle("active", b.dataset.filter === value));
  renderCategories();
  syncWishlistIcon();
  renderProducts();
}

// Event listeners
document.getElementById("heroQuickAdd").addEventListener("click", () => addToCart(products[0]));

document.getElementById("categoryGrid").addEventListener("click", e => {
  const b = e.target.closest("[data-category]");
  if(b){
    setFilter(b.dataset.category);
    document.getElementById("products").scrollIntoView({behavior:"smooth"});
  }
});

document.getElementById("filters").addEventListener("click", e => {
  const b = e.target.closest("[data-filter]");
  if(b) setFilter(b.dataset.filter);
});

grid.addEventListener("click", e => {
  const a = e.target.closest("[data-add]");
  const w = e.target.closest("[data-wish]");
  const r = e.target.closest("[data-reset-view]");
  if(r){
    search.value = "";
    setFilter("All");
    return;
  }
  if(a){
    const p = products.find(x => x.id === Number(a.dataset.add));
    if(p) addToCart(p);
  }
  if(w){
    const id = Number(w.dataset.wish);
    if(wishlist.has(id)) wishlist.delete(id);
    else wishlist.add(id);
    syncWishlistIcon();
    renderProducts();
    toast(wishlist.has(id) ? "Saved to wishlist" : "Removed from wishlist");
  }
});

document.getElementById("cartItems").addEventListener("click", e => {
  const r = e.target.closest("[data-remove]");
  const inc = e.target.closest("[data-inc]");
  const dec = e.target.closest("[data-dec]");
  if(r) cart = cart.filter(x => x.id !== Number(r.dataset.remove));
  if(inc){
    const i = cart.find(x => x.id === Number(inc.dataset.inc));
    if(i) i.qty++;
  }
  if(dec){
    const i = cart.find(x => x.id === Number(dec.dataset.dec));
    if(i){
      i.qty--;
      if(i.qty <= 0) cart = cart.filter(x => x.id !== i.id);
    }
  }
  updateCartUI();
});

search.addEventListener("input", renderProducts);
document.getElementById("sortSelect").addEventListener("change", renderProducts);
document.getElementById("clearFilters").addEventListener("click", () => {
  search.value = "";
  setFilter("All");
});

document.getElementById("cartButton").addEventListener("click", () => openDrawer(true));
document.getElementById("closeDrawer").addEventListener("click", () => openDrawer(false));
document.getElementById("drawerBackdrop").addEventListener("click", () => openDrawer(false));

document.getElementById("checkoutBtn").addEventListener("click", () => {
  if(!cart.length){
    toast("Add an item before checking out");
    return;
  }
  cart = [];
  updateCartUI();
  openDrawer(false);
  toast("Order confirmed — thank you!");
});

wishlistBtn.addEventListener("click", () => {
  showingWishlist = !showingWishlist;
  search.value = "";
  document.querySelectorAll(".filter").forEach(b => b.classList.toggle("active", !showingWishlist && b.dataset.filter === currentFilter));
  renderCategories();
  syncWishlistIcon();
  renderProducts();
  document.getElementById("products").scrollIntoView({behavior:"smooth"});
});

document.getElementById("dealButton").addEventListener("click", () => addToCart(dealProduct));

document.getElementById("newsletterForm").addEventListener("submit", e => {
  e.preventDefault();
  document.getElementById("newsletterMessage").textContent = "You're on the list — keep an eye on your inbox!";
  document.getElementById("newsletterEmail").value = "";
});

// Mobile navigation toggle
const toggle = document.getElementById("menuToggle");
const mobile = document.getElementById("mobileNav");
toggle.addEventListener("click", () => {
  const open = mobile.classList.toggle("open");
  toggle.innerHTML = `<i class="fa-solid ${open ? "fa-xmark" : "fa-bars"}"></i>`;
});
mobile.querySelectorAll("a").forEach(a => a.addEventListener("click", () => {
  mobile.classList.remove("open");
  toggle.innerHTML = '<i class="fa-solid fa-bars"></i>';
}));

// 24-hour live countdown timer
let seconds = 24 * 60 * 60;
function tick(){
  document.getElementById("hours").textContent = String(Math.floor(seconds / 3600)).padStart(2, "0");
  document.getElementById("minutes").textContent = String(Math.floor((seconds % 3600) / 60)).padStart(2, "0");
  document.getElementById("seconds").textContent = String(seconds % 60).padStart(2, "0");
  if(seconds > 0) seconds--;
}
tick();
setInterval(tick, 1000);

// Dark/light theme toggle persisted in localStorage
const themeToggle = document.getElementById("themeToggle");
const savedTheme = (() => {
  try { return localStorage.getItem("nexusshop-theme"); } catch(e) { return null; }
})();
const initialTheme = savedTheme || (window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");

function applyTheme(t){
  document.documentElement.dataset.theme = t;
  const dark = t === "dark";
  themeToggle.innerHTML = `<i class="fa-solid ${dark ? "fa-sun" : "fa-moon"}"></i>`;
  document.querySelector('meta[name="theme-color"]').content = dark ? "#14110f" : "#f8f5ef";
}
applyTheme(initialTheme);
themeToggle.addEventListener("click", () => {
  const next = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
  applyTheme(next);
  try { localStorage.setItem("nexusshop-theme", next); } catch(e) {}
});

// Initialize app
document.getElementById("year").textContent = new Date().getFullYear();
renderCategories();
syncWishlistIcon();
renderProducts();
updateCartUI();
</script>
</body>
</html>
