# Aura NPC para Roblox Studio

O modelo inclui um Script de servidor e um LocalScript chamado Painel. Use em uma experiência que você controla.

1. Abra AuraNPC.rbxmx no GitHub e use o botão de download do arquivo bruto.
2. No Explorer do Roblox Studio, clique com o botão direito em ServerScriptService e escolha Insert from File ou Inserir do arquivo. Selecione o modelo. O Script AuraNPC deve aparecer diretamente dentro de ServerScriptService, com Painel dentro dele.
3. Inicie o teste com Play em uma base plana com espaço livre. Clique em um equipamento no painel e depois em **Ligar aura**. Use F1 ou toque no título para minimizar.
4. Aproxime-se do alvo de treino. O painel mostra a perda de vida medida pelo servidor a cada 0,7 segundo. O alvo reaparece depois de três segundos.

## Configuração da experiência

O alvo e as quatro ferramentas de demonstração são criados somente no Studio. Para usar seus itens no jogo publicado, marque os modelos de NPC autorizados com a tag `AuraNPC` e adicione um atributo de texto `AuraTipo` a cada Tool de combate. Os NPCs precisam de Humanoid e HumanoidRootPart. Os nomes dos atributos diferenciam maiúsculas de minúsculas.

| AuraTipo | Dano por pulso | Alcance em studs |
| --- | ---: | ---: |
| Espada | 15 | 10 |
| Fruta | 12 | 13 |
| Luta | 18 | 7 |
| Arma | 10 | 16 |

O servidor determina o perfil pelo item equipado e verifica distância e linha de visão. Todos os NPCs marcados dentro do alcance podem receber dano. Personagens de jogadores ficam excluídos. O painel não salva a seleção entre sessões. As ferramentas de treino não têm modelos nem animações.
