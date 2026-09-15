#!/bin/bash
#====================================================
# Windows Forensic Evidence Image Builder
# Scenario: The Deleted Evidence
# Level: Easy-Medium
# Output: evidence.img (1 GB, NTFS)
#====================================================

set -e

# ==================== KONFIGURASI ====================
IMG="/tmp/evidence.img"
IMG_SIZE_MB=1024
MOUNT_POINT="/tmp/evidence_build"
FLAG="LKS{R3c0ver_I5_FUN}"
SID="S-1-5-21-2847392847-1928374652-928374651-1001"
USER_NAME="Atha"
# ====================================================

echo "[*] Membuat image kosong ${IMG_SIZE_MB} MB..."
dd if=/dev/zero of="$IMG" bs=1M count=$IMG_SIZE_MB status=progress

echo "[*] Memformat sebagai NTFS..."
mkfs.ntfs -F -Q "$IMG"

echo "[*] Mount image..."
sudo mkdir -p "$MOUNT_POINT"
sudo mount -t ntfs-3g -o loop "$IMG" "$MOUNT_POINT"

echo "[*] Membuat struktur direktori Windows..."
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Documents/Projects"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Documents/Finance"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Documents/HR"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Desktop"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Downloads"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Pictures"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Music"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/Videos"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/AppData/Roaming/Microsoft/Windows/Recent"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/AppData/Local/Temp"
sudo mkdir -p "$MOUNT_POINT/Users/$USER_NAME/AppData/Local/Google/Chrome/User Data/Default/Cache"
sudo mkdir -p "$MOUNT_POINT/Users/Public/Documents"
sudo mkdir -p "$MOUNT_POINT/Users/Public/Downloads"
sudo mkdir -p "$MOUNT_POINT/Windows/System32/config"
sudo mkdir -p "$MOUNT_POINT/Windows/System32/drivers"
sudo mkdir -p "$MOUNT_POINT/Windows/Logs"
sudo mkdir -p "$MOUNT_POINT/Windows/Temp"
sudo mkdir -p "$MOUNT_POINT/Program Files/Microsoft Office"
sudo mkdir -p "$MOUNT_POINT/Program Files/Google/Chrome/Application"
sudo mkdir -p "$MOUNT_POINT/Program Files/Common Files/System"
sudo mkdir -p "$MOUNT_POINT/Program Files (x86)/Adobe"
sudo mkdir -p "$MOUNT_POINT/ProgramData/Microsoft/Windows Defender"
sudo mkdir -p "$MOUNT_POINT/PerfLogs"
sudo mkdir -p "$MOUNT_POINT/\$Recycle.Bin/$SID"

# ==================== FILE DUMMY REALISTIS ====================

echo "[*] Membuat file dokumen Atha..."

# Finance
sudo tee "$MOUNT_POINT/Users/$USER_NAME/Documents/Finance/laporan_keuangan_q4.csv" > /dev/null << 'EOF'
Tanggal,Deskripsi,Debit,Kredit,Saldo
2025-10-01,Pembayaran Invoice #202,0,15000000,45000000
2025-10-05,Pembelian ATK,350000,0,44650000
2025-10-12,Penagihan Client A,0,25000000,69650000
2025-10-20,Gaji Karyawan,12000000,0,57650000
2025-11-03,Biaya Listrik,2300000,0,55350000
2025-11-10,Pemasukan Proyek Web,0,50000000,105350000
2025-11-18,Sewa Kantor,15000000,0,90350000
2025-12-01,Penagihan Client B,0,30000000,120350000
2025-12-15,Biaya Maintenance Server,4500000,0,115850000
2025-12-28,Bonus Akhir Tahun,18000000,0,97850000
2026-01-05,Penagihan Client C,0,42000000,139850000
2026-01-12,Pembelian Laptop Tim Dev,25000000,0,114850000
2026-01-20,Biaya Internet Q1,3600000,0,111250000
2026-02-01,Penagihan Client D,0,38000000,149250000
2026-02-14,Biaya Valentine Team Building,5000000,0,144250000
EOF

sudo tee "$MOUNT_POINT/Users/$USER_NAME/Documents/Finance/data_pelanggan.csv" > /dev/null << 'EOF'
ID,Nama,Alamat,Telepon,Email,Tanggal_Bergabung
P001,Ahmad Fauzi,Jl. Merdeka No.10 Jakarta,081234567890,ahmad@mail.com,2023-02-15
P002,Siti Nuraini,Jl. Anggrek 23 Bandung,085678123456,siti.n@mail.co.id,2023-05-20
P003,Budi Santoso,Jl. Kenanga 5 Surabaya,089876543210,budi.s@mail.net,2024-01-10
P004,Dewi Lestari,Jl. Mawar 7 Semarang,081122334455,dewil@mail.com,2024-03-22
P005,Eko Prasetyo,Jl. Dahlia 14 Yogyakarta,082233445566,eko.p@mail.co.id,2024-06-01
P006,Rina Amelia,Jl. Melati 3 Tangerang,087788990011,rina@mail.com,2024-09-12
P007,Agus Wijaya,Jl. Cempaka 8 Depok,085544332211,agus.w@mail.net,2025-01-05
P008,Yanti Suryani,Jl. Teratai 2 Bekasi,081399887766,yanti@mail.com,2025-04-18
P009,Hendra Kusuma,Jl. Flamboyan 9 Malang,082211334455,hendra@mail.co.id,2025-07-22
P010,Linda Marlina,Jl. Sakura 12 Palembang,081233445566,linda@mail.com,2025-10-30
EOF

