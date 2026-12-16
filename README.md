# Obsidian AI Estudos — Community

Versão 0.1.1 (pré-lançamento). Kit independente para transformar orientações de estudo, Bizus e materiais teóricos em notas de revisão e mapas mentais no Obsidian usando Claude Code.

## Comece no Windows
1. Baixe o ZIP e extraia tudo para uma pasta pessoal gravável (não execute de dentro do ZIP).
2. Clique duas vezes em `INSTALAR-WINDOWS.cmd`. O assistente verifica e instala Obsidian e Claude Code via WinGet, se necessário. Aceite os avisos legítimos do Windows e dos fornecedores; não execute como administrador. Se o WinGet não estiver disponível, consulte `docs/Manual.md`.
3. Clique em `ABRIR-OBSIDIAN.cmd`. Na primeira vez, use **Abrir pasta como cofre** e escolha a pasta `estudos-pessoais` criada pelo assistente. O caminho também é mostrado no terminal.
4. Clique em `ABRIR-CLAUDE.cmd`, autentique sua própria conta e aceite a confiança apenas na pasta de estudos que você acabou de criar. Revise permissões solicitadas.
5. Cole as orientações do coach e o Bizu. O agente tem instruções permanentes em `CLAUDE.md`. Use a frase “Produza a revisão deste material conforme nosso padrão”.

## Linux / macOS
Instale Obsidian e Claude Code pelos sites oficiais (links no manual). Execute `bash preparar.sh` e `bash iniciar-claude.sh` nesta pasta. Abra `estudos-pessoais` no Obsidian. Não é necessário Git, Python, WSL ou Docker para estudar.

## O que vem pronto
Quatro templates, configuração inicial do Obsidian, exemplo original, padrão editorial, mapas Mermaid e instruções para o Claude. Disciplinas surgem conforme a demanda. Não inclui simulados, métricas ou calendário de revisão.

## Seus dados são seus
`modelo/` é o molde distribuível; `estudos-pessoais/` é sua cópia privada, ignorada pelo Git. Nunca publique PDFs, materiais do coach, notas privadas ou credenciais. Não use a pasta pessoal dentro de outro repositório sincronizado. O instalador não atualiza nem sobrescreve notas existentes. Para migrar versões, faça backup e copie seletivamente os modelos novos.

**Não há isolamento por container nesta edição.** Claude Code usa permissões da aplicação e pode acessar recursos do usuário se autorizado ou por configurações externas. Não conceda bypass. O modelo é remoto e exige conta/plano compatível ou API paga; Obsidian e este kit não incluem uma assinatura. Não envie materiais sem autorização de uso.

Leia [Manual](docs/Manual.md), [Segurança](docs/Seguranca.md) e [Validação](docs/Validacao.md). Projeto independente, sem afiliação com Obsidian ou Anthropic.

## Documentação
| Documento | Finalidade |
|---|---|
| [Manual do estudante](docs/Manual.md) | Instalação e configuração |
| [Primeiros estudos](docs/Primeiros-estudos.md) | Prompt inicial e rotina diária |
| [Arquitetura](docs/Arquitetura.md) | Inventário, decisões e motivadores |
| [Padrão editorial](modelo/Padrao_de_Revisoes_e_Mapas.md) | Revisões e mapas automatizados |
| [Segurança](docs/Seguranca.md) | Privacidade e limites do agente |
| [Manutenção](docs/Manutencao.md) | Solução de problemas, backup e evolução |
| [Validação](docs/Validacao.md) | Testes e pendências |
| [Publicação](docs/Publicacao.md) | GitHub, versões e distribuição |
| [Contribuição](CONTRIBUTING.md) | Colaboração no projeto |
| [Histórico](CHANGELOG.md) | Alterações por versão |
