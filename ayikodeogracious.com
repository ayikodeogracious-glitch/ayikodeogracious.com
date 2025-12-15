<!DOCTYPE html><html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Ayiko Deogracious | Environmental Engineering Portfolio & Blog</title>
<meta name="description" content="Ayiko Deogracious – Environmental Engineering, Sustainability, Innovations, Research, Articles, and Stories.">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body{margin:0;font-family:Arial,Helvetica,sans-serif;background:#f4f8f6;color:#222}
header{background:linear-gradient(135deg,#1b5e20,#4caf50);color:#fff;padding:50px 20px;text-align:center}
header img{width:170px;height:170px;border-radius:50%;border:5px solid #fff;object-fit:cover}
nav{background:#2e7d32;padding:12px;text-align:center;position:sticky;top:0;z-index:1000}
nav a{color:#fff;margin:0 12px;text-decoration:none;font-weight:bold}
section{padding:45px 20px;max-width:1100px;margin:auto}
h2{color:#1b5e20;border-left:5px solid #4caf50;padding-left:10px}
.post{background:#fff;padding:22px;margin-bottom:25px;border-radius:12px;box-shadow:0 4px 12px rgba(0,0,0,.08)}
.gallery{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:15px}
.gallery img{width:100%;border-radius:12px}
footer{background:#1b5e20;color:#fff;text-align:center;padding:25px}
button{background:#2e7d32;color:#fff;border:none;padding:10px 20px;border-radius:6px;cursor:pointer}
input,textarea{width:100%;padding:10px;margin-bottom:10px;border-radius:6px;border:1px solid #ccc}
.admin{background:#e8f5e9;padding:25px;border-radius:12px}
.hidden{display:none}
</style>
</head>
<body><header>
<img src="profile.jpg" alt="Ayiko Deogracious">
<h1>Ayiko Deogracious</h1>
<p>Environmental Engineering • Sustainability • Innovation • Research • Storytelling</p>
</header><nav>
<a href="#about">About</a>
<a href="#articles">Articles</a>
<a href="#innovations">Innovations</a>
<a href="#stories">Stories</a>
<a href="#gallery">Gallery</a>
<a href="#contact">Contact</a>
<a href="#admin">Admin</a>
</nav><section id="about">
<h2>About Me</h2>
<p>I am <strong>Ayiko Deogracious</strong>, an environmental engineering enthusiast committed to sustainability, research, innovation and community impact.</p>
</section><section id="articles">
<h2>Articles</h2>
<div id="articlesList"></div>
</section><section id="innovations">
<h2>Innovations & Projects</h2>
<div id="innovationsList"></div>
</section><section id="stories">
<h2>Stories & Blog</h2>
<div id="storiesList"></div>
</section><section id="gallery">
<h2>Gallery</h2>
<div class="gallery" id="galleryList"></div>
</section><section id="contact">
<h2>Contact</h2>
<form action="https://formspree.io/f/xbldnqkr" method="POST">
<input name="name" placeholder="Your name" required>
<input name="email" type="email" placeholder="Your email" required>
<textarea name="message" rows="5" placeholder="Message"></textarea>
<button type="submit">Send</button>
</form>
</section><section id="admin" class="admin">
<h2>Admin Dashboard (No Coding Needed)</h2>
<p><strong>Login Password:</strong> ayiko123 (you can change it in code)</p>
<input type="password" id="pass" placeholder="Enter password">
<button onclick="login()">Login</button>
<div id="panel" class="hidden">
<h3>Add Content</h3>
<select id="type">
<option value="articles">Article</option>
<option value="innovations">Innovation</option>
<option value="stories">Story</option>
<option value="gallery">Gallery Image (URL)</option>
</select>
<input id="title" placeholder="Title">
<textarea id="content" placeholder="Content or Image URL"></textarea>
<button onclick="addPost()">Publish</button>
</div>
</section><footer>
<p>© 2025 Ayiko Deogracious | Environmental Engineering</p>
</footer><script>
function login(){
 if(document.getElementById('pass').value==='ayiko123'){
  document.getElementById('panel').classList.remove('hidden');
 }
}

function addPost(){
 const type=document.getElementById('type').value;
 const title=document.getElementById('title').value;
 const content=document.getElementById('content').value;
 let data=JSON.parse(localStorage.getItem(type)||'[]');
 data.push({title,content});
 localStorage.setItem(type,JSON.stringify(data));
 load();
}

function load(){
 ['articles','innovations','stories'].forEach(t=>{
  const box=document.getElementById(t+'List');box.innerHTML='';
  (JSON.parse(localStorage.getItem(t)||'[]')).forEach(p=>{
   box.innerHTML+=`<div class='post'><h3>${p.title}</h3><p>${p.content}</p></div>`;
  });
 });
 const g=document.getElementById('galleryList');g.innerHTML='';
 (JSON.parse(localStorage.getItem('gallery')||'[]')).forEach(i=>{
  g.innerHTML+=`<img src='${i.content}'>`;
 });
}
load();
</script><!-- DISQUS COMMENTS --><script>
var d=document,s=d.createElement('script');
s.src='https://example.disqus.com/embed.js';
s.setAttribute('data-timestamp',+new Date());
(d.head||d.body).appendChild(s);
</script></body>
</html>
