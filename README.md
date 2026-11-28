# 🚀 Space Shooter

Jogo de nave 2D com rolagem horizontal (estilo *shoot 'em up*) desenvolvido no **GameMaker** com **GML**.

O jogador controla uma nave e enfrenta ondas de inimigos e asteroides, usando um tiro comum e um tiro especial carregado que causa uma explosão em área.

## 🎮 Controles

| Tecla | Ação |
|---|---|
| ⬆️ ⬇️ ⬅️ ➡️ | Mover a nave |
| `Z` | Atirar |
| Segurar `Z` e soltar | Tiro especial explosivo (com a barra de energia cheia) |

## ✨ Funcionalidades

- **Inimigos com comportamentos diferentes**: básico, rápido, atirador (mira no jogador) e dois tipos em zigue-zague
- **Asteroides** com vida própria que se dividem em asteroides menores ao serem destruídos
- **Tiro carregado**: segurar o botão enche a barra de energia e libera um tiro com explosão em área
- **Power-up de velocidade** que aumenta a movimentação da nave
- **HUD** com barra de vida e barra de energia
- **Invencibilidade temporária** com efeito de piscar após levar dano
- **Feedback visual**: *screen shake*, flashes de disparo, partículas e explosões
- Música de fundo e efeitos sonoros

## 🛠️ Destaques técnicos

- Movimento em zigue-zague feito com **Animation Curves** (`animcurve_channel_evaluate`)
- *Screen shake* controlado por câmera (`camera_set_view_pos`) com intensidade e duração configuráveis
- **Herança de objetos** (`event_inherited`) para reaproveitar o comportamento dos inimigos
- Sistema de partículas no tiro carregado
- Funções reutilizáveis em scripts (`scr_effects`, `scr_Clear_Instances`) para efeitos e limpeza de instâncias fora da tela

## 📁 Estrutura do projeto

```
objects/     # Lógica do jogo (player, inimigos, tiros, HUD, efeitos)
scripts/     # Funções reutilizáveis
sprites/     # Arte do jogo
sounds/      # Música e efeitos sonoros
animcurves/  # Curvas do movimento em zigue-zague
particles/   # Sistemas de partículas
rooms/       # Fase do jogo
```

## ▶️ Como abrir

1. Instale o [GameMaker](https://gamemaker.io/) (projeto criado na versão 2024.14).
2. Clone o repositório:
   ```bash
   git clone https://github.com/ClayyV/space-shooter.git
   ```
3. Abra o arquivo `Space Shooter.yyp` no GameMaker e aperte **F5** para rodar.

---

Desenvolvido por **Guilherme Queiroz** ([@ClayyV](https://github.com/ClayyV)).