# HR
sudo tee "$MOUNT_POINT/Users/$USER_NAME/Documents/HR/data_karyawan.csv" > /dev/null << 'EOF'
NIP,Nama,Jabatan,Departemen,Tanggal_Masuk,Gaji_Pokok
2021001,Atha Prasetyo,IT Manager,IT,2021-03-01,18000000
2021002,Sarah Wijaya,Finance Manager,Finance,2021-05-15,17000000
2021003,Budi Hartono,Senior Developer,IT,2021-07-20,15000000
2022004,Dewi Anggraini,HRD Staff,HR,2022-01-10,8500000
2022005,Eko Setiawan,System Administrator,IT,2022-04-05,12000000
2023006,Rina Sari,Marketing Executive,Marketing,2023-02-14,9500000
2023007,Agus Salim,Accountant,Finance,2023-06-19,10000000
2024008,Yanti Kusuma,UI/UX Designer,IT,2024-03-08,11000000
EOF

# Projects
sudo tee "$MOUNT_POINT/Users/$USER_NAME/Documents/Projects/proposal_sistem_pelanggan.txt" > /dev/null << 'EOF'
PROPOSAL PROYEK: SISTEM INFORMASI PELANGGAN TERINTEGRASI
=========================================================
Diajukan oleh: Atha Prasetyo (IT Manager)
Tanggal: 12 Januari 2026

1. PENDAHULUAN
   Perusahaan membutuhkan sistem pengelolaan data pelanggan terpusat.
   Saat ini data tersebar di berbagai spreadsheet yang tidak terintegrasi.

2. TUJUAN
   - Membangun database pelanggan terpusat.
   - Memudahkan pencarian dan pelaporan data pelanggan.
   - Integrasi dengan sistem keuangan dan pemasaran.

3. LINGKUP PROYEK
   - Pengembangan aplikasi web berbasis PHP Laravel + MySQL.
   - Fitur: manajemen kontak, riwayat interaksi, segmentasi, ekspor data.
   - Keamanan: enkripsi data sensitif, autentikasi dua faktor.

4. ANGGARAN
   - Biaya pengembangan: Rp 80.000.000,-
   - Biaya pelatihan: Rp 15.000.000,-
   - Total: Rp 95.000.000,-

5. JADWAL
   - Analisis & Desain: 1 bulan
   - Pengembangan: 3 bulan
   - Uji coba & deploy: 1 bulan
   - Total durasi: 5 bulan

6. PENUTUP
   Proyek ini diharapkan dapat meningkatkan efisiensi operasional.
EOF

sudo tee "$MOUNT_POINT/Users/$USER_NAME/Documents/Projects/notulen_rapat_202601.txt" > /dev/null << 'EOF'
NOTULEN RAPAT INTERNAL - 15 JANUARI 2026
=========================================
Peserta: Direktur (John), Atha (IT Manager), Sarah (Finance Manager), Budi (Senior Dev)

Agenda:
1. Pembahasan laporan keuangan Q4 2025
2. Rencana migrasi server ke cloud
3. Proyek pengembangan sistem informasi pelanggan
4. Evaluasi keamanan jaringan

Rangkuman:
- Laporan keuangan Q4 naik 22% dibanding Q3.
- Disetujui migrasi server ke AWS dengan anggaran Rp 50.000.000,-
- Proyek sistem informasi pelanggan akan dimulai Februari 2026, dipimpin Atha.
- Audit keamanan jaringan akan dilakukan bulan Maret oleh tim eksternal.
- Budi diminta menyiapkan dokumentasi API internal.

Keputusan: Semua setuju. Next meeting 29 Januari 2026.
EOF

# ==================== FILE BESAR UNTUK MENGISI IMAGE ====================

echo "[*] Membuat file besar (log, backup, media) untuk mengisi image..."

# Log sistem besar (100 MB)
yes "[$(date '+%Y-%m-%d %H:%M:%S')] INFO System event logged: service running normally" | head -c 100M | sudo tee "$MOUNT_POINT/Windows/Logs/system.log" > /dev/null

# Log aplikasi besar (80 MB)
yes "[$(date '+%Y-%m-%d %H:%M:%S')] DEBUG Application routine check: OK" | head -c 80M | sudo tee "$MOUNT_POINT/Users/$USER_NAME/AppData/Local/Temp/app_debug.log" > /dev/null

# Cache Chrome (60 MB)
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/$USER_NAME/AppData/Local/Google/Chrome/User Data/Default/Cache/cache_data.bin" bs=1M count=60 status=none

# File "video" (200 MB random, seperti video record)
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/$USER_NAME/Videos/recording_meeting_2026.mp4" bs=1M count=200 status=none

