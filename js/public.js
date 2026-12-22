(() => {
 const target=document.getElementById('post-list'); document.getElementById('year').textContent=new Date().getFullYear();
 const cfg=window.MJ_CONFIG||{};
 if(!window.supabase||!cfg.supabaseUrl||cfg.supabaseUrl.startsWith('YOUR_')||!cfg.supabaseAnonKey||cfg.supabaseAnonKey.startsWith('YOUR_')){target.innerHTML='<p class="empty-state">Posts will appear here after the administrator connects the website to its content database.</p>';return;}
 const db=window.supabase.createClient(cfg.supabaseUrl,cfg.supabaseAnonKey);
 const esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 async function load(){const {data,error}=await db.from('posts').select('id,title,category,body,image_url,created_at').eq('published',true).order('created_at',{ascending:false});if(error){target.innerHTML='<p class="empty-state">Posts could not be loaded right now. Please try again later.</p>';return;}if(!data.length){target.innerHTML='<p class="empty-state">There are no published posts yet. Please check back soon.</p>';return;}target.innerHTML=data.map(p=>`<article class="post-card">${p.image_url?`<img src="${esc(p.image_url)}" alt="${esc(p.title)}">`:''}<div class="post-content"><span class="post-category">${esc(p.category)}</span><h2>${esc(p.title)}</h2><p>${esc(p.body)}</p><small>${new Date(p.created_at).toLocaleDateString()}</small><a class="post-contact" href="https://wa.me/2348034346934?text=${encodeURIComponent('Hello, I am enquiring about: '+p.title)}" target="_blank" rel="noopener">Enquire on WhatsApp ↗</a></div></article>`).join('');}
 load();
})();
