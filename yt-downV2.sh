echo -e " \033[42m█░░█ ▀▀█▀▀ ░ ░ █▀▀▄ █▀▀█ █░░░█ █▀▀▄ █░░ █▀▀█ █▀▀█ █▀▀▄ █▀▀ █▀▀█ \033[0m"
echo -e " \033[42m█▄▄█ ░░█░░ ▀ ▀ █░░█ █░░█ █▄█▄█ █░░█ █░░ █░░█ █▄▄█ █░░█ █▀▀ █▄▄▀ \033[0m"
echo -e " \033[42m▄▄▄█ ░░▀░░ ░ ░ ▀▀▀░ ▀▀▀▀ ░▀░▀░ ▀░░▀ ▀▀▀ ▀▀▀▀ ▀░░▀ ▀▀▀░ ▀▀▀ ▀░▀▀ \033[0m"

echo "🅈 🅃  - 🄳 🄾 🅆 🄽 🄻 🄾 🄰 🄳 🄴 🅁    ▀▀█▀▀  download any Video you want   "
echo -e "\033[31m ᑕᖇEᗩTEᗪ ᗷY @abde_mr_7 \033[0m"

yt-dlp --version &> .iniauoml.txt
if [ $? -ne 0 ]; then
    echo "yt-dlp غير مثبت. يرجى تثبيته أولاً."
    
    echo -e "\nاختر نظام التشغيل الخاص بك:"
    echo "1) Debian / Ubuntu / Linux Mint (apt)"
    echo "2) Fedora / RHEL / CentOS (dnf/yum)"
    echo "3) Arch Linux / Manjaro (pacman)"
    echo "4) macOS (Homebrew)"
    echo "5) Windows (Winget)"

    read -p "أدخل رقم الخيار: " system_choice
    
    case $system_choice in
        1)
            echo "تثبيت yt-dlp على Debian/Ubuntu..."
            sudo apt update
            sudo apt install -y python3-pip
            sudo pip3 install yt-dlp
            ;;
        2)
            echo "تثبيت yt-dlp على Fedora/RHEL/CentOS..."
            sudo dnf install -y yt-dlp || sudo yum install -y yt-dlp
            ;;
        3)
            echo "تثبيت yt-dlp على Arch Linux/Manjaro..."
            sudo pacman -S --noconfirm yt-dlp
            ;;
        4)
            echo "تثبيت yt-dlp على macOS..."
            brew install yt-dlp
            ;;
        5)
            echo "تثبيت yt-dlp على Windows..."
            winget install yt-dlp
            ;;
        *)
            echo "خيار غير صالح. المتابعة بدون تثبيت..."
            ;;
    esac
    
    yt-dlp --version &> /dev/null
    if [ $? -ne 0 ]; then
        echo -e "\033[31mتحذير: yt-dlp غير مثبت. قد يفشل التحميل.\033[0m"
        read -p "هل تريد المتابعة على أي حال؟ (y/n): " continue_choice
        if [[ ! "$continue_choice" =~ ^[Yy]$ ]]; then
            echo "إلغاء العملية..."
            exit 1
        fi
    else
        echo -e "\033[32m✓ yt-dlp مثبت بنجاح!\033[0m"
    fi
fi


echo -e "\033[46m أدخل رابط URL: \033[0m"
read URL


if [ -z "$URL" ]; then
    echo -e "\033[31mخطأ: الرابط فارغ!\033[0m"
    exit 1
fi

echo -e "\nاختر جودة الفيديو:"
echo "1) أفضل جودة متاحة"
echo "2) 1080p (افتراضي)"
echo "3) 720p"
echo "4) 480p"
echo "5) الصوت فقط"
read -p "أدخل رقم الخيار [2]: " quality_choice

case $quality_choice in
    1)
        quality_option=""
        quality_name="أفضل جودة"
        ;;
    3)
        quality_option='-f "best[height<=720]"'
        quality_name="720p"
        ;;
    4)
        quality_option='-f "best[height<=480]"'
        quality_name="480p"
        ;;
    5)
        quality_option="-f bestaudio -x --audio-format mp3"
        quality_name="الصوت فقط (MP3)"
        ;;
    2|"")
        quality_option='-f "best[height<=1080]"'
        quality_name="1080p"
        ;;
    *)
        echo "خيار غير صالح. استخدام الإعداد الافتراضي (1080p)."
        quality_option='-f "best[height<=1080]"'
        quality_name="1080p"
        ;;
esac

echo -e "\nاختر مكان حفظ الملف:"
echo "1) المجلد الحالي (افتراضي)"
echo "2) مجلد التنزيلات"
echo "3) تحديد مسار مخصص"
read -p "أدخل رقم الخيار [1]: " path_choice

case $path_choice in
    1|"")
        download_path="."
        ;;
    2)
        if [[ "$OSTYPE" == "darwin"* ]]; then
            download_path="$HOME/Downloads"
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            download_path="$HOME/Downloads"
        elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
            download_path="$USERPROFILE/Downloads"
        else
            download_path="."
        fi
        ;;
    3)
        read -p "أدخل المسار الكامل: " custom_path
        if [ -d "$custom_path" ]; then
            download_path="$custom_path"
        else
            echo "المسار غير موجود. استخدام المجلد الحالي."
            download_path="."
        fi
        ;;
    *)
        download_path="."
        ;;
esac

echo -e "\n\033[44m بدء تحميل الفيديو... \033[0m"
echo -e "الرابط: $URL"
echo -e "الجودة: $quality_name"
echo -e "المسار: $download_path"

if [ -n "$quality_option" ]; then
    eval "yt-dlp $quality_option --merge-output-format mp4 -o '$download_path/%(title)s.%(ext)s' '$URL'" 2>&1 | tee .iniauoml.txt
else
    yt-dlp --merge-output-format mp4 -o "$download_path/%(title)s.%(ext)s" "$URL" 2>&1 | tee .iniauoml.txt
fi

if [ ${PIPESTATUS[0]} -eq 0 ]; then
    echo -e "\n\033[42m ✓ تم التحميل بنجاح! \033[0m"
else
    echo -e "\n\033[41m ✗ حدث خطأ أثناء التحميل \033[0m"

fi
