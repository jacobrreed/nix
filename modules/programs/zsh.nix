{ den, ... }:
let
  settings = import ../../settings.nix;
in
{
  den.aspects.shell-zsh.homeManager =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.fzf = {
        enable = true;
        enableZshIntegration = false;
      };

      programs.zsh = {
        enable = true;

        history = {
          size = 10000000;
          save = 10000000;
          path = "${config.home.homeDirectory}/.zsh_history";
          extended = true;
          share = true;
          ignoreDups = true;
          ignoreAllDups = true;
          ignoreSpace = true;
          expireDuplicatesFirst = true;
        };

        historySubstringSearch.enable = true;

        autosuggestion = {
          enable = true;
          strategy = [
            "history"
            "completion"
            "match_prev_cmd"
          ];
        };

        enableCompletion = true;
        completionInit = ''
          autoload -Uz compinit
          compinit -C

          if (( $+functions[enable-fzf-tab] )); then
            enable-fzf-tab
          fi
        '';

        antidote = {
          enable = true;
          plugins = [
            "Aloxaf/fzf-tab"
            "trystan2k/zsh-tab-title"
            "zdharma-continuum/fast-syntax-highlighting"
            "ohmyzsh/ohmyzsh path:plugins/colored-man-pages"
            "ohmyzsh/ohmyzsh path:plugins/fancy-ctrl-z"
            "zsh-users/zsh-completions"
            "jeffreytse/zsh-vi-mode kind:defer"
          ];
        };

        sessionVariables = {
          XDG_CONFIG_HOME = "${config.home.homeDirectory}/.config";
          ZVM_SYSTEM_CLIPBOARD_ENABLED = "true";
          ZSH_AUTOSUGGEST_STRATEGY = "history completion match_prev_cmd";
          ZSH_DISABLE_COMPFIX = "true";
          NODE_OPTIONS = "--max-old-space-size=8192";
          DISABLE_AUTO_TITLE = "true";
          ZSH_TAB_TITLE_DISABLE_AUTO_TITLE = "false";
          ZSH_TAB_TITLE_ONLY_FOLDER = "true";
          ZSH_TAB_TITLE_CONCAT_FOLDER_PROCESS = "true";
          FZF_PREVIEW_ADVANCED = "bat";
          FZF_DEFAULT_OPTS = "--color=fg:#ebfafa,bg:#282a36,hl:#37f499 --color=fg+:#ebfafa,bg+:#212337,hl+:#37f499 --color=info:#f7c67f,prompt:#04d1f9,pointer:#7081d0 --color=marker:#7081d0,spinner:#f7c67f,header:#323449 --height 80% --layout reverse --border";
          FZF_PATH = "${config.home.homeDirectory}/.config/fzf";
          FZF_CTRL_T_COMMAND = "";
          _ZO_EXCLUDE_DIRS = "/Applications/**:**/node_modules";
          _ZO_RESOLVE_SYMLINKS = "0";
          PYENV_ROOT = "${config.home.homeDirectory}/.pyenv";
          CMAKE_PREFIX_PATH = "/usr/local:$CMAKE_PREFIX_PATH";
          LD_LIBRARY_PATH = "/usr/local/lib:$LD_LIBRARY_PATH";
          LS_COLORS = "rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:";
          http_proxy = "http://www-proxy.us.oracle.com:80/";
          https_proxy = "http://www-proxy.us.oracle.com:80/";
          HTTP_PROXY = "http://www-proxy.us.oracle.com:80/";
          HTTPS_PROXY = "http://www-proxy.us.oracle.com:80/";
          no_proxy = "localhost,127.0.0.1,.oracle.com,.oracleiaas.com,.oraclecloud.com,.oraclecorp.com,.grungy.us";
          EDITOR = "nvim";
          VISUAL = "nvim";
        };

        shellAliases = {
          dev = "cd ~/dev";
          findhere = "find . -name";
          e = "nvim";
          lg = "lazygit";
          ly = "lazygit --work-tree ~/dotfiles --git-dir ~/dotfiles/.git";
          l = "ls -Al";
          cat = "bat";
          htop = "btop";
          top = "btop";
          brewup = "brew upgrade && cd ~/.config/brew && ./brewbackup.sh";
          cmakeninja = "cmake -S . -B build -G Ninja";
        };

        setOptions = [
          "promptsubst"
          "BANG_HIST"
          "HIST_REDUCE_BLANKS"
          "HIST_VERIFY"
          "HIST_BEEP"
          "HIST_FIND_NO_DUPS"
          "HIST_SAVE_NO_DUPS"
          "SHARE_HISTORY"
          "INC_APPEND_HISTORY"
        ];

        initContent = lib.mkMerge [
          (lib.mkBefore ''
              zmodload zsh/nearcolor
              ZVM_INIT_MODE=sourcing

              source <(${pkgs.fzf}/bin/fzf --zsh)

              zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
              zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
              zstyle ':completion:*' menu no
              zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd $realpath'
              zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'lsd $realpath'
              zstyle ':fzf-tab:*' fzf-command fzf

            function zvm_after_lazy_keybindings_setup() {
              bindkey '^I' fzf-tab-complete
            }

            function zvm_after_init() {
              if (( $+widgets[fzf-history-widget] )); then
                bindkey '^R' fzf-history-widget
                bindkey -M emacs '^R' fzf-history-widget
                bindkey -M viins '^R' fzf-history-widget
                bindkey -M vicmd '^R' fzf-history-widget
              fi
              setopt SHARE_HISTORY INC_APPEND_HISTORY HIST_REDUCE_BLANKS
            }

            export PATH=$PATH:/opt/cuda/bin:$HOME/.yarn/bin:$HOME/.cargo/bin:$HOME/.rd/bin:$HOME/dev/bin:$HOME/.local/bin:$HOME/go/bin:/Applications/flameshot.app/
            [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"

            findsyms() {
              local search_path="''${1:-.}"
              find "$search_path" -type l -ls
            }

            deleteall() {
              find . -name "$1" -exec rm -rf {} \;
            }

            drs() {
              nix build "${settings.repoDirectory}#darwinConfigurations.${settings.hostname}.system" && sudo ./result/activate
            }

            y() {
              local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
              yazi "$@" --cwd-file="$tmp"
              if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
                builtin cd -- "$cwd"
              fi
              rm -f -- "$tmp"
            }

            yy() { y "$@"; }

            if [[ "$TERM" == "xterm-kitty" ]]; then
              alias s="kitten ssh"
              alias icat="kitten icat"
              alias ssh="kitten ssh"
              alias d="kitten diff"
              kk() {
                kitten @ send-text --match-tab state:focused $1 && kitten @ send-key --match-tab state:focused Enter
              }
            fi

            _ssh_pkcs11_provider() {
              local path
              for path in /usr/local/lib/libykcs11.dylib /usr/lib64/opensc-pkcs11.so /usr/local/lib/opensc-pkcs11.so; do
                [[ -e "$path" ]] && print -r -- "$path" && return 0
              done
              return 1
            }

            reload-ssh() {
              local provider
              provider="$(_ssh_pkcs11_provider)" || {
                echo "No supported PKCS#11 provider found."
                return 1
              }
              ssh-add -e "$provider" >/dev/null 2>&1
              ssh-add -s "$provider"
            }

            timezsh() {
              shell=''${1-$SHELL}
              for i in $(seq 1 10); do /usr/bin/time $shell -i -c exit; done
            }

            ffmpeg-downsize() {
              if ! command -v ffmpeg &> /dev/null; then echo "ffmpeg not found. Please install ffmpeg."; return 1; fi
              if [ $# -eq 0 ]; then echo "Usage: movconvert <inputfile.mov>"; return 1; fi
              local output="''${1%.*}"
              ffmpeg -i "$1" -c:v libx264 -c:a copy -crf 20 "''${output}-small.mov"
            }

            ffmpeg-togif() {
              if ! command -v ffmpeg &> /dev/null; then echo "ffmpeg not found. Please install ffmpeg."; return 1; fi
              if [ $# -ne 3 ]; then echo "Usage: togif <input.mp4> <start_time> <duration>"; return 1; fi
              local input="$1" start="$2" duration="$3" base="''${input%.mp4}"
              ffmpeg -ss "$start" -t "$duration" -i "$input" -vf "fps=30,scale=400:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0 "''${base}.gif"
            }

            _ssh_agent_ready() {
              local output
              [[ -n "$SSH_AUTH_SOCK" && -S "$SSH_AUTH_SOCK" ]] || return 1
              output="$(ssh-add -l 2>&1)"
              [[ $? -eq 0 || "$output" == *"The agent has no identities"* ]]
            }

            _ensure_ssh_agent() {
              [[ -n "$SSH_TTY" ]] && return 0
              local agent_sock="$HOME/.ssh/agent.sock"
              export SSH_AUTH_SOCK="$agent_sock"
              _ssh_agent_ready && return 0
              rm -f "$agent_sock"
              export SSH_AUTH_SOCK="$agent_sock"
              if ! _ssh_agent_ready; then
                eval "$(ssh-agent -a "$agent_sock" -s)" >/dev/null
              fi
            }

            _ssh_agent_has_key() {
              local key="$1" pubkey="''${1}.pub" fingerprint
              [[ -r "$pubkey" ]] || return 1
              fingerprint="$(ssh-keygen -lf "$pubkey" 2>/dev/null | awk '{print $2}')"
              [[ -n "$fingerprint" ]] || return 1
              ssh-add -l 2>/dev/null | grep -Fq "$fingerprint"
            }

            _ensure_ssh_key() {
              local key="$HOME/.ssh/id_ed25519_jacobrreed"
              [[ -r "$key" ]] || return 0
              _ssh_agent_has_key "$key" && return 0
              ssh-add --apple-use-keychain "$key" 2>/dev/null || ssh-add "$key"
            }

            ensure-ssh() {
              _ensure_ssh_agent
              _ensure_ssh_key
              if [[ -f "$HOME/.ssh/scm-script.sh" ]]; then
                scm-ssh() {
                  local bash_path
                  bash_path="$(command -v bash 2>/dev/null)"
                  [[ -n "$bash_path" ]] || bash_path="/bin/bash"
                  "$bash_path" "$HOME/.ssh/scm-script.sh" "$@"
                }
                scm-ssh start_agent >/dev/null 2>&1
              fi
            }

            ensure-ssh

              eval "$(pay-respects zsh --alias)"
          '')
        ];
      };
    };
}
