<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#f9f7f3">
<title>NexusShop — Discover your next favourite</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,500;0,600;1,500;1,600&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
<style>
:root{
  --bg:#f9f7f3;
  --surface:#ffffff;
  --surface-2:#f2efe9;
  --ink:#121417;
  --muted:#686f7a;
  --line:#e6e1d7;
  --brand:#c84b31;
  --brand-dark:#a63b24;
  --gold:#e8b86d;
  --max:1280px;
  --ease:cubic-bezier(.22,1,.36,1);
  --shadow-sm:0 6px 20px rgba(18,20,23,.05);
  --shadow-md:0 20px 50px rgba(18,20,23,.09);
  --shadow-lg:0 30px 70px rgba(18,20,23,.14);
  color-scheme:light;
}
html[data-theme="dark"]{
  color-scheme:dark;
  --bg:#0b0d11;
  --surface:#13161d;
  --surface-2:#1b202a;
  --ink:#f4f5f7;
  --muted:#9aa1ad;
  --line:#252b37;
  --brand:#ee6e52;
  --brand-dark:#d95a3f;
  --shadow-sm:0 6px 20px rgba(0,0,0,.35);
  --shadow-md:0 20px 50px rgba(0,0,0,.45);
  --shadow-lg:0 30px 70px rgba(0,0,0,.6);
}

*{box-sizing:border-box}
html{scroll-behavior:smooth;scroll-padding-top:96px}
body{
  margin:0;background:var(--bg);color:var(--ink);
  font-family:"Plus Jakarta Sans",sans-serif;line-height:1.55;
  -webkit-font-smoothing:antialiased;
  transition:background .3s var(--ease),color .3s var(--ease);
}
button,input,select{font:inherit;color:inherit}
a{color:inherit;text-decoration:none}
button{cursor:pointer}
img{display:block;max-width:100%}
.container{width:min(var(--max),calc(100% - 48px));margin:auto}

/* Infinite Marquee */
.marquee{
  background:#111317;color:#f5f5f5;overflow:hidden;white-space:nowrap;
  padding:9px 0;font-size:11px;letter-spacing:.12em;text-transform:uppercase;font-weight:600;
}
.marquee-track{display:inline-flex;gap:48px;animation:scroll 28s linear infinite}
.marquee b{color:var(--gold)}
@keyframes scroll{from{transform:translateX(0)}to{transform:translateX(-50%)}}

/* Header */
header{
  position:sticky;top:0;z-index:40;
  background:color-mix(in srgb,var(--bg) 80%,transparent);
  backdrop-filter:blur(22px);-webkit-backdrop-filter:blur(22px);
  border-bottom:1px solid var(--line);
}
.header{height:78px;display:flex;align-items:center;justify-content:space-between;gap:20px}
.brand{display:flex;align-items:center;gap:11px;font-weight:800;font-size:21px;letter-spacing:-.8px;white-space:nowrap}
.brand i{
  width:36px;height:36px;border-radius:11px;background:var(--brand);color:#fff;
  display:grid;place-items:center;font-size:15px;
  box-shadow:0 8px 20px color-mix(in srgb,var(--brand) 38%,transparent);
}
.brand em{font-family:"Playfair Display",serif;font-style:italic;font-weight:600;color:var(--brand)}
nav{
  display:flex;gap:4px;align-items:center;
  background:var(--surface);border:1px solid var(--line);
  padding:5px;border-radius:999px;box-shadow:var(--shadow-sm);
}
nav a{font-size:12px;font-weight:600;color:var(--muted);padding:7px 16px;border-radius:999px;transition:.2s}
nav a:hover{color:var(--ink);background:var(--surface-2)}
.tools{display:flex;align-items:center;gap:9px}
.search{
  height:42px;width:225px;background:var(--surface);border:1px solid var(--line);
  border-radius:999px;display:flex;align-items:center;padding:0 15px;gap:9px;
  color:var(--muted);transition:.25s;
}
.search:focus-within{border-color:var(--brand);width:260px;box-shadow:0 0 0 3px color-mix(in srgb,var(--brand) 15%,transparent)}
.search input{width:100%;border:0;outline:0;background:transparent;font-size:12px}
.icon-btn{
  width:42px;height:42px;border:1px solid var(--line);border-radius:50%;
  background:var(--surface);display:grid;place-items:center;position:relative;
  transition:.22s var(--ease);
}
.icon-btn:hover{background:var(--ink);color:var(--bg);border-color:var(--ink);transform:translateY(-2px)}
.count{
  position:absolute;right:-3px;top:-4px;min-width:19px;height:19px;border-radius:999px;
  background:var(--brand);color:#fff;font-size:10px;font-weight:800;
  display:grid;place-items:center;padding:0 5px;border:2px solid var(--bg);
}
.menu,.mobile-nav{display:none}

