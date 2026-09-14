<?php
$output = null;
$host   = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $host   = trim($_POST['host'] ?? '');
    $output = shell_exec('ping -c 4 ' . $host . ' 2>&1');
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NetPulse &mdash; Alat Diagnostik Jaringan</title>
<style>
    :root {
        --bg: #0c1016;
        --panel: #141a24;
        --line: rgba(255, 255, 255, 0.08);
        --text: #e8edf5;
        --muted: #8b98ab;
        --accent: #4f9fff;
    }
    * { box-sizing: border-box; -webkit-font-smoothing: antialiased; }
    body {
        margin: 0; min-height: 100vh;
        background: linear-gradient(160deg, #0a0e14 0%, #141c28 100%);
        color: var(--text);
        font-family: "Segoe UI", Roboto, -apple-system, Helvetica, Arial, sans-serif;
        display: flex; flex-direction: column; align-items: center;
    }
    header {
        width: 100%; padding: 18px 0; text-align: center;
        border-bottom: 1px solid var(--line);
    }
    header .logo { font-weight: 700; letter-spacing: -0.3px; }
    header .logo span { color: var(--accent); }
    .wrap { max-width: 640px; width: 100%; padding: 48px 24px; }
    .brand { text-align: center; margin-bottom: 34px; }
    .brand h1 { margin: 0 0 8px; font-size: 1.5rem; letter-spacing: -0.5px; }
    .brand p { margin: 0; color: var(--muted); font-size: 0.9rem; }
    .card {
        background: var(--panel);
        border: 1px solid var(--line);
        border-radius: 14px;
        padding: 26px;
    }
    label { display: block; font-size: 0.8rem; color: var(--muted); margin-bottom: 8px; }
    .row { display: flex; gap: 10px; }
    input[type="text"] {
        flex: 1; padding: 12px 14px;
        background: #0d131d; color: var(--text);
        border: 1px solid var(--line); border-radius: 9px;
        font-size: 0.95rem; font-family: Consolas, "Courier New", monospace; outline: none;
    }
    input[type="text"]:focus { border-color: var(--accent); }
    button {
        padding: 12px 22px; background: var(--accent); color: #fff;
        border: 0; border-radius: 9px; font-size: 0.9rem; font-weight: 600; cursor: pointer;
    }
    button:hover { filter: brightness(1.1); }
    .hint { margin-top: 14px; color: var(--muted); font-size: 0.75rem; }
    .pre-label { margin: 22px 0 8px; font-size: 0.72rem; letter-spacing: 1.2px; text-transform: uppercase; color: var(--muted); }
    pre {
        background: #0a0f16; border: 1px solid var(--line); border-radius: 10px;
        padding: 16px 18px; font-size: 0.82rem; line-height: 1.55;
        font-family: Consolas, "Courier New", monospace; color: #c3cfdf;
        white-space: pre-wrap; word-break: break-all; margin: 0; max-height: 420px; overflow: auto;
    }
    .alert { color: #ff9c9c; }
</style>
</head>
<body>

<header><div class="logo">Net<span>Pulse</span></div></header>

<!--
    dev-note (abdul):
    ping di web ini masih baru banget... 
    gw pake shell_exec() langsung bre biar cepet
-->

<div class="wrap">
    <div class="brand">
        <h1>Diagnostik Koneksi Host</h1>
        <p>Masukkan alamat IP atau hostname untuk diperiksa konektivitasnya.</p>
    </div>

    <div class="card">
        <form method="POST">
            <label for="host">Target host</label>
            <div class="row">
                <input type="text" id="host" name="host" value="<?php echo htmlspecialchars($host); ?>" placeholder="contoh: 8.8.8.8" autocomplete="off">
                <button type="submit">Ping</button>
            </div>
        </form>
        <p class="hint">Mengirim 4 paket ICMP echo &mdash; membutuhkan waktu singkat.</p>
    </div>

    <?php if ($output !== null): ?>
    <div class="pre-label">Hasil Perintah</div>
    <pre><?php echo htmlspecialchars($output); ?></pre>
    <?php endif; ?>
</div>

</body>
</html>