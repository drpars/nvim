# Neovim yapılandırmam

**Linux ve Windows'ta aynı depoyla çalışan**, Lua ile yazılmış kişisel Neovim yapılandırması.
Arch Linux ve Windows 11'de kullanılıyor.

- **Kod zekâsı:** tamamlama, hata gösterimi, tanıma gitme, yeniden adlandırma (LSP)
- **Arama:** dosya adı ve içerikte hızlı arama (Telescope, fzf)
- **Git:** lazygit, satır satır değişiklik işaretleri, fark görünümü
- **Python hata ayıklama**, kod biçimlendirme, Markdown önizleme
- **Görünüm:** Tokyo Night teması, saydam arka plan

Eklentiler, dil sunucuları ve sözdizimi ayrıştırıcıları ilk açılışta kendiliğinden kurulur.

## Kurulum

Neovim **0.12 veya üstü** ve terminalde seçili bir [Nerd Font](https://www.nerdfonts.com) gerekir.
Zaten bir Neovim yapılandırman varsa önce klasörünü yedekle.

### Arch Linux

```bash
sudo pacman -S --needed neovim git base-devel tree-sitter-cli nodejs npm python \
  ripgrep fd fzf lazygit unzip wl-clipboard ttf-jetbrains-mono-nerd
git clone https://github.com/drpars/nvim.git ~/.config/nvim
nvim
```

### Windows

[Scoop](https://scoop.sh) ve PowerShell 7 ile:

```powershell
scoop install git
scoop bucket add extras
scoop bucket add nerd-fonts
scoop install neovim gcc make tree-sitter nodejs python ripgrep fd fzf lazygit JetBrainsMono-NF
git clone https://github.com/drpars/nvim.git $env:LOCALAPPDATA\nvim
nvim
```

İlk açılış birkaç dakika sürebilir. Bitince Neovim'i kapatıp aç; sorun olursa `:checkhealth` ve `:Mason` yol gösterir.

## Temel kısayollar

`<leader>` **boşluk** tuşudur. Tüm liste için Neovim içinde `F1`'e bas.

| Tuş | İşlev |
|---|---|
| `<F1>` | Bütün kısayolları göster |
| `ff` | Dosya bul |
| `fg` | Dosya içeriklerinde ara |
| `fr` | Son açılan dosyalar |
| `<leader>e` | Dosya gezgini |
| `<C-s>` | Kaydet |
| `<S-h>` / `<S-l>` | Önceki / sonraki dosya |
| `<S-q>` | Dosyayı kapat |
| `<C-x>` | Yüzen terminali aç / kapat |
| `<leader>gg` | lazygit |
| `<leader>f` | Dosyayı biçimlendir |
| `<leader>m` | Markdown önizleme |
| `gd` / `gR` | Tanıma git / kullanıldığı yerler |
| `K` | Açıklamayı göster |
| `<F2>` / `<F4>` | Yeniden adlandır / önerilen düzeltmeler |
| `<F5>` / `<F9>` | Hata ayıklamayı başlat / kesme noktası koy |

## Linux ve Windows farkları

İki sistem aynı dalı (`main`) kullanır. Farklar kod içinde `vim.fn.has("win32")` koşuluyla ayrılır:

| | Linux | Windows |
|---|---|---|
| Yüzen terminal | zsh | PowerShell 7 |
| Önizleme tarayıcısı | Firefox, yeni pencere | Varsayılan tarayıcı |
| Ayrıştırıcı derleyicisi | Sistem derleyicisi | MSVC yoksa `gcc` |

Windows'ta `chmod` kısayolları (`<leader>+`, `<leader>-`) ve açılış ekranındaki "Config" seçeneği çalışmaz.

## Dosya düzeni

```
init.lua               Başlangıç noktası
lua/drpars/core/       Genel ayarlar ve kısayollar
lua/drpars/plugins/    Her eklentinin ayarı kendi dosyasında
lua/drpars/lsp.lua     Dil sunucusu kısayolları ve hata görünümü
after/lsp/             Dil sunucularına özel ayarlar
```

Yeni eklenti için `lua/drpars/plugins/` altına bir dosya eklemek yeterli.

## Güncelleme

Yapılandırma klasöründe `git pull`, ardından Neovim içinde `:Lazy sync`.
Eklenti sürümleri depoda sabitlenmez (`lazy-lock.json` yok sayılır); iki bilgisayarda sürümler farklı olabilir.
