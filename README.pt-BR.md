# Neves Launcher Lite

Versão personalizada do [KLBF Lab original](https://github.com/PastiiJay/klbf-lab), com interface em português do Brasil e identidade visual Neves Launcher Lite. A marca é independente e não oficial.

> Projeto comunitário não oficial. Mantém os créditos e a licença GPL-3.0-or-later da base. Não contém arquivos do jogo: use os arquivos da sua própria cópia.

## Como baixar e usar

1. Acesse [Baixar Neves Launcher Lite](https://github.com/euvictormonte/neveslauncherlite/releases/latest) e baixe **Neves-Launcher-Lite.zip**. Essa é a versão pronta; não precisa instalar Rust nem Visual Studio. Se a página informar que ainda não há uma versão publicada, volte mais tarde.
2. Extraia o ZIP. Abra a pasta **Neves Launcher Lite** e dê dois cliques em **Neves Launcher Lite.cmd**. Não escolha o ZIP do código-fonte em **Code → Download ZIP**: ele é destinado a quem vai compilar o projeto.
3. Na primeira abertura, selecione a pasta da sua própria cópia do jogo que contém `game_scarlett_master.exe`. Se não souber onde ela está, procure esse arquivo no Explorador de Arquivos e selecione a pasta que o contém. O caminho será lembrado.
4. Ajuste as opções se quiser e clique em **Jogar**. Na primeira execução, os shaders são preparados e essa etapa pode levar alguns minutos.

O pacote não inclui os arquivos do jogo. É necessário ter uma cópia legítima. O launcher baixa componentes oficiais da Microsoft e da AMD na primeira inicialização; mantenha a conexão com a internet nesse primeiro uso.

> O Windows pode exibir um aviso do SmartScreen porque o launcher não tem assinatura digital. Só permita a execução se tiver baixado o pacote pela página oficial de Releases deste projeto.

## Compilar a partir do código-fonte (opcional)

Para compilar em vez de baixar a versão pronta, use Windows 10 ou 11 de 64 bits e instale [Rust pelo rustup](https://rustup.rs) e Visual Studio Build Tools com a carga **Desenvolvimento para desktop com C++** e o Windows SDK. Se essa carga já estiver instalada no Visual Studio, não precisa instalar os Build Tools separadamente.

Baixe o código-fonte com **Code → Download ZIP** ou clone o repositório. Abra o PowerShell na pasta que contém `Cargo.toml` e rode:

```powershell
cargo build --profile diag --features diagnostics --locked -p victory
```

A primeira compilação baixa dependências e pode demorar alguns minutos. O projeto usa o alvo Rust `x86_64-pc-windows-msvc`, que precisa do linker e das bibliotecas do MSVC. Se `cargo` não for reconhecido, reabra o PowerShell após instalar Rust. Se faltarem ferramentas C++, confira no Visual Studio Installer se **Desenvolvimento para desktop com C++** e o Windows SDK estão selecionados. Depois da compilação, abra **Neves Launcher Lite.cmd**.

### 5. Carregue um salvamento ZIP (opcional)

Com o jogo fechado, abra a aba **Salvamentos**, escolha **Escolher ZIP e jogar** e selecione o arquivo ZIP que contém os salvamentos. O launcher faz uma cópia de segurança dos salvamentos atuais antes de substituí-los. Depois, clique em **Jogar** quando quiser iniciar o jogo com o salvamento carregado.

## O que está personalizado

- Launcher e textos principais em português do Brasil.
- Paleta de fundo **#10191f** e detalhes **#1cc8ff** no launcher e na moldura da janela do jogo.
- Logo Neves Launcher Lite no launcher, executável, capturas de tela e benchmark.
- Opções de perfil, resolução, geração de quadros, salvamentos, controles e desempenho.

Os nomes de comandos, opções avançadas, caminhos técnicos e variáveis de ambiente continuam com os identificadores originais para preservar compatibilidade com scripts e configurações.

## Dados e solução de problemas

Salvamentos, configurações e cache ficam em `Saved Games\KLBF Lab`. Se a janela abrir e fechar ou o launcher não iniciar, confira se a compilação do passo 2 terminou sem erros e se `target\diag\victory.exe` existe. Execute `Neves Launcher Lite.cmd` novamente depois da compilação.

Veja o [guia de compilação](BUILD.pt-BR.md), o [histórico desta personalização](CHANGELOG.pt-BR.md), a [documentação técnica original](README.upstream.md) e a [licença](LICENSE).

## Créditos

O KLBF Lab deriva de projetos de compatibilidade de código aberto e mantém os avisos de autoria da base. Consulte [README.upstream.md](README.upstream.md) e o [repositório original](https://github.com/PastiiJay/klbf-lab) para os créditos completos. A versão modificada permanece sob GPL-3.0-or-later.
