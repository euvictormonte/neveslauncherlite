# Neves Launcher Lite — guia em português

> Esta versão deriva do [KLBF Lab original](https://github.com/PastiiJay/klbf-lab); os créditos e a licença originais continuam válidos. A marca Neves Launcher Lite é independente e não oficial. A versão modificada permanece sob GPL-3.0-or-later.

Identidade visual: fundo **#10191f**, detalhes **#1cc8ff**, com o logo Neves Launcher Lite.

O KLBF Lab é uma camada de compatibilidade para executar no Windows a versão Xbox Series de um jogo, usando os arquivos da sua própria cópia. O projeto não inclui arquivos do jogo.

## Início rápido

1. Tenha uma cópia legítima do jogo instalada e localize a pasta que contém `game_scarlett_master.exe`.
2. Instale Rust pelo [rustup](https://rustup.rs) e o Visual Studio Build Tools com o pacote **Desenvolvimento para desktop com C++** e o Windows SDK.
3. Compile o projeto em um terminal PowerShell:

   ```powershell
   cargo build --profile diag --features diagnostics --locked -p victory
   ```

4. Inicie o launcher com a pasta dos arquivos do jogo. O primeiro início prepara os shaders e pode levar alguns minutos:

   ```powershell
   .\play.ps1 -Game 'D:\Caminho\Para\SuaCopia'
   ```

## O que o launcher oferece

- Perfis Series X e Series S, upscaling, resolução, monitor e modo de janela.
- Geração de quadros quando compatível com a configuração escolhida.
- Controles por teclado e mouse junto com controle.
- Gerenciamento de salvamentos, cópias de segurança e teste de desempenho integrado.
- Caches locais para reduzir o trabalho de preparação em inicializações futuras.

Os nomes de opções avançadas e variáveis de ambiente permanecem em inglês para coincidir com os comandos e registros do programa.

## Compilação e documentação

- [Instruções de compilação em português](BUILD.pt-BR.md)
- [README original e histórico técnico](README.upstream.md)
- [Licença GPL-3.0-or-later](LICENSE)
- [Repositório original e créditos](https://github.com/PastiiJay/klbf-lab)

Esta é uma modificação comunitária não oficial. A marca, as correções e os créditos de quem contribuiu para a base original devem permanecer identificados conforme a licença e os avisos do projeto.
