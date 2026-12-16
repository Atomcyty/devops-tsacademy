#!/usr/bin/env bash
# Fomdibic-Tom Nig Ltd - website generator. Run: bash build-site.sh
set -e
PROJECT="$HOME/DevopsTraining/fomdibic-site"
mkdir -p "$PROJECT/site/css" "$PROJECT/site/js" "$PROJECT/site/img"
cd "$PROJECT"

# ---------- Docker files ----------
cat > Dockerfile <<'EOF'
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://localhost/ >/dev/null || exit 1
EOF

cat > nginx.conf <<'EOF'
server {
  listen 80;
  server_name _;
  root /usr/share/nginx/html;
  index index.html;
  gzip on;
  gzip_types text/css application/javascript image/svg+xml;
  add_header X-Content-Type-Options nosniff;
  location ~* \.(css|js|svg|jpg|jpeg|png|webp)$ { expires 1h; }
  location / { try_files $uri $uri/ =404; }
}
EOF

cat > docker-compose.yml <<'EOF'
services:
  web:
    build: .
    container_name: fomdibic-site
    ports:
      - "8090:80"
    restart: unless-stopped
EOF

printf '.git\n*.md\nbuild-site.sh\ndocker-compose.yml\n' > .dockerignore

# ---------- HTML ----------
cat > site/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Fomdibic-Tom Nig Ltd | Construction and General Contracting</title>
<meta name="description" content="Fomdibic-Tom Nig Ltd builds homes, commercial properties and civil works across Nigeria.">
<link rel="icon" href="img/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<header class="top">
  <div class="wrap bar">
    <a href="#home"><img class="logo" src="img/logo.svg" alt="Fomdibic-Tom Nig Ltd"></a>
    <button class="burger" aria-label="Menu" aria-expanded="false">&#9776;</button>
    <nav id="nav">
      <a href="#about">About</a><a href="#services">Services</a><a href="#projects">Projects</a><a href="#team">Directors</a>
      <a class="btn" href="#contact">Get a quote</a>
    </nav>
  </div>
</header>

<section id="home" class="slider" aria-label="Featured work">
  <div class="slide" style="background-image:url(img/slide1.svg)"><div class="cap"><h1>We build what lasts</h1><p>Residential and commercial construction, delivered on schedule and on budget.</p><a class="btn" href="#contact">Request a quote</a></div></div>
  <div class="slide" style="background-image:url(img/slide2.svg)"><div class="cap"><h1>From foundation to finishing</h1><p>One contractor managing every stage of your project.</p><a class="btn" href="#services">See our services</a></div></div>
  <div class="slide" style="background-image:url(img/slide3.svg)"><div class="cap"><h1>Roads, drainage and civil works</h1><p>Infrastructure built to carry the load for decades.</p><a class="btn" href="#projects">View our projects</a></div></div>
  <button class="arrow prev" aria-label="Previous slide">&#10094;</button>
  <button class="arrow next" aria-label="Next slide">&#10095;</button>
  <div class="dots"></div>
</section>

<!-- EDIT: placeholder figures, replace with your real numbers -->
<div class="stats"><div class="wrap">
  <div><b>10+</b>Years of experience</div><div><b>50+</b>Projects delivered</div>
  <div><b>30+</b>Skilled site staff</div><div><b>Zero</b>Compromise on safety</div>
</div></div>

<section id="about"><div class="wrap split">
  <div>
    <h2>A contractor you can hold to its word</h2>
    <p class="lead">Fomdibic-Tom Nig Ltd is a Nigerian construction and general contracting company. We price jobs honestly, keep clients informed at every stage, and hand over work that passes inspection the first time.</p>
    <p class="lead" style="margin-top:14px">Our team combines site engineers, skilled tradespeople and project managers, so one company is accountable from the first survey to the final handover.</p>
  </div>
  <img src="img/project2.svg" alt="Building under construction">
</div></section>

<section id="services" class="mist"><div class="wrap">
  <h2>What we build</h2>
  <div class="svc">
    <div><h3>Building construction</h3><p>Houses, estates, offices and commercial properties built to approved drawings.</p></div>
    <div><h3>Civil and road works</h3><p>Roads, drainage, culverts, fencing and site development.</p></div>
    <div><h3>Renovation and remodelling</h3><p>Upgrades and repairs that keep the structure sound and the budget under control.</p></div>
    <div><h3>Project management</h3><p>Scheduling, supervision and reporting so you always know where the project stands.</p></div>
    <div><h3>Procurement and general supplies</h3><p>Materials and equipment sourced from vetted suppliers at fair prices.</p></div>
    <div><h3>Surveys and estimates</h3><p>Site assessment and a clear bill of quantities before any work begins.</p></div>
  </div>
</div></section>

