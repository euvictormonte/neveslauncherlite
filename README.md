# Neves Launcher Lite

Versão personalizada do [KLBF Lab original](https://github.com/PastiiJay/klbf-lab), com interface em português do Brasil e identidade visual Neves Launcher Lite. A marca é independente e não oficial.

> Projeto comunitário não oficial. Mantém os créditos e a licença GPL-3.0-or-later da base. Não contém arquivos do jogo: use os arquivos da sua própria cópia.

## Como instalar e usar

### 1. Prepare o computador

Você vai precisar de um computador com Windows 10 ou 11 de 64 bits, conexão com a internet durante a compilação e uma cópia legítima do jogo. O projeto não fornece os arquivos do jogo.

**Atenção:** o ZIP abaixo contém o código-fonte, não um aplicativo pronto para abrir. Para transformar esse código no executável do launcher, instale Rust e as ferramentas de compilação do Windows:

- [Rust pelo rustup](https://rustup.rs).
- Visual Studio Build Tools com a carga **Desenvolvimento para desktop com C++** e o Windows SDK. Se você já tem o Visual Studio instalado com essa carga, não precisa instalar os Build Tools separadamente.

Essas ferramentas são necessárias para compilar o projeto. Quem baixar uma futura versão pronta em **Releases** não precisará instalá-las.

### 2. Baixe o projeto e compile

Clique em [Baixar o código-fonte em ZIP](https://github.com/euvictormonte/neveslauncherlite/archive/refs/heads/main.zip) para baixar diretamente a versão mais recente da branch `main`. O repositório é privado, então entre no GitHub com uma conta que tenha acesso a ele. Quando o download terminar, extraia o ZIP para uma pasta permanente. Se preferir, abra a [página do repositório](https://github.com/euvictormonte/neveslauncherlite), clique no botão verde **Code** e escolha **Download ZIP**. Abra o PowerShell dentro da pasta extraída — a que contém `Cargo.toml` — e execute:

```powershell
cargo build --profile diag --features diagnostics --locked -p victory
```

A compilação baixa as dependências do projeto e pode demorar alguns minutos na primeira vez. O projeto usa o alvo Rust `x86_64-pc-windows-msvc`, por isso precisa do linker e das bibliotecas do MSVC; o Windows SDK também fornece as ferramentas e bibliotecas usadas na compilação. Se o comando `cargo` não for reconhecido, feche e abra o PowerShell depois de instalar o Rust. Se a compilação indicar ferramentas ausentes, confira no Visual Studio Installer se a carga **Desenvolvimento para desktop com C++** e o Windows SDK estão selecionados. É necessário compilar novamente quando baixar uma versão nova do código.

### 3. Abra o launcher

Na pasta do projeto, dê dois cliques em **Neves Launcher Lite.cmd**. Esse é o arquivo principal: ele abre a janela de configurações do launcher. Se o Windows mostrar um aviso de segurança, confirme que baixou o projeto deste repositório e permita a execução.

> Não abra `Play-Scarlett.cmd` para usar a interface: esse arquivo inicia o jogo diretamente no modo Series X e serve para execução sem a janela do launcher.

### 4. Escolha a pasta do jogo e inicie

Na primeira abertura, indique a pasta dos arquivos da sua cópia do jogo que contém `game_scarlett_master.exe`. Selecione a pasta, não precisa selecionar o executável. O caminho fica salvo para as próximas vezes. Caso não saiba onde estão os arquivos do jogo, localize `game_scarlett_master.exe` no Explorador de Arquivos e use a pasta onde ele está.

Revise as opções desejadas e clique em **Jogar** para iniciar. Na primeira execução, o launcher prepara os shaders; isso pode levar alguns minutos. Nas próximas inicializações, essa etapa normalmente é mais rápida.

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
