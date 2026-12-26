# OrangeFox Recovery — Samsung Galaxy (`a12s` / `m12` / `a21s`)

Automação de compilação do **OrangeFox Recovery** para o **Samsung Galaxy A12s (SM-A127F), M12 (SM-M127F) e A21s (SM-A217F)** — todos Exynos 850 (`universal3830`) —, utilizando os manifests oficiais do OrangeFox (`gitlab.com/OrangeFox/sync.git` para `fox_14.1`/`fox_12.1`; `https://gitlab.com/OrangeFox/Manifest.git` para `fox_16.0` — Android 16) e device trees TWRP (fork `SaneHyuke/twrp_a127m` para o A12s; `SaneHyuke/twrp_m127f` para o M12; `SaneHyuke/twrp_a217f` para o A21s).

## Estrutura Gerada

```text
.
├── .github/workflows/
│   ├── orangefox-recovery-builder.yml
│   └── release-checksum-audit.yml
└── device/samsung/
    ├── a12s/   (Galaxy A12s SM-A127F)
    ├── m12/    (Galaxy M12 SM-M127F)
    └── a21s/   (Galaxy A21s SM-A217F)
        └── AndroidProducts.mk, BoardConfig.orangefox.mk, fox_<codename>.mk, vendorsetup.sh
└── scripts/
    └── convert-twrp-to-fox.sh
```

## Como Executar no GitHub

1. Envie todos os arquivos deste pacote para a branch `main` do seu repositório.
2. Na aba **Actions**, selecione **OrangeFox Recovery Builder** e clique em **Run workflow**: escolha `device_codename` (`a12s` padrão, `m12` ou `a21s` — trees TWRP do `twrpdtgen`) e o manifest (padrão `fox_14.1`; `fox_12.1` e `fox_16.0` também disponíveis).