<section id="projects"><div class="wrap">
  <h2>Recent projects</h2>
  <!-- EDIT: replace the three sample images with real project photos -->
  <div class="proj">
    <figure><img src="img/project1.svg" alt="Residential estate"><figcaption>Residential estate</figcaption></figure>
    <figure><img src="img/project2.svg" alt="Commercial complex"><figcaption>Commercial complex</figcaption></figure>
    <figure><img src="img/project3.svg" alt="Road and drainage works"><figcaption>Road and drainage works</figcaption></figure>
  </div>
</div></section>

<section id="team" class="mist"><div class="wrap">
  <h2>Meet the directors</h2>
  <div class="team">
    <div class="dir"><img src="img/director1.svg" alt="Portrait of Mr. Fomdibic"><div><h3>Mr. Fomdibic</h3><p>Managing Director</p><p>Leads company strategy, major contracts and client relationships.</p></div></div>
    <div class="dir"><img src="img/director2.svg" alt="Portrait of Mrs. Tom"><div><h3>Mrs. Tom</h3><p>Executive Director</p><p>Oversees operations, procurement and site delivery.</p></div></div>
  </div>
</div></section>

<section id="contact"><div class="wrap contact">
  <div>
    <h2>Tell us about your project</h2>
    <p class="lead">Send the location, type of work and your timeline. We reply with a site visit date and an estimate.</p>
    <!-- EDIT: replace with your real details -->
    <p style="margin-top:18px"><b>Phone:</b> +234 000 000 0000<br><b>Email:</b> info@fomdibic-tom.com.ng<br><b>Office:</b> Your office address, Nigeria</p>
  </div>
  <form action="mailto:info@fomdibic-tom.com.ng" method="post" enctype="text/plain">
    <input name="name" placeholder="Your name" aria-label="Your name" required>
    <input name="phone" type="tel" placeholder="Phone number" aria-label="Phone number">
    <textarea name="message" rows="5" placeholder="Describe your project" aria-label="Describe your project" required></textarea>
    <button class="btn" type="submit">Send enquiry</button>
  </form>
</div></section>

<footer><div class="wrap">&copy; <span id="yr"></span> Fomdibic-Tom Nig Ltd. All rights reserved.</div></footer>
<script src="js/main.js"></script>
</body>
</html>
EOF

