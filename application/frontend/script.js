const menuToggle=document.getElementById("menuToggle");
const navLinks=document.getElementById("navLinks");
if(menuToggle&&navLinks){
 menuToggle.addEventListener("click",()=>{
  const opened=navLinks.classList.toggle("open");
  menuToggle.setAttribute("aria-expanded",String(opened));
 });
 navLinks.querySelectorAll("a").forEach(link=>link.addEventListener("click",()=>{
  navLinks.classList.remove("open");menuToggle.setAttribute("aria-expanded","false");
 }));
}
const year=document.getElementById("year");if(year)year.textContent=new Date().getFullYear();
const backTop=document.getElementById("backTop");
window.addEventListener("scroll",()=>{if(backTop)backTop.style.display=window.scrollY>400?"block":"none";});
if(backTop)backTop.addEventListener("click",()=>window.scrollTo({top:0,behavior:"smooth"}));
