# OrangeFox Recovery — Samsung Galaxy A12s (`a12s`)

Automação de compilação do **OrangeFox Recovery** para o **Samsung Galaxy A12s (SM-A127F · exynos850)**, usando os manifests oficiais do OrangeFox ([`SaneHyuke/OrangeFox_Sync`](https://github.com/SaneHyuke/OrangeFox_Sync), espelho de `gitlab.com/OrangeFox/Manifest.git`, para `fox_16.0`; `OrangeFox/sync.git` para `fox_14.1`/`fox_12.1`) e o device tree [`android_device_samsung_a127x`](https://github.com/SaneHyuke/android_device_samsung_a127x.git).

## Manifests suportados

O workflow usa os manifests do OrangeFox no formato:

- `fox_16.0`
- `fox_14.1`
- `fox_12.1`

> Para o SM-A127F (Exynos 850), `fox_12.1` costuma ser a base mais compatível com a device tree atual. `fox_16.0`/`fox_14.1` podem exigir ajustes adicionais na árvore do dispositivo.

## Estrutura

```text
.
├── .github/workflows/
│   ├── orangefox-build.yml
│   └── release-checksum-audit.yml
├── device/samsung/a12s/
│   ├── AndroidProducts.mk
│   ├── BoardConfig.orangefox.mk
│   ├── fox_a12s.mk
│   └── vendorsetup.sh
└── scripts/
    └── convert-twrp-to-fox.sh
```

## Como executar no GitHub

1. Envie os arquivos para a branch `main`.
2. Abra **Actions** → **OrangeFox Recovery Build (a12s)** → **Run workflow**.
3. Selecione o `manifest_branch` (`fox_16.0`, `fox_14.1` ou `fox_12.1`) e os demais parâmetros.
4. Aguarde a compilação. Os artefatos ficam no run (Artifacts) e também são publicados em Release (conforme `release_channel`).

## O que o workflow faz

- Sincroniza o manifest: `repo init -u https://github.com/SaneHyuke/OrangeFox_Sync.git -b fox_16.0` para `fox_16.0` (espelho de `https://gitlab.com/OrangeFox/Manifest.git`); para `fox_14.1`/`fox_12.1`, usa `orangefox_sync.sh --branch <14.1|12.1>` (minimal-manifest da TWRP + patches).
- Clona a device tree base e aplica os overlays OrangeFox (`scripts/convert-twrp-to-fox.sh`).
- Faz `lunch` do produto `fox_a12s` (com fallback de formato para manifests AOSP 14+).
- Compila `recoveryimage` (ou `bootimage`/`vendorbootimage`) com paralelismo limitado para reduzir OOM.
- Empacota `OrangeFox-*.zip`, `recovery.img`, `*-odin.tar` e `SHA256SUMS.txt`.
