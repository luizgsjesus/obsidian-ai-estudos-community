# Arquitetura e inventário — Community 0.1.1

## Objetivo e origem
Kit de estudos para concursos: converter orientações do coach, Bizus e materiais teóricos em conhecimento estruturado e mapas mentais no Obsidian. A edição Community é uma distribuição independente, criada para usuários sem experiência técnica, com Windows como prioridade. Não é necessário reproduzir a infraestrutura de um laboratório pessoal.

## Decisões e motivadores
| Decisão | Motivador | Consequência |
|---|---|---|
| Markdown e YAML | Portabilidade e pesquisa | Arquivos legíveis sem IA ou Obsidian |
| Obsidian com recursos nativos | Menos dependências | Mermaid, links, templates e busca |
| Claude Code | Produção e edição de notas | Conta compatível e processamento remoto |
| Modelo separado dos dados | Evitar sobrescrita e publicação acidental | Instalação gera estudos-pessoais |
| Caminhos relativos | Windows, Linux e macOS | Não depende do nome do usuário |
| Sem container, firewall ou WSL obrigatórios | Facilidade de adoção | Não existe isolamento forte do agente |
| Sem simulados, métricas ou agenda | Foco em compreensão | Sem banco de dados ou serviço residente |
| Quatro templates | Estrutura consistente | Teoria, revisão, dificuldade e mapa |
| Mapas complementares | Reduzir densidade visual | Visão geral apenas quando útil |
| Permissões conservadoras | Reduzir operações indevidas | Alguns fluxos exigem ação manual |
| Licença MIT | Reutilização do código e documentação originais | Não licencia aplicativos ou materiais de terceiros |

## Componentes
- `modelo/`: fonte distribuível do Vault. `.obsidian/` contém preferências genéricas; `.claude/settings.json` configura permissões do projeto; `CLAUDE.md` define instruções; `Padrao_de_Revisoes_e_Mapas.md` define qualidade editorial.
- `estudos-pessoais/`: cópia local criada na preparação. Não é parte da distribuição e não deve ser publicada.
- `modelo/Disciplinas/`: índices e conteúdos por demanda; `Revisões/`: sínteses; `Caderno de erros/`: dificuldades conceituais; `Referências/`: fontes; `Templates/`: quatro modelos. Anexos surgem conforme necessidade.
- `INSTALAR-WINDOWS.cmd`, `scripts/instalar.ps1`, `scripts/preparar.ps1`: preparação e instalação Windows. `ABRIR-CLAUDE.cmd`, `ABRIR-OBSIDIAN.cmd`: lançadores.
- `preparar.sh`, `iniciar-claude.sh`: preparação e execução Unix; aplicativos instalados separadamente.
- `publicar-github.sh`, `DISTRIBUICAO.txt`: publicação inicial por lista explícita de arquivos.
- `docs/`: manual, segurança, validação, arquitetura, operação, manutenção e publicação.

## Fluxo
```mermaid
flowchart TD
 A[Orientações do coach] --> C[Claude Code]
 B[Bizu e fontes autorizadas] --> C
 C --> D[Notas Markdown e YAML]
 C --> E[Mapas Mermaid]
 D --> F[Vault pessoal]
 E --> F
 F --> G[Obsidian: estudo e navegação]
```
O Claude consulta as notas existentes antes de criar novas. O Obsidian observa os arquivos locais; não há API própria nem sincronização obrigatória. O agente não deve modificar a configuração, os modelos ou a documentação sem autorização. A proteção é comportamental e por permissões da aplicação, não uma fronteira de segurança.

## Fora do escopo
A edição não inclui nem altera instalações pessoais preexistentes, credenciais, redes, containers ou firewall. Não distribui materiais de cursos. Não oferece conta Claude, assinatura, suporte comercial ou garantia de compatibilidade universal.

## Evolução
Prioridades: homologar Windows; melhorar mensagens de erro e instalação; testar PDFs; avaliar validação de links/YAML e acessibilidade dos mapas. Git para dados pessoais, IA local, Canvas avançado e isolamento forte são opcionais e não requisitos para estudar.
