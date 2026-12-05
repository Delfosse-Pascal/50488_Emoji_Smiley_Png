@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set OUTPUT=index.html

rem === Création du fichier HTML complet ===
(
echo ^<!DOCTYPE html^>
echo ^<html lang="fr"^>
echo ^<head^>
echo ^<meta charset="UTF-8"^>
echo ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo ^<title^>Explorateur de Sites – Portfolio Pascal^</title^>
echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
echo ^<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"^>
echo ^<style^>
echo *{margin:0;padding:0;box-sizing:border-box;}
echo body{font-family:"Segoe UI",Tahoma,sans-serif;background:linear-gradient^(45deg,#ff0000,#ff4500,#ff8c00,#ffa500,#ffd700,#ffff00^);background-size:400%% 400%%;animation:gradientShift 5s ease infinite;min-height:100vh;padding:20px;overflow-x:hidden;}
echo .container{max-width:1200px;margin:0 auto;}
echo header{text-align:center;padding:3rem 0;position:relative;}
echo h1{font-size:3.5rem;color:#fff;text-shadow:0 5px 15px rgba^(0,0,0,0.3^);animation:slideDown 1s ease-out,pulse 3s ease-in-out infinite 2s;margin-bottom:0.5rem;}
echo .subtitle{color:#e0e7ff;font-size:1.2rem;animation:fadeIn 1.5s ease-out;}
echo .stats{display:flex;justify-content:center;gap:2rem;margin:2rem 0;flex-wrap:wrap;}
echo .stat-box{background:rgba^(255,255,255,0.15^);backdrop-filter:blur^(10px^);padding:1rem 2rem;border-radius:15px;border:2px solid rgba^(255,255,255,0.2^);animation:bounceIn 1s ease-out;}
echo .stat-box i{font-size:2rem;color:#ffd700;margin-right:0.5rem;animation:rotate 4s linear infinite;}
echo .stat-box span{color:#fff;font-weight:bold;font-size:1.1rem;}
echo .search-container{text-align:center;margin:2rem 0;animation:fadeIn 2s ease-out;}
echo .search-box{width:100%%;max-width:600px;padding:1rem 1.5rem;font-size:1.1rem;border:none;border-radius:50px;background:rgba^(255,255,255,0.95^);box-shadow:0 10px 30px rgba^(0,0,0,0.3^);transition:all 0.3s ease;}
echo .search-box:focus{outline:none;transform:scale^(1.05^);box-shadow:0 15px 40px rgba^(0,0,0,0.4^);}
echo .grid{display:flex;flex-direction:column;gap:1.5rem;padding:2rem 0;max-width:100%%;}
echo .card{background:linear-gradient^(145deg,rgba^(255,255,255,0.95^),rgba^(255,255,255,0.85^)^);border-radius:20px;padding:2rem;box-shadow:0 10px 30px rgba^(0,0,0,0.2^);transition:all 0.4s cubic-bezier^(0.175,0.885,0.32,1.275^);position:relative;overflow:hidden;animation:fadeInUp 0.8s ease-out backwards;width:100%%;}
echo .card::before{content:"";position:absolute;top:-50%%;left:-50%%;width:200%%;height:200%%;background:linear-gradient^(45deg,transparent,rgba^(255,255,255,0.4^),transparent^);transform:rotate^(45deg^);transition:all 0.6s ease;}
echo .card:hover::before{left:100%%;}
echo .card:hover{transform:translateY^(-15px^) scale^(1.03^);box-shadow:0 20px 50px rgba^(0,0,0,0.3^);}
echo .card-header{display:flex;align-items:center;margin-bottom:1rem;gap:1rem;}
echo .card-icon{width:60px;height:60px;border-radius:50%%;background:linear-gradient^(135deg,#667eea,#764ba2^);display:flex;align-items:center;justify-content:center;font-size:1.8rem;color:#fff;box-shadow:0 5px 15px rgba^(102,126,234,0.4^);animation:float 3s ease-in-out infinite;}
echo .folder-name{flex:1;font-size:1.2rem;font-weight:bold;color:#333;}
echo .file-link{display:block;width:100%%;padding:0.8rem 1rem;margin:0.5rem 0;background:linear-gradient^(90deg,#f8f9ff,#e8ebff^);border-radius:12px;text-decoration:none;color:#4a5568;transition:all 0.3s ease;position:relative;overflow:hidden;border-left:4px solid #667eea;box-sizing:border-box;}
echo .file-link::before{content:"";position:absolute;left:0;top:0;height:100%%;width:0;background:linear-gradient^(90deg,#667eea,#764ba2^);transition:width 0.3s ease;z-index:0;}
echo .file-link:hover::before{width:100%%;}
echo .file-link:hover{color:#fff;transform:translateX^(10px^);border-left-color:#ffd700;}
echo .file-link span{position:relative;z-index:1;display:flex;align-items:center;justify-content:center;gap:0.5rem;}
echo .file-link i{font-size:1.2rem;transition:transform 0.3s ease;}
echo .file-link:hover i{transform:rotate^(360deg^);}
echo footer{text-align:center;padding:3rem 0;color:#fff;font-size:1.1rem;animation:fadeIn 3s ease-out;}
echo footer a{color:#ffd700;text-decoration:none;font-weight:bold;transition:all 0.3s ease;}
echo footer a:hover{text-shadow:0 0 10px #ffd700;transform:scale^(1.1^);}
echo .particle{position:fixed;width:10px;height:10px;background:#fff;border-radius:50%%;pointer-events:none;animation:float-particle 10s linear infinite;opacity:0.6;}
echo @keyframes slideDown{from{transform:translateY^(-100px^);opacity:0;}to{transform:translateY^(0^);opacity:1;}}
echo @keyframes gradientShift{0%%%%{background-position:0%% 50%%%%;}25%%%%{background-position:50%% 25%%%%;}50%%%%{background-position:100%% 50%%%%;}75%%%%{background-position:50%% 75%%%%;}100%%%%{background-position:0%% 50%%%%;}}
echo @keyframes fadeIn{from{opacity:0;}to{opacity:1;}}
echo @keyframes fadeInUp{from{transform:translateY^(30px^);opacity:0;}to{transform:translateY^(0^);opacity:1;}}
echo @keyframes bounceIn{0%%%%{transform:scale^(0^);opacity:0;}50%%%%{transform:scale^(1.1^);}100%%%%{transform:scale^(1^);opacity:1;}}
echo @keyframes pulse{0%%%%,100%%%%{transform:scale^(1^);}50%%%%{transform:scale^(1.05^);}}
echo @keyframes float{0%%%%,100%%%%{transform:translateY^(0^);}50%%%%{transform:translateY^(-10px^);}}
echo @keyframes rotate{from{transform:rotate^(0deg^);}to{transform:rotate^(360deg^);}}
echo @keyframes float-particle{0%%%%{transform:translateY^(100vh^) translateX^(0^);opacity:0;}10%%%%{opacity:0.6;}90%%%%{opacity:0.6;}100%%%%{transform:translateY^(-100vh^) translateX^(100px^);opacity:0;}}
echo .card:nth-child^(1^){animation-delay:0.1s;}
echo .card:nth-child^(2^){animation-delay:0.2s;}
echo .card:nth-child^(3^){animation-delay:0.3s;}
echo .card:nth-child^(4^){animation-delay:0.4s;}
echo .card:nth-child^(5^){animation-delay:0.5s;}
echo ^</style^>
echo ^</head^>
echo ^<body^>
echo ^<div class="container"^>
echo ^<header^>
echo ^<h1^>^<i class="fas fa-rocket"^>^</i^> Explorateur de Sites^</h1^>
echo ^<p class="subtitle"^>Découvrez tous mes projets web en un clin d'œil^</p^>
echo ^<div class="stats"^>
echo ^<div class="stat-box"^>^<i class="fas fa-folder"^>^</i^>^<span id="folderCount"^>0^</span^> Dossiers^</div^>
echo ^<div class="stat-box"^>^<i class="fas fa-file-code"^>^</i^>^<span id="fileCount"^>0^</span^> Fichiers^</div^>
echo ^</div^>
echo ^</header^>
echo ^<div class="search-container"^>
echo ^<input type="text" class="search-box" id="searchBox" placeholder="🔍 Rechercher un fichier ou dossier..."^>
echo ^</div^>
echo ^<div class="grid" id="fileGrid"^>
) > "%OUTPUT%"

rem === Compteurs ===
set /a folderCount=0
set /a fileCount=0
set "lastTiroir="
set /a cardIndex=0

rem === Icônes variées pour les dossiers ===
set icons[0]=fas fa-folder-open
set icons[1]=fas fa-briefcase
set icons[2]=fas fa-box
set icons[3]=fas fa-archive
set icons[4]=fas fa-shopping-bag
set icons[5]=fas fa-layer-group
set icons[6]=fas fa-cubes
set icons[7]=fas fa-th-large

rem === Icônes variées pour les fichiers ===
set fileIcons[0]=fas fa-file-code
set fileIcons[1]=fas fa-globe
set fileIcons[2]=fas fa-star
set fileIcons[3]=fas fa-bolt
set fileIcons[4]=fas fa-magic
set fileIcons[5]=fas fa-gem
set fileIcons[6]=fas fa-fire
set fileIcons[7]=fas fa-rocket

rem === Recherche de tous les fichiers .html ===
for /r %%F in (*.html) do (
    if /i not "%%~nxF"=="index.html" (
        set "relpath=%%F"
        set "relpath=!relpath:%cd%\=!"
        for %%A in ("%%~dpF.") do set "tiroir=%%~nxA"
        set "fichier=%%~nxF"
        
        if not "!tiroir!"=="!lastTiroir!" (
            if not "!lastTiroir!"=="" (
                echo ^</div^> >> "%OUTPUT%"
            )
            set /a folderCount+=1
            set /a iconIndex=!folderCount! %% 8
            for %%i in (!iconIndex!) do set "currentIcon=!icons[%%i]!"
            set /a cardIndex+=1
            (
                echo ^<div class="card" data-folder="!tiroir!"^>
                echo ^<div class="card-header"^>
                echo ^<div class="card-icon"^>^<i class="!currentIcon!"^>^</i^>^</div^>
                echo ^<div class="folder-name"^>!tiroir!^</div^>
                echo ^</div^>
            ) >> "%OUTPUT%"
            set "lastTiroir=!tiroir!"
        )
        
        set /a fileCount+=1
        set /a fileIconIndex=!fileCount! %% 8
        for %%i in (!fileIconIndex!) do set "currentFileIcon=!fileIcons[%%i]!"
        
        echo ^<a href="!relpath!" target="_blank" class="file-link" data-filename="!fichier!"^>^<span^>^<i class="!currentFileIcon!"^>^</i^> !fichier!^</span^>^</a^> >> "%OUTPUT%"
    )
)

rem === Fermeture de la dernière carte ===
if not "!lastTiroir!"=="" (
    echo ^</div^> >> "%OUTPUT%"
)

rem === Script JavaScript et pied de page ===
(
echo ^</div^>
echo ^<footer^>
echo ^<p^>Créé avec ^<i class="fas fa-heart" style="color:#ff6b6b;animation:pulse 1.5s ease-in-out infinite;"^>^</i^> par ^<a href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/index.html" target="_blank"^>Pascal^</a^>^</p^>
echo ^</footer^>
echo ^</div^>
echo ^<script^>
echo document.getElementById^('folderCount'^).textContent='!folderCount!';
echo document.getElementById^('fileCount'^).textContent='!fileCount!';
echo const searchBox=document.getElementById^('searchBox'^);
echo const cards=document.querySelectorAll^('.card'^);
echo searchBox.addEventListener^('input',function^(^){
echo const query=this.value.toLowerCase^(^);
echo cards.forEach^(card=^>{
echo const folderName=card.dataset.folder.toLowerCase^(^);
echo const fileLinks=card.querySelectorAll^('.file-link'^);
echo let hasMatch=folderName.includes^(query^);
echo fileLinks.forEach^(link=^>{
echo const fileName=link.dataset.filename.toLowerCase^(^);
echo if^(fileName.includes^(query^)^){hasMatch=true;link.style.display='block';}
echo else{link.style.display='none';}
echo }^);
echo card.style.display=hasMatch?'block':'none';
echo }^);
echo }^);
echo for^(let i=0;i^<20;i++^){
echo const particle=document.createElement^('div'^);
echo particle.className='particle';
echo particle.style.left=Math.random^(^)*100+'%%%%';
echo particle.style.animationDelay=Math.random^(^)*10+'s';
echo particle.style.animationDuration=^(10+Math.random^(^)*5^)+'s';
echo document.body.appendChild^(particle^);
echo }
echo ^</script^>
echo ^</body^>
echo ^</html^>
) >> "%OUTPUT%"

echo.
echo ✅ Index HTML moderne généré avec succès !
echo 📊 Statistiques :
echo    - Dossiers : !folderCount!
echo    - Fichiers HTML : !fileCount!
echo.

endlocal
pause