# SpongeBob SquarePants: Battle for Bikini Bottom (Original Xbox) — ARM64 Port

[English](#english) | [Português](#português)

---

## English

**ARM64 Port | R36S / RK3326**

A native Linux ARM64 port built with static recompilation based on the Original Xbox version, using SDL2, OpenGL ES, and NEON optimizations. Work on the R36S reduced vertex processing, skinning, draw/state caching, and GPU synchronization overhead across gameplay and in-game cutscenes.

> **Disclaimer:** This repository does not include copyrighted game files, ROMs, ISOs, or XISOs. You must supply your own legally obtained copy of the game.

### Requirements
- Your own `.iso` or `.xiso` disc image of *SpongeBob SquarePants: Battle for Bikini Bottom* (**Original Xbox — USA / NTSC-U**).
- **PortMaster** installed.
- ARM64 hardware with a compatible GPU (**RK3326 / R36S**, 640×480).

### Installation
1. Extract the release ZIP directly into your ports folder:
   - **dArkOS:** `EASYROMS/ports`
   - **ROCKNIX / AmberELEC:** `roms/ports`
2. Place your **USA (NTSC-U)** `.iso` or `.xiso` file inside `ports/bfbb/gamedata/`.
3. Refresh your gamelist and launch **SpongeBob SquarePants: Battle for Bikini Bottom** from **Ports**.
4. On first launch, the launcher extracts the game files automatically with on-screen feedback; future boots reuse the extracted files.

### Controls
- **D-Pad / Left Analog:** Move
- **Action / Camera buttons:** per SDL2 / `.gptk` mapping
- **SELECT twice (`2x SELECT`):** Open in-game options menu
- **SELECT + START:** Exit cleanly

### CFW Compatibility
- [x] dArkOS
- [ ] AmberELEC
- [x] MuOS
- [x] ROCKNIX
- [ ] Knulli

### Additional Information
- Pre-release / release-candidate build.
- **R36S (1296 MHz):** ~25–30 FPS across gameplay and in-game cutscenes.
- Automatic display resolution detection in the launcher.
- **Logs:** `ports/bfbb/logs` (and profile log when enabled).

### Support the Project & Sponsors
Porting classic games to native Linux ARM64 on low-power hardware like the R36S takes many hours of engineering, profiling, debugging, and optimization. All releases remain free and open-source, following a bring-your-own-files model with no paywalls.

If you enjoy this port and want to help sustain ongoing maintenance and fund new open-source ARM64 ports for the community, consider becoming a supporter on GitHub Sponsors:

- **GitHub Sponsors:** [https://github.com/sponsors/Blucasd735](https://github.com/sponsors/Blucasd735)

Your support directly helps cover development time, hardware testing, and new porting research.

### Credits & Acknowledgments
- Documentation style and clear release formatting inspiration: **NextOS**
- **PortMaster** community, **SDL2**, **OpenGL ES / Mali-G31** drivers, and the **RK3326 / R36S** testing community
- Release workflow reference: [`Blucasd735/tssm-portmaster`](https://github.com/Blucasd735/tssm-portmaster/)

### GitHub & Releases
- https://github.com/Blucasd735/bfbb-portmaster/

---

## Português

**Port ARM64 | R36S / RK3326**

Um port nativo Linux ARM64 construído com recompilação estática baseado na versão de **Original Xbox**, utilizando SDL2, OpenGL ES e otimizações NEON. O trabalho no R36S reduziu o processamento de vértices, *skinning*, cache de *draw/state* e sobrecarga de sincronização da GPU durante o gameplay e as *cutscenes* em tempo real.

> **Aviso legal:** Este repositório não inclui arquivos de jogo protegidos por direitos autorais, ROMs, ISOs ou XISOs. Você deve fornecer sua própria cópia obtida legalmente.

### Requisitos
- Sua própria imagem de disco `.iso` ou `.xiso` de *SpongeBob SquarePants: Battle for Bikini Bottom* (**Original Xbox — USA / NTSC-U**).
- **PortMaster** instalado.
- Hardware ARM64 com GPU compatível (**RK3326 / R36S**, 640×480).

### Instalação
1. Extraia o arquivo ZIP do *release* diretamente na pasta de *ports* do seu sistema:
   - **dArkOS:** `EASYROMS/ports`
   - **ROCKNIX / AmberELEC:** `roms/ports`
2. Coloque seu arquivo `.iso` ou `.xiso` (**USA / NTSC-U**) dentro de `ports/bfbb/gamedata/`.
3. Atualize sua *gamelist* e abra **SpongeBob SquarePants: Battle for Bikini Bottom** na seção **Ports**.
4. Na primeira execução, o *launcher* extrai os arquivos do jogo automaticamente com feedback na tela; nas próximas inicializações os arquivos extraídos são reutilizados.

### Controles
- **D-Pad / Analógico Esquerdo:** Movimentar
- **Botões de Ação / Câmera:** conforme mapeamento SDL2 / `.gptk`
- **SELECT duas vezes (`2x SELECT`):** Abrir menu de opções no jogo
- **SELECT + START:** Sair com segurança

### Compatibilidade de CFW
- [x] dArkOS
- [ ] AmberELEC
- [x] MuOS
- [x] ROCKNIX
- [ ] Knulli

### Informações Adicionais
- Build *pre-release* / *release-candidate*.
- **R36S (1296 MHz):** ~25–30 FPS durante o gameplay e nas *cutscenes* em tempo real.
- Detecção automática de resolução de tela no *launcher*.
- **Logs:** `ports/bfbb/logs` (e log de *profile* quando ativado).

### Apoie o Projeto e Sponsors
Portar jogos clássicos de forma nativa para Linux ARM64 em hardwares limitados como o R36S exige muitas horas de engenharia, análise de desempenho, depuração e otimização. Todos os *releases* permanecem gratuitos e de código aberto, no modelo em que o usuário fornece seus próprios arquivos, sem *paywalls*.

Se você curte este port e quer ajudar a manter as atualizações e viabilizar novos ports ARM64 *open-source* para a comunidade, considere apoiar pelo GitHub Sponsors:

- **GitHub Sponsors:** [https://github.com/sponsors/Blucasd735](https://github.com/sponsors/Blucasd735)

Seu apoio ajuda diretamente a custear o tempo de desenvolvimento, testes em hardware e pesquisa para novos ports.

### Créditos e Agradecimentos
- Estilo de documentação e formatação de *release* inspirados em: **NextOS**
- Comunidade **PortMaster**, **SDL2**, drivers **OpenGL ES / Mali-G31** e comunidade de testes **RK3326 / R36S**
- Referência de fluxo de *release*: [`Blucasd735/tssm-portmaster`](https://github.com/Blucasd735/tssm-portmaster/)

### GitHub & Releases
- https://github.com/Blucasd735/bfbb-portmaster/