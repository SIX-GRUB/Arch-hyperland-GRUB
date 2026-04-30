# =============================================
# Zsh Configuration - Arch + Hyprland
# =============================================

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

# cd que lista automáticamente el contenido
cd() {
  builtin cd "$@" && ls
}

# qcopy - Copiar archivos al portapapeles con fzf (útil para LLMs)
qcopy() {
    if ! command -v wl-copy &> /dev/null; then
        echo "Error: 'wl-copy' is not installed. Please install wl-clipboard."
        return 1
    fi

    if ! command -v fzf &> /dev/null; then
        echo "Error: 'fzf' is not installed. Please install fzf."
        return 1
    fi

    local PREVIEW_CMD="cat {}"
    if command -v bat &> /dev/null; then
        PREVIEW_CMD="bat --style=numbers --color=always {}"
    elif command -v batcat &> /dev/null; then
        PREVIEW_CMD="batcat --style=numbers --color=always {}"
    fi

    local selected_files
    selected_files=$(find . -type f -not -path "*/\.git/*" 2>/dev/null | fzf --multi \
        --layout=reverse \
        --preview="$PREVIEW_CMD" \
        --preview-window=right:60%:wrap \
        --prompt="Select files > " \
        --header="TAB = select | ENTER = copy | ESC = cancel")

    if [[ -z "$selected_files" ]]; then
        echo "No files selected."
        return 0
    fi

    local temp_file
    temp_file=$(mktemp)

    while IFS= read -r file; do
        local clean_file="${file#./}"
        echo "file name: $clean_file" >> "$temp_file"
        echo "file contents:" >> "$temp_file"
        cat "$file" >> "$temp_file"
        echo -e "\n----------------------------------------\n" >> "$temp_file"
    done <<< "$selected_files"

    cat "$temp_file" | wl-copy
    echo "Success! Copied $(echo "$selected_files" | wc -l) file(s) to clipboard."

    rm -f "$temp_file"
}

# fetch - Fastfetch con colores de Matugen
function fetch() {
    local color_file="/tmp/qs_colors.json"
    local config_path="/tmp/qs_fastfetch.jsonc"
    
    if [ "$color_file" -nt "$config_path" ] || [ ! -f "$config_path" ]; then
        
        local c_blue=$(grep -E '"blue"\s*:\s*"[^"]+"' "$color_file" 2>/dev/null | cut -d '"' -f 4)
        c_blue=${c_blue:-"#89b4fa"}
        
        local c_sapphire=$(grep -E '"sapphire"\s*:\s*"[^"]+"' "$color_file" 2>/dev/null | cut -d '"' -f 4)
        c_sapphire=${c_sapphire:-"#74c7ec"}
        
        local c_teal=$(grep -E '"teal"\s*:\s*"[^"]+"' "$color_file" 2>/dev/null | cut -d '"' -f 4)
        c_teal=${c_teal:-"#94e2d5"}
        
        local c_mauve=$(grep -E '"mauve"\s*:\s*"[^"]+"' "$color_file" 2>/dev/null | cut -d '"' -f 4)
        c_mauve=${c_mauve:-"#cba6f7"}
        
        local c_text=$(grep -E '"text"\s*:\s*"[^"]+"' "$color_file" 2>/dev/null | cut -d '"' -f 4)
        c_text=${c_text:-"#cdd6f4"}

        local palette_hexes=()
        for col in red peach yellow green sapphire mauve pink; do
            local val=$(grep -E "\"$col\"\s*:\s*\"[^\"]+\"" "$color_file" 2>/dev/null | cut -d '"' -f 4)
            case $col in
                red) val=${val:-"#f38ba8"} ;;
                peach) val=${val:-"#fab387"} ;;
                yellow) val=${val:-"#f9e2af"} ;;
                green) val=${val:-"#a6e3a1"} ;;
                sapphire) val=${val:-"#74c7ec"} ;;
                mauve) val=${val:-"#cba6f7"} ;;
                pink) val=${val:-"#f5c2e7"} ;;
            esac
            palette_hexes+=("$val")
        done

        local palette_str=""
        for hex in "${palette_hexes[@]}"; do
            hex="${hex//\#/}"
            local r=\( ((16# \){hex:0:2}))
            local g=\( ((16# \){hex:2:2}))
            local b=\( ((16# \){hex:4:2}))
            palette_str+="\\\\e[38;2;\( {r}; \){g};${b}m● \\\\e[0m"
        done

        cat > "$config_path" <<EOF
{
  "\$schema": "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json",
  "logo": {
    "source": "arch_small",
    "color": {
      "1": "$c_blue",
      "2": "$c_sapphire"
    },
    "padding": { "top": 1, "left": 2, "right": 3 }
  },
  "display": {
    "separator": "  ",
    "color": { "separator": "$c_text" }
  },
  "modules": [
    "break",
    { "type": "title", "format": "{1}", "color": { "user": "$c_blue" } },
    "break",
    { "type": "os",      "key": "󱄅 os ",  "keyColor": "$c_blue" },
    { "type": "cpu",     "key": " cpu",   "keyColor": "$c_sapphire" },
    { "type": "memory",  "key": "󰘚 ram",   "keyColor": "$c_teal" },
    { "type": "shell",   "key": " sh ",   "keyColor": "$c_mauve" },
    "break",
    { "type": "command", "key": " ", "text": "echo -e '$palette_str'" }
  ]
}
EOF
    fi

    fastfetch -c "$config_path"
}

# pasteimg - Pegar imagen del portapapeles
pasteimg() {
    local name="${1:-clipboard.png}"
    [[ "$name" != *.png ]] && name="$name.png"
    wl-paste --type image/png | tee "$name" > /dev/null
    echo "Image saved as $name"
}

# fetch al abrir la terminal
fetch