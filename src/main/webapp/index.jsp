<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#f8f6f2">
<title>NexusShop — Discover your next favouritee</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;1,500;1,600&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
<style>
:root{
  --ink:#14171c;
  --muted:#6c737f;
  --paper:#f8f6f2;
  --surface:#ffffff;
  --surface-2:#f1eee8;
  --line:#e6e2da;
  --brand:#c8523b;
  --brand-hover:#a83f2b;
  --accent:#e9b96e;
  --radius:22px;
  --shadow-sm:0 4px 14px rgba(20,23,28,0.05);
  --shadow-md:0 16px 40px rgba(20,23,28,0.09);
  --shadow-lg:0 24px 60px rgba(20,23,28,0.14);
  --max:1240px;
  color-scheme:light;
}
html[data-theme="dark"]{
  color-scheme:dark;
  --ink:#f3f4f6;
  --muted:#9ba3b0;
  --paper:#0e1116;
  --surface:#161b23;
  --surface-2:#1f2631;
  --line:#272f3c;
  --brand:#eb7359;
  --brand-hover:#d95e44;
  --shadow-sm:0 4px 14px rgba(0,0,0,0.25);
  --shadow-md:0 16px 40px rgba(0,0,0,0.38);
  --shadow-lg:0 24px 60px rgba(0,0,0,0.55);
}

*{box-sizing:border-box}
html{scroll-behavior:smooth;scroll-padding-top:96px}
body{
  margin:0;
  background:var(--paper);
  color:var(--ink);
  font-family:"Plus Jakarta Sans",sans-serif;
  line-height:1.55;
  -webkit-font-smoothing:antialiased;
  transition:background .25s ease,color .25s ease;
}
button,input,select{font:inherit;color:inherit}
button,a{-webkit-tap-highlight-color:transparent}
a{color:inherit;text-decoration:none}
button{cursor:pointer}
img{display:block;max-width:100%}
.container{width:min(var(--max),calc(100% - 48px));margin:auto}

/* Announcement */
.announcement{
  background:#111317;
  color:#f5f5f5;
  text-align:center;
  padding:10px 14px;
  font-size:11px;
  font-weight:500;
  letter-spacing:.08em;
  text-transform:uppercase;
}
.announcement b{color:var(--accent);font-weight:700}

/* Header */
header{
  position:sticky;top:0;z-index:30;
  background:color-mix(in srgb,var(--paper) 82%,transparent);
  backdrop-filter:blur(20px);
  -webkit-backdrop-filter:blur(20px);
  border-bottom:1px solid var(--line);
}
.header{
  height:78px;
  display:flex;align-items:center;justify-content:space-between;gap:20px;
}
.brand{
  display:flex;align-items:center;gap:11px;
  font-weight:800;font-size:21px;letter-spacing:-0.8px;white-space:nowrap;
}
.brand i{
  background:var(--brand);color:#fff;
  width:36px;height:36px;border-radius:12px;
  display:grid;place-items:center;font-size:15px;
  box-shadow:0 8px 18px color-mix(in srgb,var(--brand) 32%,transparent);
}
.brand em{
  font-family:"Playfair Display",serif;
  font-style:italic;font-weight:600;color:var(--brand);margin-left:1px;
}
nav{
  display:flex;gap:8px;align-items:center;
  background:var(--surface);
  border:1px solid var(--line);
  padding:5px;border-radius:999px;
}
nav a{
  font-size:12px;font-weight:600;color:var(--muted);
  padding:7px 15px;border-radius:999px;transition:.2s;
}
nav a:hover{color:var(--ink);background:var(--surface-2)}
.tools{display:flex;align-items:center;gap:9px}
.search{
  height:42px;width:220px;
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:999px;
  display:flex;align-items:center;padding:0 15px;gap:9px;
  color:var(--muted);transition:.2s;
}
.search:focus-within{border-color:var(--brand);box-shadow:0 0 0 3px color-mix(in srgb,var(--brand) 14%,transparent)}
.search input{width:100%;border:0;outline:0;background:transparent;font-size:12px}
.search input::placeholder{color:var(--muted)}
.icon-btn{
  width:42px;height:42px;
  border:1px solid var(--line);border-radius:50%;
  background:var(--surface);
  display:grid;place-items:center;position:relative;
  transition:.2s;
}
.icon-btn:hover{background:var(--ink);color:var(--paper);border-color:var(--ink);transform:translateY(-1px)}
.count{
  position:absolute;right:-3px;top:-4px;
  min-width:19px;height:19px;border-radius:999px;
  background:var(--brand);color:#fff;
  font-size:10px;font-weight:800;display:grid;place-items:center;padding:0 5px;
  border:2px solid var(--paper);
}
.menu{display:none}
.mobile-nav{display:none}

