<?php
$edition = $_GET['edition'] ?? 'q4_review.md';

$content = @file_get_contents(__DIR__ . '/../publications/' . $edition);
?>

<section class="hero">
    <p class="crumb"><a href="index.php?page=reports.php">Publikasi Riset</a> &rarr; <span style="color:var(--silver-soft);"><?php echo htmlspecialchars($edition); ?></span></p>
    <p class="eyebrow">Research Article</p>
    <h1><?php echo $content === false ? 'Publikasi Tidak Ditemukan' : htmlspecialchars(pathinfo($edition, PATHINFO_FILENAME)); ?></h1>
</section>

<?php if ($content === false): ?>
    <div class="alert">
        Berkas <strong><?php echo htmlspecialchars($edition); ?></strong> tidak ditemukan di direktori
        publikasi. Pastikan nama edisi sesuai dengan katalog yang terdaftar.
    </div>
<?php else: ?>
    <div class="reader">
        <?php echo render_markdown($content); ?>
    </div>
<?php endif; ?>

<?php
function render_markdown(string $md): string
{
    $lines = preg_split('/\r?\n/', $md);
    $out = '';
    $in_list = false;

    foreach ($lines as $line) {
        $line = rtrim($line);

        if (preg_match('/^###\s*(.*)$/', $line, $m)) {
            if ($in_list) { $out .= '</ul>'; $in_list = false; }
            $out .= '<h2>' . htmlspecialchars($m[1]) . '</h2>';
        } elseif (preg_match('/^##\s*(.*)$/', $line, $m)) {
            if ($in_list) { $out .= '</ul>'; $in_list = false; }
            $out .= '<h2>' . htmlspecialchars($m[1]) . '</h2>';
        } elseif (preg_match('/^#\s+(.*)$/', $line, $m)) {
            if ($in_list) { $out .= '</ul>'; $in_list = false; }
            $out .= '<h1 style="font-size:1.35rem;margin:0 0 14px;">' . htmlspecialchars($m[1]) . '</h1>';
        } elseif (preg_match('/^[-*]\s+(.*)$/', $line, $m)) {
            if (!$in_list) { $out .= '<ul>'; $in_list = true; }
            $out .= '<li>' . htmlspecialchars($m[1]) . '</li>';
        } elseif (preg_match('/^---\s*$/', $line)) {
            if ($in_list) { $out .= '</ul>'; $in_list = false; }
            $out .= '<hr>';
        } elseif (trim($line) === '') {
            if ($in_list) { $out .= '</ul>'; $in_list = false; }
        } else {
            if ($in_list) { $out .= '</ul>'; $in_list = false; }
            $out .= '<p>' . htmlspecialchars($line) . '</p>';
        }
    }
    if ($in_list) { $out .= '</ul>'; }

    return $out;
}
?>

<!--
    dev-note (abdul):
    ini web vuln banget anjir.
    ref: https://www.invicti.com/learn/local-file-inclusion-lfi
-->