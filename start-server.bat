@echo off
setlocal
pushd "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found. Install Node.js, then reopen this file.
  pause
  popd
  exit /b 1
)

echo Starting CompanyFinder India at http://localhost:8000/
echo Leave this window open while you use the site. Press Ctrl+C to stop the server.
node -e "const http=require('http'),fs=require('fs'),path=require('path');const root=process.cwd();http.createServer((req,res)=>{let pathname;try{pathname=decodeURIComponent(new URL(req.url,'http://localhost').pathname)}catch{res.writeHead(400).end('Bad request');return}const file=path.resolve(root,'.'+(pathname==='/'?'/index.html':pathname));if(file!==root&&!file.startsWith(root+path.sep)){res.writeHead(403).end('Forbidden');return}fs.readFile(file,(err,data)=>{if(err){res.writeHead(404,{'Content-Type':'text/plain; charset=utf-8'}).end('Not found');return}const type=path.extname(file)==='.html'?'text/html; charset=utf-8':path.extname(file)==='.csv'?'text/csv; charset=utf-8':'application/octet-stream';res.writeHead(200,{'Content-Type':type});res.end(data)})}).listen(8000,'127.0.0.1')"

echo.
echo The local server has stopped.
pause
popd
