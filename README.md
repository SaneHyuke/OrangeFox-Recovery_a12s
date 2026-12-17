# OrangeFox Recovery R17.0 — Samsung Galaxy A12s (`a12s`)

Automação de compilação do **OrangeFox Recovery R17.0** baseado no **Android 17** para o **Samsung Galaxy A12s (SM-A127F · exynos850)**, utilizando o device tree base [`twrpdtgen/android_device_samsung_a12s`](https://github.com/twrpdtgen/android_device_samsung_a12s.git).

## Estrutura Gerada

```text
.
├── .github/workflows/
│   ├── orangefox-r17-build.yml
│   └── release-checksum-audit.yml
├── device/samsung/a12s/
│   ├── AndroidProducts.mk
│   ├── BoardConfig.orangefox.mk
│   ├── fox_a12s.mk
│   └── vendorsetup.sh
└── scripts/
    └── convert-twrp-to-fox.sh
```

## Como Executar no GitHub

1. Crie um repositório no GitHub e envie todos os arquivos deste pacote para a branch `main`:
   ```bash
   git init
   git add .
   git commit -m "chore: setup OrangeFox R17.0 Android 17 CI for a12s"
   git branch -M main
   git remote add origin https://github.com/SEU_USUARIO/orangefox_a12s.git
   git push -u origin main
   ```
2. No GitHub, acesse **Settings → Actions → General → Workflow permissions** e habilite **Read and write permissions** (necessário para publicar Releases automaticamente).
3. Acesse a aba **Actions**, selecione **OrangeFox R17.0 Build (a12s · Android 17)** e clique em **Run workflow**.

## Parâmetros Configurados

| Parâmetro | Valor |
| --- | --- |
| Dispositivo | Samsung Galaxy A12s (`a12s` / SM-A127F) |
| SoC / Arquitetura | exynos850 / ARM64 |
| OrangeFox | R17.0 (Unofficial) |
| Manifest | `https://gitlab.com/OrangeFox/Manifest.git` (`fox_17.0`, fallback: `fox_16.0`) |
| Lunch / Target | `fox_a12s-<release>-eng` / `mka recoveryimage` |
| Tela / Status Bar | 720x1600px (status height: 80px) |

## Instalação no Aparelho (Odin / Recovery)

- **Via Samsung Odin (PC):** Extraia o arquivo `*-odin.tar` da GitHub Release, abra o Odin, carregue no slot **AP** e reinicie diretamente para o modo Recovery após o flash.
- **Via OrangeFox / TWRP existente:** Copie o arquivo `OrangeFox-R17.0-*.zip` ou `recovery.img` e faça o flash diretamente pela partição `recovery`.
- **Verificação:** Confira os hashes em `SHA256SUMS.txt` antes de gravar a imagem no dispositivo.
