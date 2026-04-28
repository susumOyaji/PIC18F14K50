const http = require('http');
const { exec } = require('child_process');
const fs = require('fs');
const path = require('path');

const PORT = 3000;

const server = http.createServer((req, res) => {
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');

    if (req.method === 'OPTIONS') {
        res.writeHead(204);
        res.end();
        return;
    }

    // ファイル一覧取得API (?target=pic18 または ?target=pico)
    if (req.method === 'GET' && req.url.startsWith('/api/files')) {
        const urlObj = new URL(req.url, `http://${req.headers.host}`);
        const target = urlObj.searchParams.get('target') || 'pic18';
        
        let targetDir = path.join(__dirname, 'target_firmware');
        if (target === 'pico') {
            targetDir = __dirname; // Picoの場合はルートディレクトリ
        }

        fs.readdir(targetDir, (err, files) => {
            if (err) {
                res.writeHead(500);
                res.end(JSON.stringify([]));
                return;
            }
            // .cファイルのみ抽出し、ビルドディレクトリ等の除外
            const cFiles = files.filter(f => f.endsWith('.c'));
            res.writeHead(200, { 'Content-Type': 'application/json; charset=utf-8' });
            res.end(JSON.stringify(cFiles));
        });
        return;
    }

    // ビルドAPIエンドポイント
    if (req.method === 'POST' && req.url.startsWith('/api/build')) {
        res.writeHead(200, {
            'Content-Type': 'text/plain; charset=utf-8',
            'Transfer-Encoding': 'chunked'
        });

        let command = '';
        if (req.url.startsWith('/api/build/pic18')) {
            // URLからファイル名を取得 (?file=main.c)
            const urlObj = new URL(req.url, `http://${req.headers.host}`);
            const queryFile = urlObj.searchParams.get('file') || 'main.c';
            
            // ディレクトリトラバーサル対策
            const safeFile = path.basename(queryFile);
            if (!safeFile.endsWith('.c')) {
                res.end(`エラー: 不正なファイル形式です (${safeFile})\n`);
                return;
            }
            
            const outFile = safeFile.replace('.c', '.hex');
            command = `"C:\\Program Files\\Microchip\\xc8\\v3.10\\bin\\xc8-cc.exe" -mcpu=18F14K50 -mdfp="C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8" target_firmware/${safeFile} -o target_firmware/${outFile}`;
            res.write(`[INFO] 対象ファイル: target_firmware/${safeFile} をビルドします...\n`);
        } else if (req.url.startsWith('/api/build/pico')) {
            // URLからファイル名を取得 (?file=PIC18F14K50.c)
            const urlObj = new URL(req.url, `http://${req.headers.host}`);
            const queryFile = urlObj.searchParams.get('file') || 'PIC18F14K50.c';
            const safeFile = path.basename(queryFile);
            
            if (!safeFile.endsWith('.c')) {
                res.end(`エラー: 不正なファイル形式です (${safeFile})\n`);
                return;
            }

            // CMakeLists.txt のターゲット名とソースを書き換える
            const cmakePath = path.join(__dirname, 'CMakeLists.txt');
            try {
                let cmakeContent = fs.readFileSync(cmakePath, 'utf8');
                
                // 現在のターゲット名を取得
                const match = cmakeContent.match(/add_executable\(\s*([a-zA-Z0-9_-]+)\s+/);
                if (match) {
                    const oldTarget = match[1];
                    const newTarget = safeFile.replace('.c', '');
                    
                    // ファイル全体で旧ターゲット名を新ターゲット名に置換
                    const targetRegex = new RegExp(oldTarget, 'g');
                    cmakeContent = cmakeContent.replace(targetRegex, newTarget);
                    
                    // add_executable行のソースファイル名も確実に上書き
                    cmakeContent = cmakeContent.replace(
                        new RegExp(`add_executable\\(\\s*${newTarget}\\s+[^)]+\\)`),
                        `add_executable(${newTarget} ${safeFile} )`
                    );
                    
                    fs.writeFileSync(cmakePath, cmakeContent, 'utf8');
                    res.write(`[INFO] CMakeLists.txt のターゲットを ${newTarget} に更新しました。\n`);
                }
            } catch (err) {
                res.end(`エラー: CMakeLists.txt の更新に失敗しました。\n詳細: ${err.message}\n`);
                return;
            }

            const userProfile = process.env.USERPROFILE;
            command = `"${userProfile}\\.pico-sdk\\ninja\\v1.12.1\\ninja.exe" -C build`;
            res.write(`[INFO] 対象ファイル: ${safeFile} (Picoファームウェア) をビルドします...\n`);
        } else {
            res.end('Unknown target\n');
            return;
        }

        const buildProcess = exec(command, { cwd: __dirname });

        buildProcess.stdout.on('data', (data) => res.write(data));
        buildProcess.stderr.on('data', (data) => res.write(data));

        buildProcess.on('close', (code) => {
            res.write(`\nプロセス終了 (終了コード: ${code})`);
            res.end();
        });
        return;
    }

    // Webページの配信機能
    if (req.method === 'GET') {
        let filePath = req.url === '/' ? '/index.html' : req.url;
        let extname = path.extname(filePath);
        let contentType = 'text/html';
        
        switch (extname) {
            case '.js': contentType = 'text/javascript'; break;
            case '.css': contentType = 'text/css'; break;
            case '.png': contentType = 'image/png'; break;
            case '.hex': contentType = 'text/plain'; break;
            case '.uf2': contentType = 'application/octet-stream'; break;
        }

        fs.readFile(path.join(__dirname, filePath), (err, content) => {
            if (err) {
                res.writeHead(404);
                res.end('File not found');
            } else {
                res.writeHead(200, { 'Content-Type': contentType });
                res.end(content, 'utf-8');
            }
        });
    }
});

server.listen(PORT, () => {
    console.log(`\n===========================================`);
    console.log(` 🚀 ローカルサーバーが起動しました`);
    console.log(` ブラウザで以下にアクセスしてください:`);
    console.log(` http://localhost:${PORT}`);
    console.log(`===========================================\n`);
});