# ---------- CSS ----------
cat > site/css/style.css <<'EOF'
*{box-sizing:border-box;margin:0}
:root{--navy:#0b1f3a;--blue:#17407a;--gold:#c9a24a;--ink:#16202e;--mist:#eef1f6}
html{scroll-behavior:smooth;scroll-padding-top:76px}
body{font:17px/1.6 system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;color:var(--ink);background:#fff}
h1,h2,h3{font-family:Georgia,"Times New Roman",serif;line-height:1.15;color:var(--navy)}
img{max-width:100%;display:block}
:focus-visible{outline:3px solid var(--gold);outline-offset:3px}
.wrap{max-width:1120px;margin:0 auto;padding:0 20px}
.top{position:sticky;top:0;z-index:20;background:#fff;border-bottom:3px solid var(--gold)}
.bar{display:flex;align-items:center;justify-content:space-between;height:72px}
.logo{height:46px}
nav{display:flex;gap:26px;align-items:center}
nav a{color:var(--navy);text-decoration:none;font-weight:600}
nav a:hover{color:var(--blue)}
.btn{display:inline-block;background:var(--gold);color:var(--navy)!important;padding:12px 22px;font:inherit;font-weight:700;text-decoration:none;border:0;cursor:pointer}
.btn:hover{background:#dcb85f}
.burger{display:none;background:none;border:0;font-size:28px;color:var(--navy);cursor:pointer}

.slider{position:relative;height:min(78vh,620px);min-height:420px;background:var(--navy);overflow:hidden}
.slide{position:absolute;inset:0;background-size:cover;background-position:center;opacity:0;transition:opacity .9s}
.slide.on{opacity:1}
.slide::after{content:"";position:absolute;inset:0;background:linear-gradient(90deg,rgba(11,31,58,.92),rgba(11,31,58,.15))}
.cap{position:absolute;z-index:2;left:max(20px,calc((100% - 1120px)/2 + 20px));right:20px;bottom:18%;max-width:560px;color:#fff}
.cap h1{color:#fff;font-size:clamp(34px,6vw,60px);margin-bottom:14px}
.cap p{font-size:19px;margin-bottom:24px;color:#dbe4f2}
.arrow{position:absolute;z-index:3;top:50%;transform:translateY(-50%);width:48px;height:48px;border:2px solid var(--gold);background:rgba(11,31,58,.6);color:#fff;font-size:20px;cursor:pointer}
.prev{left:12px}.next{right:12px}
.dots{position:absolute;z-index:3;bottom:20px;left:0;right:0;display:flex;gap:10px;justify-content:center}
.dots button{width:34px;height:5px;border:0;background:rgba(255,255,255,.45);cursor:pointer}
.dots button.on{background:var(--gold)}

.stats{background:var(--navy);color:#dbe4f2;padding:34px 0}
.stats .wrap{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.stats b{display:block;font:700 36px Georgia,serif;color:var(--gold)}

section{padding:84px 0}
.mist{background:var(--mist)}
h2{font-size:clamp(28px,4vw,40px);margin-bottom:18px}
.lead{max-width:62ch}
.split{display:grid;grid-template-columns:1.1fr .9fr;gap:48px;align-items:center}
.svc{display:grid;grid-template-columns:repeat(2,1fr);gap:0 48px;margin-top:30px}
.svc div{padding:20px 0;border-top:2px solid var(--navy)}
.svc h3{font-size:22px;margin-bottom:6px}
.proj{display:grid;grid-template-columns:2fr 1fr;grid-auto-rows:240px;gap:18px;margin-top:30px}
.proj figure{position:relative;overflow:hidden;background:var(--navy)}
.proj figure:first-child{grid-row:span 2}
.proj img{width:100%;height:100%;object-fit:cover;transition:transform .5s}
.proj figure:hover img{transform:scale(1.04)}
.proj figcaption{position:absolute;left:0;bottom:0;background:var(--gold);color:var(--navy);padding:8px 14px;font-weight:700}
.team{display:grid;grid-template-columns:repeat(2,1fr);gap:40px;margin-top:30px}
.dir{display:flex;gap:22px;align-items:center}
.dir img{width:150px;height:150px;border-radius:50%;border:4px solid var(--gold);object-fit:cover;flex:none}
.dir h3{font-size:24px}
.dir p{color:#44546b}
.dir p:nth-of-type(1){font-weight:700;color:var(--blue);margin-bottom:6px}
.contact{display:grid;grid-template-columns:1fr 1fr;gap:48px}
form{display:grid;gap:12px}
input,textarea{font:inherit;padding:12px;border:2px solid #c6cfdd;width:100%;background:#fff}
input:focus,textarea:focus{border-color:var(--navy);outline:0}
footer{background:var(--navy);color:#b9c6da;padding:28px 0;font-size:15px}

@media(max-width:820px){
  .burger{display:block}
  nav{display:none;position:absolute;top:75px;left:0;right:0;background:#fff;flex-direction:column;align-items:flex-start;padding:20px;gap:16px;border-bottom:3px solid var(--gold)}
  nav.open{display:flex}
  .split,.svc,.team,.contact{grid-template-columns:1fr}
  .stats .wrap{grid-template-columns:1fr 1fr}
  .proj{grid-template-columns:1fr}
  .proj figure:first-child{grid-row:auto}
  section{padding:56px 0}
  .dir{flex-direction:column;text-align:center}
  .arrow{display:none}
}
@media(prefers-reduced-motion:reduce){*{transition:none!important;scroll-behavior:auto!important}}
EOF

# ---------- JavaScript ----------
cat > site/js/main.js <<'EOF'
(function () {
  var nav = document.getElementById('nav');
  var burger = document.querySelector('.burger');
  burger.addEventListener('click', function () {
    var open = nav.classList.toggle('open');
    burger.setAttribute('aria-expanded', open);
  });
  nav.addEventListener('click', function (e) {
    if (e.target.tagName === 'A') nav.classList.remove('open');
  });

  var slides = document.querySelectorAll('.slide');
  var dots = document.querySelector('.dots');
  var index = 0, timer;
  slides.forEach(function (_, n) {
    var b = document.createElement('button');
    b.setAttribute('aria-label', 'Go to slide ' + (n + 1));
    b.onclick = function () { go(n); };
    dots.appendChild(b);
  });
  function go(n) {
    index = (n + slides.length) % slides.length;
    slides.forEach(function (s, k) {
      s.classList.toggle('on', k === index);
      dots.children[k].classList.toggle('on', k === index);
    });
    restart();
  }
  function restart() {
    clearInterval(timer);
    if (!matchMedia('(prefers-reduced-motion:reduce)').matches) {
      timer = setInterval(function () { go(index + 1); }, 6000);
    }
  }
  document.querySelector('.prev').onclick = function () { go(index - 1); };
  document.querySelector('.next').onclick = function () { go(index + 1); };
  var hero = document.querySelector('.slider');
  hero.addEventListener('mouseenter', function () { clearInterval(timer); });
  hero.addEventListener('mouseleave', restart);
  document.getElementById('yr').textContent = new Date().getFullYear();
  go(0);
})();
EOF

# ---------- Images (temporary SVGs, replace with real photos later) ----------
cat > site/img/logo.svg <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 340 80" role="img" aria-label="Fomdibic-Tom Nig Ltd"><path d="M40 4L72 22V58L40 76L8 58V22Z" fill="#0b1f3a" stroke="#c9a24a" stroke-width="4"/><path d="M22 57V33H38M22 45H35" stroke="#c9a24a" stroke-width="5" fill="none"/><path d="M42 33H60M51 33V57" stroke="#c9a24a" stroke-width="5" fill="none"/><text x="86" y="40" font-family="Georgia,serif" font-size="28" font-weight="700" fill="#0b1f3a">FOMDIBIC-TOM</text><text x="87" y="62" font-family="Arial,sans-serif" font-size="11" letter-spacing="3" fill="#a8842f">NIG LTD  CONSTRUCTION</text></svg>
EOF

cat > site/img/favicon.svg <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><path d="M32 3L58 18V46L32 61L6 46V18Z" fill="#0b1f3a" stroke="#c9a24a" stroke-width="3"/><text x="32" y="40" text-anchor="middle" font-family="Georgia,serif" font-weight="700" font-size="22" fill="#c9a24a">FT</text></svg>
EOF

HEAD='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1600 700" preserveAspectRatio="xMidYMid slice"><defs><linearGradient id="g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#0b1f3a"/><stop offset="1" stop-color="#1c4d8f"/></linearGradient></defs><rect width="1600" height="700" fill="url(#g)"/>'

echo "$HEAD"'<g fill="#0b1f3a" stroke="#c9a24a" stroke-width="3"><rect x="900" y="300" width="120" height="400"/><rect x="1040" y="190" width="150" height="510"/><rect x="1210" y="350" width="100" height="350"/><rect x="1330" y="250" width="130" height="450"/><rect x="1480" y="430" width="120" height="270"/></g><path d="M1040 260H1190M1040 330H1190M1040 400H1190M1040 470H1190M1040 540H1190M1040 610H1190" stroke="#c9a24a" stroke-width="2" opacity=".6"/></svg>' > site/img/slide1.svg

echo "$HEAD"'<g stroke="#c9a24a" stroke-width="4" fill="none"><path d="M1150 700V140M1190 700V140M1150 220H1190M1150 300H1190M1150 380H1190M1150 460H1190M1150 540H1190M1150 620H1190"/><path d="M850 140H1500M1170 140V90M1170 90L850 140M1170 90L1500 140M900 140V300"/><rect x="880" y="300" width="40" height="30" fill="#c9a24a"/><rect x="700" y="420" width="260" height="280"/><path d="M700 490H960M700 560H960M700 630H960M830 420V700"/></g></svg>' > site/img/slide2.svg

echo "$HEAD"'<rect y="540" width="1600" height="160" fill="#0a1a30"/><g stroke="#c9a24a" stroke-width="3" fill="none"><path d="M950 520V230M1350 520V230M950 230L700 520M950 230L1200 520M1350 230L1100 520M1350 230L1600 520"/><path d="M600 520H1600" stroke-width="10"/></g></svg>' > site/img/slide3.svg

for pair in "1:#0b1f3a" "2:#17407a" "3:#10294a"; do
  n=${pair%%:*}; c=${pair##*:}
  cat > site/img/project$n.svg <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" preserveAspectRatio="xMidYMid slice"><rect width="800" height="500" fill="$c"/><g fill="none" stroke="#c9a24a" stroke-width="4"><rect x="200" y="160" width="400" height="260"/><path d="M180 160L400 60L620 160M200 250H600M200 340H600M400 160V420"/></g><text x="400" y="465" text-anchor="middle" font-family="Arial,sans-serif" font-size="22" fill="#c9a24a">Sample project photo</text></svg>
EOF
done

for pair in "1:#0b1f3a" "2:#7a5c14"; do
  n=${pair%%:*}; c=${pair##*:}
  cat > site/img/director$n.svg <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400"><rect width="400" height="400" fill="#e6ebf3"/><circle cx="200" cy="155" r="72" fill="$c"/><path d="M60 400C60 290 130 245 200 245S340 290 340 400Z" fill="$c"/><path d="M175 245L200 300L225 245Z" fill="#c9a24a"/></svg>
EOF
done

# ---------- Build and run ----------
docker build -t fomdibic-site:v1 .
docker rm -f fomdibic-site >/dev/null 2>&1 || true
docker run -d --name fomdibic-site --restart unless-stopped -p 8090:80 fomdibic-site:v1
sleep 2

echo; echo "Checking files (want 200 on every line):"
for f in / /css/style.css /js/main.js /img/logo.svg /img/slide1.svg /img/director1.svg /img/director2.svg /img/project1.svg; do
  printf '%-22s' "$f"; curl -s -o /dev/null -w '%{http_code}\n' "localhost:8090$f"
done
echo; echo "Done. Open port 8090 from the Ports tab."
find "$PROJECT" -type f | sort
