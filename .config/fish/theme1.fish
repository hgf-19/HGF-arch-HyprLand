# Hilangkan pesan sambutan bawaan Fish
set -g fish_greeting

# Pesan sambutan rata tengah saat membuka terminal baru
fastfetch
#function fish_greeting
#    set -l text "WELCOME TO ARCH LINUX"
#    set -l text_len (string length "$text")
#    set -l padding (math "floor(($COLUMNS - $text_len) / 2)")
#    
#    set -l col_welcome (set_color b4befe) # Lavender pastel
#    set -l normal (set_color normal)
#
#    echo
#    if test $padding -gt 0
#        printf "%*s" $padding ""
#    end
#    echo -s $col_welcome $text $normal
#end





# Konfigurasi warna bawaan syntax highlighting (Palet Pastel Minimalis)
set -g fish_color_normal cdd6f4
set -g fish_color_command 89b4fa      # Biru pastel untuk perintah valid
set -g fish_color_param b4befe        # Lavender untuk parameter/argumen
set -g fish_color_keyword f38ba8      # Merah muda pastel untuk keyword
set -g fish_color_quote a6e3a1        # Hijau sage untuk teks dalam tanda kutip
set -g fish_color_redirection f9e2af  # Kuning lembut untuk simbol > atau |
set -g fish_color_end fab387          # Peach untuk ; atau &
set -g fish_color_error f38ba8        # Merah muda lembut untuk perintah salah
set -g fish_color_comment 6c7086      # Abu-abu redup untuk komentar
set -g fish_color_autosuggestion 585b70 # Abu-abu gelap untuk saran otomatis

# Konfigurasi prompt kiri
#function fish_prompt
#    echo
#    set -l last_status $status
    
#    # Warna palet
#    set -l col_dir (set_color 89b4fa)     # Biru pastel
#    set -l col_git (set_color a6e3a1)     # Hijau sage
#    set -l col_ok (set_color b4befe)      # Lavender
#    set -l col_err (set_color f38ba8)     # Merah muda pastel
#    set -l normal (set_color normal)

#    # Tampilkan direktori saat ini (disingkat otomatis, misal: ~/.c/fish)
#    echo -n -s $col_dir (prompt_pwd) $normal

#    # Tampilkan branch Git jika berada di dalam repositori Git
#    set -l git_branch (git branch --show-current 2>/dev/null)
#    if test -n "$git_branch"
#        echo -n -s " " $col_git "($git_branch)" $normal
#    end

#    # Simbol prompt berubah warna jika perintah sebelumnya eror
#    if test $last_status -eq 0
#        echo -n -s " " $col_ok "❯ " $normal
#    else
#        echo -n -s " " $col_err "❯ " $normal
#    end
#end

# Konfigurasi prompt kiri (2 baris: direktori penuh dengan ~ di atas, kursor di bawah)
function fish_prompt
    # Baris kosong sebelum prompt baru
    echo

    set -l last_status $status
    
    # Warna palet
    set -l col_dir (set_color 89b4fa)     # Biru pastel
    set -l col_git (set_color a6e3a1)     # Hijau sage
    set -l col_ok (set_color b4befe)      # Lavender
    set -l col_err (set_color f38ba8)     # Merah muda pastel
    set -l normal (set_color normal)

    # Baris pertama: direktori lengkap (hanya $HOME yang disingkat jadi ~) + branch Git
    set -l full_dir (string replace -r "^$HOME" "~" "$PWD")
    echo -n -s $col_dir $full_dir $normal

    set -l git_branch (git branch --show-current 2>/dev/null)
    if test -n "$git_branch"
        echo -n -s " " $col_git "($git_branch)" $normal
    end

    # Pindah ke baris kedua untuk kursor mengetik
    echo

    # Baris kedua: simbol prompt berubah warna jika perintah sebelumnya eror
    if test $last_status -eq 0
        echo -n -s $col_ok "••• " $normal
    else
        echo -n -s $col_err "••• " $normal
    end
end


# Kosongkan prompt kanan agar tetap bersih
#function fish_right_prompt
#end
#
# Konfigurasi prompt kanan (Tanggal dan Jam)
function fish_right_prompt
    set -l col_time (set_color a6e3a1)    # Abu-abu redup
    set -l normal (set_color normal)

    # Format: Tanggal/Bulan/Tahun Jam:Menit
    echo -n -s $col_time (date "+%-I:%M %p") $normal
end

