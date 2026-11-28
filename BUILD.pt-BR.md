# Como compilar

## Requisitos

- Windows 10 ou 11, 64 bits.
- Rust instalado pelo [rustup](https://rustup.rs). A versão indicada em `rust-toolchain.toml` será instalada automaticamente na primeira compilação.
- Visual Studio 2022 Build Tools com a carga de trabalho **Desenvolvimento para desktop com C++** e o Windows SDK.
- Git.

## Etapas

Abra o PowerShell na pasta do projeto e execute:

```powershell
rustup toolchain install
cargo build --profile diag --features diagnostics --locked -p victory
```

O executável será criado em `target\diag\victory.exe`.

Para gerar os pacotes de distribuição usados pelo projeto, execute:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\package-release.ps1 -Tag v26.11.4 -Victory target\diag\victory.exe -Out .\dist
```

O comando gera os arquivos zip em `dist`. A compilação local pode não ser idêntica ao binário publicado, por causa dos caminhos, horários e detalhes da cadeia de ferramentas.

## Componentes externos

No primeiro início, o launcher baixa componentes oficiais da Microsoft (DirectX 12 Agility SDK) e da AMD (FidelityFX SDK). Cada arquivo é conferido por SHA-256 antes de ser instalado. Os componentes mantêm as próprias licenças.

O projeto não inclui nem distribui arquivos do jogo; use os arquivos da sua própria cópia.