# File "foto" (50 MB random)
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/$USER_NAME/Pictures/vacation_bali_2025.jpg" bs=1M count=50 status=none

# File "musik" (30 MB random)
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/$USER_NAME/Music/favorite_song.mp3" bs=1M count=30 status=none

# File "installer" palsu (100 MB random)
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/$USER_NAME/Downloads/office_installer.exe" bs=1M count=100 status=none

# File database (80 MB)
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/$USER_NAME/Documents/Projects/database_backup.sql" bs=1M count=80 status=none

# File Program Files besar
sudo dd if=/dev/urandom of="$MOUNT_POINT/Program Files/Microsoft Office/office.dll" bs=1M count=60 status=none
sudo dd if=/dev/urandom of="$MOUNT_POINT/Program Files/Google/Chrome/Application/chrome.exe" bs=1M count=50 status=none

# File Public
sudo dd if=/dev/urandom of="$MOUNT_POINT/Users/Public/Downloads/shared_presentation.zip" bs=1M count=40 status=none

# File desktop
sudo tee "$MOUNT_POINT/Users/$USER_NAME/Desktop/note.txt" > /dev/null << 'EOF'
Reminder:
- Backup file penting ke external drive minggu depan.
- Meeting dengan client hari Senin jam 10.
- Beli tinta printer.
- Update password email.
EOF

# ==================== FILE YANG DIHAPUS (FLAG TERSEMBUNYI) ====================

echo "[*] Membuat file rahasia Atha yang dihapus..."
sudo tee "$MOUNT_POINT/Users/$USER_NAME/Documents/important_credentials.txt" > /dev/null << EOF
$FLAG
EOF

echo "[*] Memindahkan file rahasia ke Recycle Bin..."
sudo cp "$MOUNT_POINT/Users/$USER_NAME/Documents/important_credentials.txt" \
        "$MOUNT_POINT/\$Recycle.Bin/$SID/\$R8a4f2c.txt"

sudo tee "$MOUNT_POINT/\$Recycle.Bin/$SID/\$I8a4f2c.txt" > /dev/null << EOF
C:\Users\$USER_NAME\Documents\important_credentials.txt
Deleted at: 2026-08-06 14:22:33
Size: $(stat -c%s "$MOUNT_POINT/Users/$USER_NAME/Documents/important_credentials.txt") bytes
EOF

sudo rm "$MOUNT_POINT/Users/$USER_NAME/Documents/important_credentials.txt"

# ==================== BANYAK FILE DUMMY DI RECYCLE BIN ====================

echo "[*] Membuat banyak file terhapus di Recycle Bin untuk menyamarkan flag..."

# Array nama file dummy (agar sulit dibedakan)
dummy_files=(
    "old_report_2024.txt"
    "backup_config.txt"
    "temp_notes.txt"
    "draft_email.txt"
    "personal_letter.txt"
    "meeting_agenda.txt"
    "shopping_list.txt"
    "todo_list.txt"
    "old_password.txt"
    "wifi_keys.txt"
    "old_bookmark.txt"
    "scratch_pad.txt"
    "draft_proposal.txt"
    "invoice_draft.txt"
    "reminder.txt"
    "old_todo.txt"
    "test_file.txt"
    "junk.txt"
    "deleted_note.txt"
    "old_essay.txt"
)

counter=1
for fname in "${dummy_files[@]}"; do
    hex_suffix=$(printf "%06x" $((RANDOM * 32768 + RANDOM)))
    
    # File \$R (isi)
    sudo tee "$MOUNT_POINT/\$Recycle.Bin/$SID/\$R$hex_suffix.txt" > /dev/null << EOF
Ini adalah file lama "$fname" yang sudah tidak diperlukan.
Dibuat: 2024-$(printf "%02d" $((RANDOM % 12 + 1)))-$(printf "%02d" $((RANDOM % 28 + 1)))
Konten dummy untuk mengisi Recycle Bin.
EOF

    # File \$I (metadata)
    sudo tee "$MOUNT_POINT/\$Recycle.Bin/$SID/\$I$hex_suffix.txt" > /dev/null << EOF
C:\Users\$USER_NAME\Documents\$fname
Deleted at: 2026-0$((RANDOM % 8 + 1))-$(printf "%02d" $((RANDOM % 28 + 1))) $(printf "%02d" $((RANDOM % 24))):$(printf "%02d" $((RANDOM % 60))):$(printf "%02d" $((RANDOM % 60)))
Size: $((RANDOM % 5000 + 100)) bytes
EOF

    counter=$((counter + 1))
done

echo "[*] Total file di Recycle Bin: $counter (1 flag + dummy)"

# ==================== FINALISASI ====================

echo "[*] Sinkronisasi dan unmount..."
sync
sudo umount "$MOUNT_POINT"

echo "[*] Kompres image..."
gzip -f "$IMG"

echo ""
echo "=========================================="
echo "  SELESAI!"
echo "  File: ${IMG}.gz"
echo "  Ukuran: $(du -h ${IMG}.gz | cut -f1)"
echo "  User: $USER_NAME"
echo "  Flag: $FLAG"
echo "  Recycle Bin: $counter file terhapus"
echo "=========================================="