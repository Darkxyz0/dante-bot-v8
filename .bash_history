        const msg = m.messages[0];
        if (!msg.message || msg.key.fromMe) return;

        const from = msg.key.remoteJid;
        const type = Object.keys(msg.message)[0];
        const body = (type === 'conversation') ? msg.message.conversation : 
                     (type === 'extendedTextMessage') ? msg.message.extendedTextMessage.text : 
                     (type === 'imageMessage') ? msg.message.imageMessage.caption : 
                     (type === 'videoMessage') ? msg.message.videoMessage.caption : '';

        if (!body.startsWith('.')) return;

        const args = body.slice(1).trim().split(/ +/g);
        const cmd = args.shift().toLowerCase();
        const pushname = msg.pushName || "Agente";
        const mention = msg.message.extendedTextMessage?.contextInfo?.mentionedJid?.[0] || null;
        let target = mention ? "@" + mention.split('@')[0] : (args.length > 0 ? args.join(' ') : "si mesmo(a)");
        let nameTarget = target === "si mesmo(a)" ? pushname : target;
        let mentions = mention ? [mention] : [];

        const rdm = Math.floor(Math.random() * 101);
        const topo = "╔═══════ ✧ ⚔️ ✧ ═══════╗\n";
        const rodape = "\n╚═══════ ✧ 🍕 ✧ ═══════╝\n─── *𝕯𝖆𝖓𝖙𝖊 𝕬𝖌𝖊𝖓𝖈𝖞 V8* ───";

        const enviarMedia = async (texto, path, isVid = false) => {
            const danteDiz = rdm > 50 ? "Alvo processado." : "Mantenha a guarda.";
            const legenda = topo + texto + "\\n\\n💬 *Dante:* " + danteDiz + rodape;
            
            if (fs.existsSync(path)) {
                const buffer = fs.readFileSync(path);
                if (isVid) {
                    await client.sendMessage(from, { video: buffer, caption: legenda, mentions, gifPlayback: true });
                } else {
                    await client.sendMessage(from, { image: buffer, caption: legenda, mentions });
                }
            } else {
                // Se o ficheiro não existir, avisa no log e envia só texto
                console.log(\`⚠️ Ficheiro não encontrado: \${path}\`);
                await client.sendMessage(from, { text: legenda, mentions });
            }
        };

        switch(cmd) {
            case 'menu':
                await enviarMedia("*🏢 QUARTEL GENERAL*\\n\\nAgente: " + pushname + "\\n\\n*🌑 AURA*\\n┝ .rankaura .todeolho\\n\\n*🧸 INTERAÇÃO*\\n┝ .matar .chutar .beijo\\n┝ .tapa .sequestrar\\n\\n*📊 STATUS*\\n┝ .gado .lindo .gay", './menu.jpg');
                break;

            case 'lindo':
                const vidLindo = rdm < 50 ? './lindo2.mp4' : './lindo1.mp4';
                await enviarMedia("✨ " + nameTarget + " tem " + rdm + "% de beleza.", vidLindo, true);
                break;

            case 'matar':
                await enviarMedia("⚔️ " + pushname + " eliminou " + target + ".", './matar1.mp4', true);
                break;

            case 'tapa':
                await enviarMedia("💥 " + target + " levou um tapa de " + pushname + "!", './tapa1.mp4', true);
                break;

            case 'beijo':
                await enviarMedia("💋 " + pushname + " beijou " + target + ".", './beijo1.mp4', true);
                break;

            case 'chutar':
                await enviarMedia("👟 " + pushname + " chutou " + target + "!", './chutar1.mp4', true);
                break;

            case 'gado':
                await enviarMedia("🐂 " + nameTarget + " é " + rdm + "% gado.", './gado1.jpg');
                break;

            case 'gay':
                await enviarMedia("🌈 " + nameTarget + " é " + rdm + "% gay.", './gay1.jpg');
                break;

            case 'rankaura':
                await enviarMedia("🏆 *RANK*\\nAlvo: " + nameTarget + "\\nNível: " + rdm + ".000", './rankaura.mp4', true);
                break;
        }
    });
}
startDanteV8().catch(err => console.error(err));
EOF

pm2 restart dante-v8; pm2 logs
cd ~/dante-v8 && pm2 stop dante-v8; cat <<EOF > index.js
const { default: makeWASocket, useMultiFileAuthState, fetchLatestBaileysVersion, makeCacheableSignalKeyStore } = require('@whiskeysockets/baileys');
const pino = require('pino');
const fs = require('fs');

async function startDanteV8() {
    const { state, saveCreds } = await useMultiFileAuthState('auth_info');
    const { version } = await fetchLatestBaileysVersion();
    const client = makeWASocket({
        version,
        logger: pino({ level: 'silent' }),
        auth: { creds: state.creds, keys: makeCacheableSignalKeyStore(state.keys, pino({ level: 'silent' })) },
        browser: ["Dante-V8", "Chrome", "1.0.0"]
    });

    client.ev.on('creds.update', saveCreds);

    client.ev.on('connection.update', (u) => {
        if (u.connection === 'open') console.log('\n\x1b[32m%s\x1b[0m', '🚀 DANTE-V8: IMAGENS E VARIÁVEIS RESTAURADAS!');
        if (u.connection === 'close') startDanteV8();
    });

    client.ev.on('messages.upsert', async m => {
        const msg = m.messages[0];
        if (!msg.message || msg.key.fromMe) return;

        const from = msg.key.remoteJid;
        const type = Object.keys(msg.message)[0];
        const body = (type === 'conversation') ? msg.message.conversation : 
                     (type === 'extendedTextMessage') ? msg.message.extendedTextMessage.text : 
                     (type === 'imageMessage') ? msg.message.imageMessage.caption : 
                     (type === 'videoMessage') ? msg.message.videoMessage.caption : '';

        if (!body.startsWith('.')) return;

        const args = body.slice(1).trim().split(/ +/g);
        const cmd = args.shift().toLowerCase();
        
        // --- DEFINIÇÃO DE VARIÁVEIS ---
        const pushname = msg.pushName || "Agente";
        const mention = msg.message.extendedTextMessage?.contextInfo?.mentionedJid?.[0] || null;
        let target = mention ? "@" + mention.split('@')[0] : (args.length > 0 ? args.join(' ') : "si mesmo(a)");
        let nameTarget = (target === "si mesmo(a)" || target === "@" + mention?.split('@')[0]) ? (mention ? "@" + mention.split('@')[0] : pushname) : target;
        let mentions = mention ? [mention] : [];

        const rdm = Math.floor(Math.random() * 101);
        const danteDiz = rdm > 70 ? "Eficiência máxima." : rdm > 30 ? "Alvo na mira." : "Decepcionante.";
        
        const topo = "╔═══════ ✧ ⚔️ ✧ ═══════╗\n";
        const rodape = "\n╚═══════ ✧ 🍕 ✧ ═══════╝\n─── *𝕯𝖆𝖓𝖙𝖊 𝕬𝖌𝖊𝖓𝖈𝖞 V8* ───";

        const enviar = async (texto, path = null, isVid = false) => {
            let caption = topo + texto + "\\n\\n💬 *Dante:* " + danteDiz + rodape;
            if (path && fs.existsSync(path)) {
                const buffer = fs.readFileSync(path);
                if (isVid) {
                    await client.sendMessage(from, { video: buffer, caption, mentions, gifPlayback: true });
                } else {
                    await client.sendMessage(from, { image: buffer, caption, mentions });
                }
            } else {
                await client.sendMessage(from, { text: caption, mentions });
            }
        };

        switch(cmd) {
            case 'menu':
                await enviar("*🏢 QUARTEL GENERAL*\\n\\nAgente: " + pushname + "\\n\\n*🌑 AURA*\\n┝ .rankaura .todeolho\\n\\n*🧸 INTERAÇÃO*\\n┝ .matar .chutar .beijo\\n┝ .tapa .sequestrar\\n\\n*📊 STATUS*\\n┝ .gado .lindo .gay", './menu.jpg');
                break;
            
            case 'lindo':
                const vidLindo = rdm < 50 ? './lindo2.mp4' : './lindo1.mp4';
                await enviar("✨ " + nameTarget + " tem " + rdm + "% de beleza.", vidLindo, true); 
                break;

            case 'matar': await enviar("⚔️ " + pushname + " eliminou " + target + ".", './matar1.mp4', true); break;
            case 'tapa': await enviar("💥 " + target + " levou um tapa de " + pushname + "!", './tapa1.mp4', true); break;
            case 'beijo': await enviar("💋 " + pushname + " beijou " + target + ".", './beijo1.mp4', true); break;
            case 'chutar': await enviar("👟 " + pushname + " chutou " + target + "!", './chutar1.mp4', true); break;
            case 'gado': await enviar("🐂 " + nameTarget + " é " + rdm + "% gado.", './gado1.jpg'); break;
            case 'gay': await enviar("🌈 " + nameTarget + " é " + rdm + "% gay.", './gay1.jpg'); break;
            case 'rankaura': await enviar("🏆 *RANK*\\nAlvo: " + nameTarget + "\\nNível: " + rdm + ".000", './rankaura.mp4', true); break;
        }
    });
}
startDanteV8().catch(err => console.error(err));
EOF

pm2 restart dante-v8; pm2 logs
cd ~/dante-v8 && pm2 stop dante-v8; cat <<EOF > index.js
const { default: makeWASocket, useMultiFileAuthState, fetchLatestBaileysVersion, makeCacheableSignalKeyStore } = require('@whiskeysockets/baileys');
const pino = require('pino');
const fs = require('fs');

async function startDanteV8() {
    const { state, saveCreds } = await useMultiFileAuthState('auth_info');
    const { version } = await fetchLatestBaileysVersion();
    const client = makeWASocket({
        version,
        logger: pino({ level: 'silent' }),
        auth: { creds: state.creds, keys: makeCacheableSignalKeyStore(state.keys, pino({ level: 'silent' })) },
        browser: ["Dante-V8", "Chrome", "1.0.0"]
    });

    client.ev.on('creds.update', saveCreds);

    client.ev.on('connection.update', (u) => {
        if (u.connection === 'open') console.log('\n\x1b[32m%s\x1b[0m', '🚀 DANTE-V8: AGÊNCIA RESTAURADA COM SUCESSO!');
        if (u.connection === 'close') startDanteV8();
    });

    client.ev.on('messages.upsert', async m => {
        const msg = m.messages[0];
        if (!msg.message || msg.key.fromMe) return;

        const from = msg.key.remoteJid;
        const type = Object.keys(msg.message)[0];
        const body = (type === 'conversation') ? msg.message.conversation : 
                     (type === 'extendedTextMessage') ? msg.message.extendedTextMessage.text : 
                     (type === 'imageMessage') ? msg.message.imageMessage.caption : 
                     (type === 'videoMessage') ? msg.message.videoMessage.caption : '';

        if (!body.startsWith('.')) return;

        const args = body.slice(1).trim().split(/ +/g);
        const cmd = args.shift().toLowerCase();
        
        // --- VARIÁVEIS DE IDENTIFICAÇÃO ---
        const pushname = msg.pushName || "Agente";
        const mention = msg.message.extendedTextMessage?.contextInfo?.mentionedJid?.[0] || null;
        let target = mention ? "@" + mention.split('@')[0] : (args.length > 0 ? args.join(' ') : "si mesmo(a)");
        let nameTarget = target === "si mesmo(a)" ? pushname : target;
        let mentions = mention ? [mention] : [];

        const rdm = Math.floor(Math.random() * 101);
        const danteDiz = rdm > 70 ? "Eficiência máxima." : rdm > 30 ? "Alvo na mira." : "Decepcionante.";
        
        const topo = "╔═══════ ✧ ⚔️ ✧ ═══════╗\n";
        const rodape = "\n╚═══════ ✧ 🍕 ✧ ═══════╝\n─── *𝕯𝖆𝖓𝖙𝖊 𝕬𝖌𝖊𝖓𝖈𝖞 V8* ───";

        // Função para pegar arquivo aleatório (ex: tapa1.mp4, tapa2.mp4)
        const getMedia = (prefix, ext) => {
            const files = fs.readdirSync('./').filter(file => file.startsWith(prefix) && file.endsWith(ext));
            if (files.length === 0) return null;
            return './' + files[Math.floor(Math.random() * files.length)];
        };

        const enviar = async (texto, path = null, isVid = false) => {
            let caption = topo + texto + "\\n\\n💬 *Dante:* " + danteDiz + rodape;
            if (path && fs.existsSync(path)) {
                const buffer = fs.readFileSync(path);
                const mediaType = isVid ? { video: buffer, gifPlayback: true } : { image: buffer };
                await client.sendMessage(from, { ...mediaType, caption, mentions });
            } else {
                await client.sendMessage(from, { text: caption, mentions });
            }
        };

        switch(cmd) {
            case 'menu':
                await enviar("*🏢 QUARTEL GENERAL - DANTE V8*\\n\\nAgente: " + pushname + "\\n\\n*📁 SETORES DISPONÍVEIS:*\\n\\n*🌑 SETOR AURA*\\n┝ Use: .menuaura\\n\\n*🧸 SETOR INTERAÇÃO*\\n┝ Use: .menuinter\\n\\n*📊 SETOR STATUS*\\n┝ Use: .menustatus", './menu.jpg');
                break;

            case 'menuaura':
                await enviar("*🌑 SETOR AURA*\\n\\n┝ .rankaura\\n┝ .statusaura\\n┝ .todeolho", './menu.jpg');
                break;

            case 'menuinter':
                await enviar("*🧸 SETOR INTERAÇÃO*\\n\\n┝ .matar  .chutar  .beijo\\n┝ .tapa   .sequestrar .comer\\n┝ .rosa   .chamego", './menu.jpg');
                break;

            case 'menustatus':
                await enviar("*📊 SETOR STATUS*\\n\\n┝ .gado  .lindo  .gay", './menu.jpg');
                break;
            
            case 'lindo':
                const vidLindo = rdm < 50 ? './lindo2.mp4' : './lindo1.mp4';
                await enviar("✨ " + nameTarget + " possui " + rdm + "% de beleza detectada.", vidLindo, true); 
                break;

            case 'tapa': await enviar("💥 " + pushname + " meteu o tapa em " + target + "!", getMedia('tapa', 'mp4'), true); break;
            case 'beijo': await enviar("💋 " + pushname + " beijou " + target + ".", getMedia('beijo', 'mp4'), true); break;
            case 'matar': await enviar("⚔️ " + target + " foi executado por " + pushname + ".", getMedia('matar', 'mp4'), true); break;
            case 'chutar': await enviar("👟 " + target + " voou com o chute de " + pushname + "!", getMedia('chutar', 'mp4'), true); break;
            case 'gado': await enviar("🐂 " + nameTarget + " é " + rdm + "% gado.", getMedia('gado', 'jpg')); break;
            case 'gay': await enviar("🌈 " + nameTarget + " é " + rdm + "% gay.", getMedia('gay', 'jpg')); break;
            case 'rankaura': await enviar("🏆 *RANK*\\nAlvo: " + nameTarget + "\\nNível: " + rdm + ".000", './rankaura.mp4', true); break;
            case 'todeolho': await enviar("👁️ Vigilância ativa sobre " + target + ".", './todeolho.mp4', true); break;
        }
    });
}
startDanteV8().catch(err => console.error(err));
EOF

pm2 restart dante-v8; pm2 logs
cd ~/dante-v8 && pm2 stop dante-v8; mkdir -p auth_info; cp /sdcard/Download/*.{jpg,mp4} . 2>/dev/null; cat <<EOF > index.js
const { default: makeWASocket, useMultiFileAuthState, fetchLatestBaileysVersion, makeCacheableSignalKeyStore } = require('@whiskeysockets/baileys');
const pino = require('pino');
const fs = require('fs');

async function startDanteV8() {
    const { state, saveCreds } = await useMultiFileAuthState('auth_info');
    const { version } = await fetchLatestBaileysVersion();
    const client = makeWASocket({
        version,
        logger: pino({ level: 'silent' }),
        auth: { creds: state.creds, keys: makeCacheableSignalKeyStore(state.keys, pino({ level: 'silent' })) },
        browser: ["Dante-V8", "Chrome", "1.0.0"]
    });

    client.ev.on('creds.update', saveCreds);

    // --- BOAS-VINDAS ---
    client.ev.on('group-participants.update', async (anu) => {
        if (anu.action === 'add') {
            const from = anu.id;
            const topo = "╔═══════ ✧ ⚔️ ✧ ═══════╗\n";
            const rodape = "\n╚═══════ ✧ 🍕 ✧ ═══════╝\n─── *𝕯𝖆𝖓𝖙𝖊 𝕬𝖌𝖊𝖓𝖈𝖞 V8* ───";
            const boasVindas = "Novo alvo detectado: @\${anu.participants[0].split('@')[0]}. Entre por sua conta e risco.";
            if (fs.existsSync('./boasvindas.mp4')) {
                await client.sendMessage(from, { video: fs.readFileSync('./boasvindas.mp4'), caption: topo + boasVindas + rodape, mentions: [anu.participants[0]], gifPlayback: true });
            }
        }
    });

    client.ev.on('connection.update', (u) => {
        if (u.connection === 'open') console.log('\n\x1b[32m%s\x1b[0m', '🚀 DANTE-V8: AGÊNCIA OPERACIONAL E IMPECÁVEL!');
        if (u.connection === 'close') startDanteV8();
    });

    client.ev.on('messages.upsert', async m => {
        const msg = m.messages[0];
        if (!msg.message || msg.key.fromMe) return;
        const from = msg.key.remoteJid;
        const body = (msg.message.conversation || msg.message.extendedTextMessage?.text || "").trim();
        if (!body.startsWith('.')) return;

        const args = body.slice(1).trim().split(/ +/g);
        const cmd = args.shift().toLowerCase();
        const mention = msg.message.extendedTextMessage?.contextInfo?.mentionedJid?.[0] || null;
        const target = mention ? "@" + mention.split('@')[0] : (args[0] || "alguém");
        const mentions = mention ? [mention] : [];
        const rdm = Math.floor(Math.random() * 101);
        
        const topo = "╔═══════ ✧ ⚔️ ✧ ═══════╗\n";
        const rodape = "\n╚═══════ ✧ 🍕 ✧ ═══════╝\n─── *𝕯𝖆𝖓𝖙𝖊 𝕬𝖌𝖊𝖓𝖈𝖞 V8* ───";

        const enviar = async (texto, path = null, isVid = false) => {
            if (path && fs.existsSync(path)) {
                const media = isVid ? { video: fs.readFileSync(path), gifPlayback: true } : { image: fs.readFileSync(path) };
                await client.sendMessage(from, { ...media, caption: topo + texto + rodape, mentions });
            } else {
                await client.sendMessage(from, { text: topo + texto + rodape, mentions });
            }
        };

        switch(cmd) {
            case 'menu':
                await enviar(\`\n   *🏢 QUARTEL GENERAL*\\n\\nOlá, \${msg.pushName}. Comande:\\n\\n┝ 🛡️ .menuadm\\n┝ 🎮 .menuaura\\n┝ 🧸 .menubrincadeiras\\n┝ 🔮 .menumagia\\n┝ 🛠️ .menubot\`, './menu.jpg');
                break;

            case 'menuaura':
                await enviar(\`*🌑 SETOR DE AURA*\\n\\n┝ .farmaraura\\n┝ .rankaura\\n┝ .statusaura\\n┝ .todeolho\`, './aura.jpg');
                break;

            case 'menubrincadeiras':
                await enviar(\`*🧸 SETOR DE INTERAÇÃO*\\n\\n┝ .beijo\\n┝ .tapa\\n┝ .chutar\\n┝ .matar\\n┝ .molestar\\n┝ .dançar\\n┝ .comer\\n┝ .rosa\\n┝ .gado\\n┝ .gay\\n┝ .lindo\`, './brincadeira.jpg');
                break;

            // --- AURA ---
            case 'rankaura':
                await enviar(\`🏆 *RANK DE AURA*\\n\\nUsuário: \${target}\\nNível: \${rdm}.000\\nDante diz: Medíocre.\`, './rankaura.mp4', true); break;
            case 'todeolho':
                await enviar(\`👁️ \${msg.pushName} está vigiando \${target}. Nada escapa!\`, './todeolho.mp4', true); break;
            case 'farmaraura':
                await enviar(\`✨ \${msg.pushName} está subindo de nível! Dante sente o poder.\`, './farmaraura.mp4', true); break;

            // --- INTERAÇÃO ---
            case 'beijo': await enviar(\`💋 \${msg.pushName} beijou \${target}. Dante viu tudo.\`, './beijo.mp4', true); break;
            case 'tapa': await enviar(\`💥 \${msg.pushName} meteu a mão em \${target}!\`, './tapa.mp4', true); break;
            case 'dançar': await enviar(\`💃 Que ritmo é esse? \${msg.pushName} e \${target} na pista!\`, './dançar.mp4', true); break;
            case 'comer': await enviar(\`🍕 \${msg.pushName} está devorando \${args[0] || "tudo"}!\`, './comer.mp4', true); break;
            case 'rosa': await enviar(\`🌹 \${msg.pushName} deu uma rosa para \${target}. Dante aprovou.\`, './dante.mp4', true); break;
            case 'matar': await enviar(\`⚔️ \${msg.pushName} eliminou \${target}. Dante já riscou da lista.\`, Math.random() > 0.5 ? './matar1.mp4' : './matar2.mp4', true); break;
            case 'chutar': await enviar(\`👟 \${msg.pushName} deu um chute em \${target}!\`, Math.random() > 0.5 ? './chutar1.mp4' : './chutar2.mp4', true); break;

            // --- STATUS ---
            case 'gado': await enviar(\`🐂 \${target} é \${rdm}% GADO!\`, rdm > 50 ? './gado2.jpg' : './gado1.jpg'); break;
            case 'lindo': await enviar(\`✨ \${target} é \${rdm}% Lindo(a)!\`, rdm > 50 ? './lindo1.mp4' : './lindo2.mp4', true); break;
            case 'gay': await enviar(\`🌈 \${target} é \${rdm}% Gay.\`, './gay.jpg'); break;
        }
    });
}
startDanteV8().catch(err => console.error(err));
EOF

pm2 restart dante-v8 || pm2 start index.js --name dante-v8; pm2 logs
cd ~/dante-v8 && pm2 stop dante-v8; cat <<EOF > index.js
const { default: makeWASocket, useMultiFileAuthState, fetchLatestBaileysVersion, makeCacheableSignalKeyStore } = require('@whiskeysockets/baileys');
const pino = require('pino');
const fs = require('fs');

async function startDanteV8() {
    const { state, saveCreds } = await useMultiFileAuthState('auth_info');
    const { version } = await fetchLatestBaileysVersion();
    const client = makeWASocket({
        version,
        logger: pino({ level: 'silent' }),
        auth: { creds: state.creds, keys: makeCacheableSignalKeyStore(state.keys, pino({ level: 'silent' })) },
        browser: ["Dante-V8", "Chrome", "1.0.0"]
    });

    client.ev.on('creds.update', saveCreds);

    client.ev.on('connection.update', (u) => {
        if (u.connection === 'open') console.log('\n\x1b[32m%s\x1b[0m', '🚀 DANTE-V8: INTELIGÊNCIA E MÍDIAS ATIVADAS!');
        if (u.connection === 'close') startDanteV8();
    });

    client.ev.on('messages.upsert', async m => {
        const msg = m.messages[0];
        if (!msg.message || msg.key.fromMe) return;

        const from = msg.key.remoteJid;
        const pushname = msg.pushName || "Agente";
        const body = (msg.message.conversation || msg.message.extendedTextMessage?.text || "").trim();
        if (!body.startsWith('.')) return;

        const args = body.slice(1).trim().split(/ +/g);
        const cmd = args.shift().toLowerCase();
        
        // --- LÓGICA DE ALVO E MENÇÃO AUTOMÁTICA ---
        const mention = msg.message.extendedTextMessage?.contextInfo?.mentionedJid?.[0] || null;
        let targetJid = mention || msg.key.participant || msg.key.remoteJid;
        let targetName = mention ? "@" + mention.split('@')[0] : pushname;
        let mentions = [targetJid];

        const rdm = Math.floor(Math.random() * 101);
        const topo = "╔═══════ ✧ ⚔️ ✧ ═══════╗\n";
        const rodape = "\n╚═══════ ✧ 🍕 ✧ ═══════╝\n─── *𝕯𝖆𝖓𝖙𝖊 𝕬𝖌𝖊𝖓𝖈𝖞 V8* ───";

        const enviar = async (texto, path = null, isVid = false) => {
            let caption = topo + texto + rodape;
            if (path && fs.existsSync(path)) {
                const buffer = fs.readFileSync(path);
                if (isVid) {
                    await client.sendMessage(from, { video: buffer, caption, mentions, gifPlayback: true });
                } else {
                    await client.sendMessage(from, { image: buffer, caption, mentions });
                }
            } else {
                await client.sendMessage(from, { text: caption, mentions });
            }
        };

        switch(cmd) {
            case 'menu':
                await enviar(\`Agente: \${pushname}\\n\\n*SETOR ESTRATÉGICO*\\n┝ .menuaura\\n┝ .menuinter\\n┝ .menustatus\`, './menu.jpg');
                break;

            case 'menuaura':
                await enviar(\`*🌑 SETOR AURA*\\n┝ .rankaura\\n┝ .statusaura\\n┝ .todeolho\`, './aura.jpg');
                break;

            case 'menuinter':
                await enviar(\`*🧸 SETOR INTERAÇÃO*\\n┝ .beijo  .tapa\\n┝ .chutar .matar\\n┝ .dançar .comer\\n┝ .rosa   .chamego\`, './brincadeira.jpg');
                break;

            case 'rankaura':
                await enviar(\`🏆 *RANK DE AURA*\\nAlvo: \${targetName}\\nNível: \${rdm}.000\\nStatus: Analisado.\`, './rankaura.mp4', true);
                break;

            case 'tapa':
                await enviar(\`💥 \${pushname} aplicou corretivo em \${targetName}!\`, './tapa1.mp4', true);
                break;

            case 'beijo':
                await enviar(\`💋 \${pushname} beijou \${targetName}.\`, './beijo.mp4', true);
                break;

            case 'matar':
                const vidMatar = fs.existsSync('./matar1.mp4') ? (Math.random() > 0.5 ? './matar1.mp4' : './matar2.mp4') : './matar1.mp4';
                await enviar(\`⚔️ \${pushname} eliminou \${targetName}!\`, vidMatar, true);
                break;

            case 'chutar':
                const vidChute = fs.existsSync('./chutar1.mp4') ? (Math.random() > 0.5 ? './chutar1.mp4' : './chutar2.mp4') : './chutar1.mp4';
                await enviar(\`👟 \${targetName} voou longe com o chute de \${pushname}!\`, vidChute, true);
                break;

            case 'lindo':
                const vidLindo = rdm < 50 ? './lindo2.mp4' : './lindo1.mp4';
                await enviar(\`✨ \${targetName} tem \${rdm}% de beleza detectada.\`, vidLindo, true);
                break;

            case 'gado':
                await enviar(\`🐂 Analisando... \${targetName} é \${rdm}% gado.\`, rdm > 50 ? './gado2.jpg' : './gado1.jpg');
                break;

            case 'gay':
                await enviar(\`🌈 \${targetName} é \${rdm}% gay.\`, './gay.jpg');
                break;
        }
    });
}
startDanteV8().catch(err => console.error(err));
EOF

pm2 restart dante-v8; pm2 logs
cd ~/dante-bot v8
cd ~/dante-v8
git remote remove origin
pkg install git -y && git config --global user.name "Darkxyz0" && git config --global user.email "darkxyz0@example.com" && git init && git remote remove origin 2>/dev/null; git remote add origin https://github.com/Darkxyz0/dante-bot-v8.git && git add . && git commit -m "Deploy dante-bot v8" && git branch -M main && git push -u origin main
pkg install git -y && git config --global user.name "Darkxyz0" && git config --global user.email "darkxyz0@example.com" && git init && git remote remove origin 2>/dev/null; git remote add origin https://github.com/Darkxyz0/dante-bot-v8.git && git add . && git commit -m "Deploy dante-bot v8" && git branch -M main && git push -u origin main
