const{app,BrowserWindow,session}=require('electron');const path=require('path');
function create(){const w=new BrowserWindow({width:1440,height:900,title:'Prancheta Tática',autoHideMenuBar:true,icon:path.join(__dirname,'icon-512.png'),webPreferences:{contextIsolation:true}});w.loadFile(path.join(__dirname,'index.html'))}
app.whenReady().then(()=>{session.defaultSession.setPermissionRequestHandler((wc,perm,cb)=>cb(true));create();app.on('activate',()=>{if(!BrowserWindow.getAllWindows().length)create()})});
app.on('window-all-closed',()=>{if(process.platform!=='darwin')app.quit()});
