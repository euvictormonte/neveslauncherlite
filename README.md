# Neves Launcher Lite

Esta é uma versão personalizada do [KLBF Lab original](https://github.com/PastiiJay/klbf-lab), com interface em português do Brasil e identidade visual Neves Launcher Lite. A marca é independente e não oficial.

> Projeto comunitário não oficial. Mantém os créditos e a licença GPL-3.0-or-later da base. Não contém arquivos do jogo: use os arquivos da sua própria cópia.

## Compilar e iniciar

Requisitos: Windows 10 ou 11 de 64 bits, Rust pelo [rustup](https://rustup.rs) e Visual Studio Build Tools com **Desenvolvimento para desktop com C++** e Windows SDK.

No PowerShell, na pasta do projeto:

```powershell
cargo build --profile diag --features diagnostics --locked -p victory
.\play.ps1 -Setup
```

Na primeira inicialização, selecione a pasta da sua cópia do jogo. A preparação de shaders pode levar alguns minutos.

Veja o [guia de compilação](BUILD.md). O histórico técnico e os créditos completos da documentação de origem estão em [README.upstream.md](README.upstream.md).
Veja também o [histórico desta personalização](CHANGELOG.pt-BR.md).

## O que está personalizado

- Launcher e textos principais em português do Brasil.
- Paleta de fundo **#10191f** e detalhes **#1cc8ff** no launcher e na moldura da janela do jogo.
- Documentação inicial e instruções de compilação traduzidas.
- Logo Neves Launcher Lite aplicado ao launcher, executável, capturas de tela e benchmark.

Os nomes de comandos, opções avançadas, caminhos técnicos e variáveis de ambiente continuam com os identificadores originais para preservar compatibilidade com scripts e configurações.

## Dados e atualizações

Salvamentos, configurações e cache continuam na pasta `Saved Games\KLBF Lab` para preservar os dados existentes. O launcher chama-se **Neves Launcher Lite** e o atalho gerado usa esse nome. A busca de atualizações do projeto original está desativada por padrão para impedir que uma atualização substitua suas personalizações. Configure `KLBF_UPDATE_URL` com o endereço das versões deste repositório para habilitar as atualizações próprias.

## Créditos e licença

O KLBF Lab deriva de projetos de compatibilidade de código aberto e mantém os avisos de autoria da base. Consulte [README.upstream.md](README.upstream.md), [LICENSE](LICENSE) e o [repositório original](https://github.com/PastiiJay/klbf-lab) para os créditos completos. A versão modificada permanece sob GPL-3.0-or-later.