/* Hero */
.hero{padding:28px 0 20px}
.hero-panel{
  min-height:540px;border-radius:30px;overflow:hidden;position:relative;
  background:#192120;display:flex;align-items:center;
  box-shadow:var(--shadow-lg);
}
.hero-panel:before{
  content:"";position:absolute;inset:0;
  background:
    linear-gradient(95deg,rgba(12,18,18,0.88) 0%,rgba(12,18,18,0.62) 44%,rgba(12,18,18,0.12) 100%),
    url("https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1800&q=88") center/cover;
}
.hero-copy{position:relative;z-index:1;color:#fff;padding:64px 7%;max-width:660px}
.eyebrow{
  display:inline-flex;align-items:center;gap:8px;
  font-size:10px;font-weight:700;letter-spacing:.18em;text-transform:uppercase;
  color:var(--accent);
  background:rgba(255,255,255,0.08);
  border:1px solid rgba(255,255,255,0.16);
  padding:7px 14px;border-radius:999px;backdrop-filter:blur(8px);
}
.hero h1{
  font-size:clamp(44px,6vw,74px);font-weight:800;line-height:1.02;
  letter-spacing:-0.04em;margin:22px 0 18px;
}
.hero h1 span{
  font-family:"Playfair Display",serif;
  font-style:italic;font-weight:600;color:var(--accent);letter-spacing:-0.01em;
}
.hero p{max-width:430px;color:rgba(255,255,255,0.82);font-size:15px;line-height:1.75;margin:0 0 28px}
.hero-actions{display:flex;align-items:center;gap:14px;flex-wrap:wrap}
.btn{
  display:inline-flex;align-items:center;justify-content:center;gap:10px;
  border:0;border-radius:999px;padding:14px 26px;font-size:12px;font-weight:700;
  transition:.22s cubic-bezier(.2,.8,.2,1);
}
.btn:hover{transform:translateY(-2px)}
.primary{background:var(--brand);color:#fff;box-shadow:0 12px 26px color-mix(in srgb,var(--brand) 38%,transparent)}
.primary:hover{background:var(--brand-hover)}
.ghost{
  background:rgba(255,255,255,0.12);color:#fff;
  border:1px solid rgba(255,255,255,0.28);backdrop-filter:blur(10px);
}
.ghost:hover{background:rgba(255,255,255,0.22)}
.hero-stats{
  display:flex;gap:28px;margin-top:42px;padding-top:24px;
  border-top:1px solid rgba(255,255,255,0.15);
}
.hero-stats b{display:block;font-size:20px;font-weight:800;letter-spacing:-0.5px}
.hero-stats small{font-size:11px;color:rgba(255,255,255,0.72)}

/* Benefits */
.benefits{
  display:grid;grid-template-columns:repeat(4,1fr);gap:14px;
  padding:18px 0 12px;
}
.benefit{
  display:flex;align-items:center;gap:14px;
  padding:18px 20px;border-radius:18px;
  background:var(--surface);border:1px solid var(--line);
  box-shadow:var(--shadow-sm);
}
.benefit i{
  width:44px;height:44px;flex-shrink:0;
  display:grid;place-items:center;border-radius:14px;
  background:color-mix(in srgb,var(--brand) 12%,transparent);
  color:var(--brand);font-size:16px;
}
.benefit strong{font-size:12px;font-weight:700;display:block}
.benefit small{font-size:11px;color:var(--muted)}

/* Sections */
.section{padding:52px 0}
.section-head{
  display:flex;align-items:end;justify-content:space-between;gap:18px;margin-bottom:26px;
}
.kicker{
  font-size:10px;text-transform:uppercase;letter-spacing:.18em;
  color:var(--brand);font-weight:800;display:block;
}
.section h2{
  font-size:clamp(26px,3.2vw,38px);font-weight:800;line-height:1.15;
  letter-spacing:-0.03em;margin:8px 0 0;
}
.sub{font-size:13px;color:var(--muted);margin:8px 0 0}
.link{
  font-size:12px;font-weight:700;color:var(--ink);
  border-bottom:1.5px solid var(--brand);padding-bottom:3px;white-space:nowrap;
  transition:.2s;
}
.link:hover{color:var(--brand)}

/* Categories */
.categories{display:grid;grid-template-columns:repeat(6,1fr);gap:14px}
.category{
  border:1px solid var(--line);background:var(--surface);
  border-radius:20px;padding:24px 12px;text-align:center;
  transition:.25s cubic-bezier(.2,.8,.2,1);
}
.category:hover{
  transform:translateY(-5px);
  border-color:color-mix(in srgb,var(--brand) 50%,var(--line));
  box-shadow:var(--shadow-md);
}
.category i{
  width:56px;height:56px;margin:0 auto 12px;border-radius:18px;
  background:var(--surface-2);color:var(--brand);
  display:grid;place-items:center;font-size:20px;transition:.25s;
}
.category:hover i{background:var(--brand);color:#fff}
.category strong{font-size:12px;font-weight:700;display:block}
.category small{font-size:10px;color:var(--muted);display:block;margin-top:3px}

/* Toolbar & Products */
.toolbar{
  display:flex;justify-content:space-between;align-items:center;gap:14px;
  margin-bottom:22px;flex-wrap:wrap;
}
.filters{display:flex;gap:8px;flex-wrap:wrap}
.filter{
  border:1px solid var(--line);background:var(--surface);
  border-radius:999px;padding:9px 18px;font-size:11px;font-weight:700;
  color:var(--muted);transition:.2s;
}
.filter.active,.filter:hover{background:var(--ink);border-color:var(--ink);color:var(--paper)}
.sort{
  border:1px solid var(--line);border-radius:999px;background:var(--surface);
  padding:9px 16px;font-size:11px;font-weight:600;outline:0;cursor:pointer;
}
.products{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.product{
  background:var(--surface);border:1px solid var(--line);
  border-radius:22px;overflow:hidden;display:flex;flex-direction:column;
  transition:.28s cubic-bezier(.2,.8,.2,1);min-width:0;
}
.product:hover{transform:translateY(-6px);box-shadow:var(--shadow-md);border-color:transparent}
.photo{
  aspect-ratio:4/4.3;position:relative;overflow:hidden;background:var(--surface-2);
}
.photo img{width:100%;height:100%;object-fit:cover;transition:transform .6s cubic-bezier(.2,.8,.2,1)}
.product:hover .photo img{transform:scale(1.07)}
.badges{position:absolute;top:12px;left:12px;display:flex;gap:6px;flex-wrap:wrap}
.tag{
  background:rgba(255,255,255,0.92);color:#14171c;
  border-radius:999px;padding:5px 10px;font-size:9px;font-weight:800;
  letter-spacing:.06em;backdrop-filter:blur(8px);
}
.tag.sale{background:var(--brand);color:#fff}
.wish{
  position:absolute;right:12px;top:12px;width:36px;height:36px;
  border:0;border-radius:50%;
  background:rgba(255,255,255,0.9);color:#2c3138;
  display:grid;place-items:center;backdrop-filter:blur(8px);
  box-shadow:0 4px 12px rgba(0,0,0,0.08);transition:.2s;
}
.wish:hover{transform:scale(1.08)}
.wish.on{color:var(--brand)}
.info{padding:16px;display:flex;flex-direction:column;flex:1}
.cat{
  font-size:9px;color:var(--muted);text-transform:uppercase;
  letter-spacing:.14em;font-weight:700;
}
.name{font-size:14px;font-weight:700;margin:5px 0 6px;line-height:1.35}
.rating{font-size:10px;color:#e5a63e;display:flex;align-items:center;gap:4px}
.rating span{color:var(--muted);font-weight:500}
.price-row{display:flex;align-items:baseline;gap:8px;margin-top:10px}
.price{font-size:18px;font-weight:800;letter-spacing:-0.4px}
.old{font-size:12px;color:var(--muted);text-decoration:line-through}
.add{
  width:100%;border:1px solid var(--line);border-radius:12px;
  background:var(--surface-2);color:var(--ink);
  padding:11px;margin-top:auto;padding-top:11px;font-size:11px;font-weight:700;
  transition:.2s;display:flex;align-items:center;justify-content:center;gap:7px;
}
.add-wrap{margin-top:14px}
.add:hover{background:var(--ink);color:var(--paper);border-color:var(--ink)}
.empty{
  grid-column:1/-1;text-align:center;padding:56px 24px;
  background:var(--surface);border:1px dashed var(--line);border-radius:22px;color:var(--muted);
}

/* Editorial */
.editorial{display:grid;grid-template-columns:1fr 1fr;gap:20px}
.editorial-card{
  height:340px;position:relative;overflow:hidden;border-radius:26px;
  background:#1c2120;box-shadow:var(--shadow-sm);
}
.editorial-card img{width:100%;height:100%;object-fit:cover;transition:transform .7s cubic-bezier(.2,.8,.2,1)}
.editorial-card:hover img{transform:scale(1.06)}
.editorial-card:after{
  content:"";position:absolute;inset:0;
  background:linear-gradient(0deg,rgba(12,18,18,0.82) 0%,rgba(12,18,18,0.18) 55%,transparent 100%);
}
.editorial-copy{position:absolute;z-index:1;bottom:28px;left:30px;color:#fff}
.editorial-copy small{font-size:10px;text-transform:uppercase;letter-spacing:.18em;color:var(--accent);font-weight:700}
.editorial-copy h3{font-size:28px;font-weight:800;letter-spacing:-0.02em;margin:8px 0}
.editorial-copy span{font-size:12px;font-weight:600;border-bottom:1px solid rgba(255,255,255,0.6);padding-bottom:2px}

/* Deal */
.deal{
  background:var(--surface);
  border:1px solid var(--line);
  border-radius:28px;
  display:grid;grid-template-columns:1.05fr 1fr;
  overflow:hidden;min-height:390px;box-shadow:var(--shadow-md);
}
.deal-copy{
  padding:48px 8%;display:flex;flex-direction:column;
  align-items:flex-start;justify-content:center;
}
.deal-copy h2{
  font-size:clamp(30px,4vw,46px);font-weight:800;line-height:1.08;
  letter-spacing:-0.03em;margin:12px 0;
}
.deal-copy h2 em{font-family:"Playfair Display",serif;font-style:italic;font-weight:600;color:var(--brand)}
.deal-copy p{font-size:13px;color:var(--muted);max-width:390px;margin:0 0 18px}
.deal-price{font-size:28px;font-weight:800;letter-spacing:-0.5px;margin-bottom:16px}
.deal-price del{font-size:15px;font-weight:500;color:var(--muted);margin-left:8px}
.timer{display:flex;gap:10px;margin-bottom:24px}
.time{
  background:var(--surface-2);border:1px solid var(--line);
  border-radius:14px;min-width:64px;padding:10px 8px;text-align:center;
}
.time b{font-size:20px;font-weight:800;display:block;line-height:1.1}
.time small{font-size:9px;color:var(--muted);text-transform:uppercase;letter-spacing:.1em}
.deal-photo img{width:100%;height:100%;object-fit:cover}

/* Reviews */
.reviews{display:grid;grid-template-columns:repeat(3,1fr);gap:18px}
.review{
  background:var(--surface);border:1px solid var(--line);
  border-radius:22px;padding:28px;box-shadow:var(--shadow-sm);
}
.stars{color:#e5a63e;font-size:12px;letter-spacing:3px}
.review blockquote{
  font-size:13px;line-height:1.8;color:var(--ink);opacity:.88;
  margin:16px 0 22px;
}
.person{display:flex;align-items:center;gap:12px}
.avatar{
  width:38px;height:38px;border-radius:50%;
  background:color-mix(in srgb,var(--brand) 14%,transparent);
  color:var(--brand);font-size:12px;font-weight:800;
  display:grid;place-items:center;
}
.person b{font-size:12px;display:block}
.person small{font-size:10px;color:var(--muted)}

/* Newsletter */
.newsletter{
  background:linear-gradient(135deg,#171b22 0%,#232934 100%);
  color:#fff;border-radius:28px;padding:52px 6%;
  display:flex;align-items:center;justify-content:space-between;gap:30px;
  box-shadow:var(--shadow-lg);
}
.newsletter .kicker{color:var(--accent)}
.newsletter h2{font-size:32px;font-weight:800;letter-spacing:-0.02em;margin:8px 0}
.newsletter p{font-size:13px;color:rgba(255,255,255,0.72);margin:0}
.newsletter form{display:flex;gap:10px;width:min(440px,100%)}
.newsletter input{
  min-width:0;flex:1;
  border:1px solid rgba(255,255,255,0.18);border-radius:999px;
  background:rgba(255,255,255,0.08);
  padding:14px 18px;color:#fff;font-size:12px;outline:0;
}
.newsletter input::placeholder{color:rgba(255,255,255,0.55)}
.newsletter input:focus{border-color:var(--accent)}
.message{font-size:11px;color:#9fe0bd;margin-top:9px;min-height:16px}

/* Footer */
footer{padding:48px 0 28px}
.footer-grid{
  display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:34px;padding-bottom:36px;
}
.footer-about p{font-size:12px;color:var(--muted);max-width:290px;line-height:1.75;margin-top:14px}
.footer-col b{font-size:12px;font-weight:800;letter-spacing:.02em;display:block;margin-bottom:14px}
.footer-col a{display:block;font-size:12px;color:var(--muted);margin:10px 0;transition:.2s}
.footer-col a:hover{color:var(--brand)}
.footer-bottom{
  border-top:1px solid var(--line);padding-top:20px;
  display:flex;justify-content:space-between;color:var(--muted);font-size:11px;
}

/* Cart Drawer */
.drawer-backdrop{
  position:fixed;inset:0;background:rgba(0,0,0,0.45);
  backdrop-filter:blur(4px);z-index:50;opacity:0;pointer-events:none;transition:.25s;
}
.drawer-backdrop.open{opacity:1;pointer-events:auto}
.drawer{
  position:fixed;top:0;right:0;bottom:0;width:min(400px,92vw);
  background:var(--surface);border-left:1px solid var(--line);
  z-index:51;display:flex;flex-direction:column;
  transform:translateX(100%);transition:transform .3s cubic-bezier(.2,.8,.2,1);
  box-shadow:var(--shadow-lg);
}
.drawer.open{transform:translateX(0)}
.drawer-head{
  padding:20px 22px;border-bottom:1px solid var(--line);
  display:flex;align-items:center;justify-content:space-between;
}
.drawer-head h3{margin:0;font-size:16px;font-weight:800}
.drawer-body{flex:1;overflow:auto;padding:18px 22px;display:flex;flex-direction:column;gap:14px}
.cart-item{
  display:flex;gap:12px;align-items:center;
  padding:10px;border-radius:14px;background:var(--surface-2);
}
.cart-item img{width:62px;height:62px;border-radius:10px;object-fit:cover}
.cart-item-info{flex:1;min-width:0}
.cart-item-info b{font-size:12px;display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.cart-item-info small{font-size:11px;color:var(--muted)}
.cart-remove{
  border:0;background:transparent;color:var(--muted);padding:6px;font-size:12px;
}
.cart-remove:hover{color:var(--brand)}
.drawer-foot{
  padding:18px 22px;border-top:1px solid var(--line);
  background:var(--surface);
}
.subtotal-row{display:flex;justify-content:space-between;font-weight:800;font-size:15px;margin-bottom:14px}

/* Toast */
.toast{
  position:fixed;right:22px;bottom:22px;z-index:60;
  background:var(--ink);color:var(--paper);
  border-radius:14px;padding:13px 18px;font-size:12px;font-weight:600;
  box-shadow:var(--shadow-lg);opacity:0;transform:translateY(12px);
  pointer-events:none;transition:.25s;
}
.toast.show{opacity:1;transform:none}

/* Responsive */
@media(max-width:1040px){
  .products{grid-template-columns:repeat(3,1fr)}
  .categories{grid-template-columns:repeat(3,1fr)}
  .benefits{grid-template-columns:repeat(2,1fr)}
  .search{width:170px}
}
@media(max-width:780px){
  .container{width:calc(100% - 32px)}
  .header{height:68px}
  .header nav{display:none}
  .menu{display:grid}
  .search{width:40px;height:40px;padding:0;justify-content:center}
  .search input{display:none}
  .hero-panel{min-height:460px;border-radius:24px}
  .hero-copy{padding:44px 26px}
  .hero-stats{gap:20px}
  .products{grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
  .editorial,.deal,.reviews{grid-template-columns:1fr}
  .deal-photo{height:240px;order:-1}
  .deal-copy{padding:32px 24px}
  .newsletter{flex-direction:column;align-items:flex-start;padding:34px 24px}
  .footer-grid{grid-template-columns:1fr 1fr;gap:24px}
  .footer-about{grid-column:1/-1}
  .footer-bottom{flex-direction:column;gap:6px}
  .mobile-nav{
    position:absolute;top:68px;left:0;right:0;
    background:var(--surface);border-bottom:1px solid var(--line);
    padding:12px 20px;box-shadow:var(--shadow-md);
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
<div class="announcement">A little something extra — <b>Free Shipping</b> on your first order</div>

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
      <button class="icon-btn" id="themeToggle" aria-label="Switch to dark theme" title="Switch theme"><i class="fa-solid fa-moon"></i></button>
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
  <section class="hero">
    <div class="container">
      <div class="hero-panel">
        <div class="hero-copy">
          <span class="eyebrow"><i class="fa-solid fa-sparkles"></i> The Good Things Edit · 2026</span>
          <h1>Find your<br>next <span>favourite..</span></h1>
          <p>Thoughtful finds, everyday icons, and little luxuries. Explore a curated collection designed to elevate the everyday.</p>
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
      </div>
    </div>
  </section>

  <div class="container benefits">
    <div class="benefit"><i class="fa-solid fa-truck-fast"></i><div><strong>Free delivery</strong><small>On orders over $50</small></div></div>
    <div class="benefit"><i class="fa-solid fa-arrow-rotate-left"></i><div><strong>Easy returns</strong><small>30-day return window</small></div></div>
    <div class="benefit"><i class="fa-solid fa-shield-heart"></i><div><strong>Secure checkout</strong><small>Encrypted & protected</small></div></div>
    <div class="benefit"><i class="fa-solid fa-headset"></i><div><strong>Here to help</strong><small>Friendly customer care</small></div></div>
  </div>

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
          <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1100&q=85" alt="Premium laptop on a desk" loading="lazy">
        </div>
      </div>
    </div>
  </section>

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
