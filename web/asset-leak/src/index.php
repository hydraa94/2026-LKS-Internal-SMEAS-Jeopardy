<?php
$page = $_GET['page'] ?? 'market.php';
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Vanguard Insights &mdash; Publikasi Riset Keuangan &amp; Buletin Pasar</title>
<style>
    :root {
        --navy: #0b1a2e;
        --navy-deep: #060f1d;
        --silver: #3c4a5c;
        --silver-soft: #e7ebf1;
        --line: rgba(231, 235, 241, 0.09);
        --muted: #93a3b8;
        --accent: #6fa8ff;
        --accent-soft: rgba(111, 168, 255, 0.12);
        --text: #dbe4f0;
    }
    * { box-sizing: border-box; -webkit-font-smoothing: antialiased; }
    body {
        margin: 0;
        min-height: 100vh;
        background: linear-gradient(165deg, var(--navy-deep) 0%, var(--navy) 42%, var(--silver) 100%);
        color: var(--text);
        font-family: "Segoe UI", Roboto, -apple-system, "Helvetica Neue", Arial, sans-serif;
    }
    .topbar {
        border-bottom: 1px solid var(--line);
        background: rgba(6, 15, 29, 0.55);
        backdrop-filter: blur(10px);
        position: sticky; top: 0; z-index: 20;
    }
    .topbar-wrap { max-width: 1120px; margin: 0 auto; padding: 16px 28px; display: flex; align-items: center; justify-content: space-between; }
    .brand { display: flex; align-items: center; gap: 12px; text-decoration: none; color: var(--silver-soft); }
    .brand .mark {
        width: 34px; height: 34px; border-radius: 9px;
        background: linear-gradient(135deg, #6fa8ff, #4f7fd0);
        display: grid; place-items: center;
        font-weight: 800; font-size: 1rem; color: #fff;
        box-shadow: 0 4px 18px rgba(111, 168, 255, 0.35);
    }
    .brand .name { font-size: 1.05rem; font-weight: 700; letter-spacing: -0.3px; }
    .brand .name small { display: block; font-size: 0.62rem; font-weight: 500; color: var(--muted); letter-spacing: 1.8px; text-transform: uppercase; }
    nav { display: flex; gap: 8px; }
    nav a {
        color: var(--muted); text-decoration: none; font-size: 0.85rem; font-weight: 500;
        padding: 8px 14px; border-radius: 999px; transition: all .2s ease;
    }
    nav a:hover, nav a.active { color: var(--silver-soft); background: var(--accent-soft); }
    main { max-width: 1120px; margin: 0 auto; padding: 44px 28px 80px; }
    .hero { margin-bottom: 36px; }
    .eyebrow {
        font-size: 0.68rem; letter-spacing: 2.4px; text-transform: uppercase;
        color: var(--accent); font-weight: 600; margin: 0 0 12px;
    }
    .hero h1 { margin: 0 0 10px; font-size: 2rem; font-weight: 700; letter-spacing: -0.8px; }
    .hero p { margin: 0; color: var(--muted); font-size: 0.95rem; line-height: 1.7; max-width: 640px; }
    .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 16px; }
    .panel {
        background: rgba(231, 235, 241, 0.04);
        border: 1px solid var(--line);
        border-radius: 14px;
        padding: 22px 24px;
    }
    .panel h2 { margin: 0 0 18px; font-size: 0.95rem; font-weight: 600; color: var(--silver-soft); display: flex; align-items: center; gap: 10px; }
    .panel h2 .dot { width: 7px; height: 7px; border-radius: 50%; background: var(--accent); box-shadow: 0 0 10px var(--accent); }
    .ticker { display: flex; justify-content: space-between; align-items: baseline; margin-bottom: 8px; }
    .ticker .sym { color: var(--silver-soft); font-weight: 600; font-size: 0.9rem; }
    .ticker .val { color: var(--silver-soft); font-variant-numeric: tabular-nums; font-size: 0.95rem; }
    .ticker .chg { font-size: 0.74rem; font-weight: 600; border-radius: 999px; padding: 2px 9px; }
    .up { color: #69d69a; }
    .up .chg { background: rgba(105, 214, 154, 0.12); color: #69d69a; }
    .down { color: #ff8383; }
    .down .chg { background: rgba(255, 131, 131, 0.12); color: #ff8383; }
    .muted { color: var(--muted); font-size: 0.82rem; line-height: 1.7; }
    .report { display: flex; align-items: center; justify-content: space-between; gap: 16px; padding: 16px 2px; border-bottom: 1px solid var(--line); }
    .report:last-child { border-bottom: 0; }
    .report .ed { font-size: 0.68rem; letter-spacing: 1.6px; text-transform: uppercase; color: var(--accent); font-weight: 600; }
    .report .t { color: var(--silver-soft); font-weight: 600; font-size: 0.95rem; margin: 4px 0 2px; }
    .report .m { color: var(--muted); font-size: 0.78rem; }
    .report .go {
        text-decoration: none; color: var(--accent); font-size: 0.8rem; font-weight: 600; white-space: nowrap;
        border: 1px solid rgba(111, 168, 255, 0.4); padding: 7px 14px; border-radius: 8px; transition: background .2s;
    }
    .report .go:hover { background: var(--accent-soft); }
    .reader {
        background: rgba(231, 235, 241, 0.04);
        border: 1px solid var(--line);
        border-left: 3px solid var(--accent);
        border-radius: 14px;
        padding: 34px 40px;
        line-height: 1.85;
    }
    .reader h2 { margin: 26px 0 10px; color: var(--silver-soft); font-size: 1.15rem; }
    .reader h2:first-child { margin-top: 0; }
    .reader p { margin: 0 0 14px; color: #c6d2e2; font-size: 0.94rem; }
    .reader ul { margin: 0 0 14px; padding-left: 22px; color: #c6d2e2; font-size: 0.94rem; }
    .reader li { margin-bottom: 6px; }
    .reader hr { border: 0; border-top: 1px solid var(--line); margin: 24px 0; }
    .alert {
        background: rgba(255, 131, 131, 0.08); border: 1px solid rgba(255, 131, 131, 0.3);
        color: #ffb0b0; border-radius: 14px; padding: 18px 22px; font-size: 0.9rem;
        font-family: ui-monospace, Consolas, "Courier New", monospace;
    }
    .crumb { color: var(--muted); font-size: 0.8rem; margin-bottom: 22px; }
    .crumb a { color: var(--accent); text-decoration: none; }
    footer {
        border-top: 1px solid var(--line); text-align: center;
        color: var(--muted); font-size: 0.74rem; padding: 26px 0 36px;
    }
    @media (max-width: 640px) {
        .topbar-wrap { padding: 14px 18px; }
        main { padding: 32px 18px 60px; }
        .report { flex-direction: column; align-items: flex-start; }
        .reader { padding: 24px 22px; }
    }
</style>
</head>
<body>

<!--
    dev-note (rizky):
    setiap halaman portal adalah berkas php di folder views/ dan dipanggil
    lewat parameter `page`. karena cuma ditaruh dalam satu folder, kalau mau
    naik satu direktori tinggal pakai `../` di parameter `page`-nya.
-->

<header class="topbar">
    <div class="topbar-wrap">
        <a class="brand" href="index.php?page=market.php">
            <span class="mark">V</span>
            <span class="name">Vanguard Insights<small>Capital Markets Research</small></span>
        </a>
        <nav>
            <a href="index.php?page=market.php"<?php echo $page === 'market.php' ? ' class="active"' : ''; ?>>Ringkasan Pasar</a>
            <a href="index.php?page=reports.php"<?php echo $page === 'reports.php' ? ' class="active"' : ''; ?>>Publikasi Riset</a>
        </nav>
    </div>
</header>

<main>
<?php
include __DIR__ . '/views/' . $page;
?>
</main>

<footer>
    Vanguard Insights &mdash; Buletin &amp; riset pasar modal untuk kalangan institusional. &copy; 2026.
</footer>

</body>
</html>