SpongeBob SquarePants: Battle for Bikini Bottom — R36S / PortMaster

Instalacao dos dados (BYO-DATA):
- Coloque a .iso/.gcm/.ciso de GameCube (GQPE78/GQPP78) ou .iso/.xiso de Xbox em gamedata/.
- O NXExtract (runtime/nxextract/bfbb-extract + nxextract-ui) extrai tudo
  automaticamente na primeira execucao com progresso na tela.

Controles e Atalhos:
- SELECT + START (nas duas ordens): encerra o jogo imediatamente.
- SELECT (2x rapido, <= 450 ms): abre/fecha o R36S Quick Menu.
  Opcoes: FPS LIMIT (30/60/UNLIMITED), ASPECT RATIO (4:3/3:2/16:9),
  RESOLUTION, DRAW DISTANCE (SHORT/MEDIUM/NORMAL), SHADOWS (OFF/ON),
  SHOW FPS, LOGS, CHANGE BUTTONS e RESTORE DEFAULTS.
  Configuracoes salvas em: config/r36s_options.txt

Logs e Cache:
- bfbb_log.txt e bfbb_profile.log: controlados por LOGS: ON/OFF no Quick Menu.
- cache/progbin/: binarios de shaders gerados localmente no primeiro boot.

Status:
- Compilado e linkado para ELF64 AArch64 (glibc 2.28, Cortex-A35, GLES 3.0).
- Auto-teste do extrator aprovado no host (GameCube ISO/CISO e Xbox .iso/.xiso).
- Pendente de validacao em hardware real R36S (ArkOS/PortMaster).