/* Hero */
.hero{padding:26px 0 20px}
.hero-panel{
  min-height:590px;border-radius:32px;overflow:hidden;position:relative;
  background:#151a19;display:flex;align-items:center;justify-content:space-between;
  padding:60px 7%;gap:40px;box-shadow:var(--shadow-lg);
}
.hero-panel::before{
  content:"";position:absolute;inset:0;
  background:
    linear-gradient(100deg,rgba(10,14,14,.9) 0%,rgba(10,14,14,.65) 45%,rgba(10,14,14,.18) 100%),
    url("https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1800&q=90") center/cover;
  transform:scale(1.02);
}
.hero-copy{position:relative;z-index:2;color:#fff;max-width:600px}
.eyebrow{
  display:inline-flex;align-items:center;gap:8px;font-size:10px;font-weight:700;
  letter-spacing:.18em;text-transform:uppercase;color:var(--gold);
  background:rgba(255,255,255,.08);border:1px solid rgba(255,255,255,.18);
  padding:7px 15px;border-radius:999px;backdrop-filter:blur(10px);
}
.hero h1{
  font-size:clamp(46px,6.2vw,80px);font-weight:800;line-height:1.0;
  letter-spacing:-0.045em;margin:24px 0 20px;
}
.hero h1 span{
  font-family:"Playfair Display",serif;font-style:italic;font-weight:500;
  color:var(--gold);letter-spacing:-0.01em;
}
.hero p{max-width:440px;color:rgba(255,255,255,.82);font-size:15px;line-height:1.75;margin:0 0 32px}
.hero-actions{display:flex;align-items:center;gap:14px;flex-wrap:wrap}
.btn{
  display:inline-flex;align-items:center;justify-content:center;gap:10px;
  border:0;border-radius:999px;padding:15px 28px;font-size:12px;font-weight:700;
  transition:.25s var(--ease);
}
.btn:hover{transform:translateY(-2px)}
.primary{background:var(--brand);color:#fff;box-shadow:0 14px 30px color-mix(in srgb,var(--brand) 42%,transparent)}
.primary:hover{background:var(--brand-dark)}
.ghost{
  background:rgba(255,255,255,.12);color:#fff;
  border:1px solid rgba(255,255,255,.28);backdrop-filter:blur(10px);
}
.ghost:hover{background:rgba(255,255,255,.22)}
.hero-stats{
  display:flex;gap:32px;margin-top:46px;padding-top:24px;
  border-top:1px solid rgba(255,255,255,.16);
}
.hero-stats b{display:block;font-size:22px;font-weight:800;letter-spacing:-.5px}
.hero-stats small{font-size:11px;color:rgba(255,255,255,.72)}

/* Floating Hero Spotlight Card */
.hero-card{
  position:relative;z-index:2;width:270px;flex-shrink:0;
  background:rgba(255,255,255,.92);color:#121417;
  border-radius:24px;padding:12px;backdrop-filter:blur(16px);
  box-shadow:0 24px 60px rgba(0,0,0,.35);
  animation:float 5s ease-in-out infinite;
}
@keyframes float{0%,100%{transform:translateY(0)}50%{transform:translateY(-10px)}}
.hero-card img{width:100%;aspect-ratio:4/4.2;object-fit:cover;border-radius:16px}
.hero-card-meta{padding:12px 6px 4px;display:flex;justify-content:space-between;align-items:center}
.hero-card-meta small{display:block;font-size:9px;letter-spacing:.12em;text-transform:uppercase;color:#686f7a;font-weight:700}
.hero-card-meta b{font-size:13px;font-weight:800}
.hero-card-btn{
  width:36px;height:36px;border-radius:50%;border:0;background:#121417;color:#fff;
  display:grid;place-items:center;font-size:12px;transition:.2s;
}
.hero-card-btn:hover{background:var(--brand);transform:scale(1.08)}

/* Benefits */
.benefits{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;padding:16px 0 10px}
.benefit{
  display:flex;align-items:center;gap:14px;padding:18px 20px;border-radius:20px;
  background:var(--surface);border:1px solid var(--line);box-shadow:var(--shadow-sm);
}
.benefit i{
  width:44px;height:44px;flex-shrink:0;display:grid;place-items:center;border-radius:14px;
  background:color-mix(in srgb,var(--brand) 12%,transparent);color:var(--brand);font-size:16px;
}
.benefit strong{font-size:12px;font-weight:700;display:block}
.benefit small{font-size:11px;color:var(--muted)}

/* Sections */
.section{padding:56px 0}
.section-head{display:flex;align-items:end;justify-content:space-between;gap:18px;margin-bottom:28px}
.kicker{font-size:10px;text-transform:uppercase;letter-spacing:.18em;color:var(--brand);font-weight:800;display:block}
.section h2{font-size:clamp(28px,3.4vw,40px);font-weight:800;line-height:1.12;letter-spacing:-.035em;margin:8px 0 0}
.sub{font-size:13px;color:var(--muted);margin:8px 0 0}
.link{font-size:12px;font-weight:700;border-bottom:1.5px solid var(--brand);padding-bottom:3px;white-space:nowrap;transition:.2s}
.link:hover{color:var(--brand)}

/* Categories */
.categories{display:grid;grid-template-columns:repeat(6,1fr);gap:14px}
.category{
  border:1px solid var(--line);background:var(--surface);border-radius:22px;
  padding:26px 12px;text-align:center;transition:.3s var(--ease);
}
.category:hover{transform:translateY(-6px);border-color:color-mix(in srgb,var(--brand) 50%,var(--line));box-shadow:var(--shadow-md)}
.category i{
  width:58px;height:58px;margin:0 auto 14px;border-radius:18px;
  background:var(--surface-2);color:var(--brand);display:grid;place-items:center;
  font-size:21px;transition:.3s var(--ease);
}
.category:hover i{background:var(--brand);color:#fff;transform:scale(1.06)}
.category strong{font-size:13px;font-weight:700;display:block}
.category small{font-size:10px;color:var(--muted);display:block;margin-top:3px}

/* Toolbar & Products */
.toolbar{display:flex;justify-content:space-between;align-items:center;gap:14px;margin-bottom:24px;flex-wrap:wrap}
.filters{display:flex;gap:8px;flex-wrap:wrap}
.filter{
  border:1px solid var(--line);background:var(--surface);border-radius:999px;
  padding:9px 19px;font-size:11px;font-weight:700;color:var(--muted);transition:.2s;
}
.filter.active,.filter:hover{background:var(--ink);border-color:var(--ink);color:var(--bg)}
.sort{
  border:1px solid var(--line);border-radius:999px;background:var(--surface);
  padding:9px 18px;font-size:11px;font-weight:600;outline:0;cursor:pointer;
}
.products{display:grid;grid-template-columns:repeat(4,1fr);gap:22px}
.product{
  background:var(--surface);border:1px solid var(--line);border-radius:24px;
  overflow:hidden;display:flex;flex-direction:column;transition:.35s var(--ease);min-width:0;
}
.product:hover{transform:translateY(-7px);box-shadow:var(--shadow-md);border-color:transparent}
.photo{aspect-ratio:4/4.5;position:relative;overflow:hidden;background:var(--surface-2)}
.photo img{width:100%;height:100%;object-fit:cover;transition:transform .7s var(--ease)}
.product:hover .photo img{transform:scale(1.07)}
.badges{position:absolute;top:12px;left:12px;display:flex;gap:6px;flex-wrap:wrap;z-index:2}
.tag{
  background:rgba(255,255,255,.92);color:#121417;border-radius:999px;
  padding:5px 10px;font-size:9px;font-weight:800;letter-spacing:.07em;backdrop-filter:blur(8px);
}
.tag.sale{background:var(--brand);color:#fff}
.wish{
  position:absolute;right:12px;top:12px;width:36px;height:36px;border:0;border-radius:50%;
  background:rgba(255,255,255,.9);color:#2c3138;display:grid;place-items:center;
  backdrop-filter:blur(8px);box-shadow:0 4px 12px rgba(0,0,0,.08);transition:.2s;z-index:2;
}
.wish:hover{transform:scale(1.1)}
.wish.on{color:var(--brand)}
.quick-add{
  position:absolute;left:12px;right:12px;bottom:12px;z-index:2;
  border:0;border-radius:14px;background:rgba(18,20,23,.9);color:#fff;
  padding:11px;font-size:11px;font-weight:700;backdrop-filter:blur(10px);
  display:flex;align-items:center;justify-content:center;gap:8px;
  opacity:0;transform:translateY(10px);transition:.28s var(--ease);
}
.product:hover .quick-add{opacity:1;transform:translateY(0)}
.quick-add:hover{background:var(--brand)}
.info{padding:16px 18px 18px;display:flex;flex-direction:column;flex:1}
.cat{font-size:9px;color:var(--muted);text-transform:uppercase;letter-spacing:.14em;font-weight:700}
.name{font-size:14px;font-weight:700;margin:5px 0 6px;line-height:1.35}
.rating{font-size:10px;color:#e5a63e;display:flex;align-items:center;gap:5px}
.rating span{color:var(--muted);font-weight:500}
.price-row{display:flex;align-items:baseline;gap:8px;margin-top:auto;padding-top:10px}
.price{font-size:18px;font-weight:800;letter-spacing:-.4px}
.old{font-size:12px;color:var(--muted);text-decoration:line-through}
.empty{
  grid-column:1/-1;text-align:center;padding:56px 24px;
  background:var(--surface);border:1px dashed var(--line);border-radius:22px;color:var(--muted);
}

/* Editorial */
.editorial{display:grid;grid-template-columns:1.2fr 1fr;gap:22px}
.editorial-card{
  height:370px;position:relative;overflow:hidden;border-radius:28px;
  background:#1c2120;box-shadow:var(--shadow-sm);
}
.editorial-card img{width:100%;height:100%;object-fit:cover;transition:transform .8s var(--ease)}
.editorial-card:hover img{transform:scale(1.06)}
.editorial-card::after{
  content:"";position:absolute;inset:0;
  background:linear-gradient(0deg,rgba(10,14,14,.84) 0%,rgba(10,14,14,.18) 55%,transparent 100%);
}
.editorial-copy{position:absolute;z-index:1;bottom:32px;left:34px;color:#fff}
.editorial-copy small{font-size:10px;text-transform:uppercase;letter-spacing:.18em;color:var(--gold);font-weight:700}
.editorial-copy h3{font-size:32px;font-weight:800;letter-spacing:-.025em;margin:8px 0}
.editorial-copy span{font-size:12px;font-weight:600;border-bottom:1px solid rgba(255,255,255,.6);padding-bottom:3px}

/* Deal */
.deal{
  background:var(--surface);border:1px solid var(--line);border-radius:32px;
  display:grid;grid-template-columns:1.05fr 1fr;overflow:hidden;
  min-height:420px;box-shadow:var(--shadow-md);
}
.deal-copy{padding:52px 8%;display:flex;flex-direction:column;align-items:flex-start;justify-content:center}
.deal-copy h2{font-size:clamp(32px,4vw,48px);font-weight:80
