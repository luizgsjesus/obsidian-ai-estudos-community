# Manutenção, riscos e recuperação

## Operação normal
Não execute o instalador diariamente. Abra o cofre pessoal no Obsidian e o Claude pelo lançador. Não mova o cofre enquanto os aplicativos estiverem trabalhando. Guarde materiais e notas exclusivamente na cópia pessoal; mantenha modelo/ limpo.

## Problemas comuns
| Sintoma | Diagnóstico e solução |
|---|---|
| Windows bloqueia script | Use instalação manual do Manual; não altere a política global nem desative proteções |
| WinGet indisponível ou pacote não encontrado | Instale pelos sites oficiais; depois execute a preparação ou copie modelo/ como estudos-pessoais |
| Claude não encontrado | Abra novo terminal/sessão após instalação; consulte PATH na documentação oficial |
| Login não abre | Copie a URL completa para o navegador; use o código se solicitado; nunca compartilhe tokens |
| Cofre não abre pelo lançador | Abra Obsidian manualmente e escolha a pasta estudos-pessoais |
| Claude não encontra instruções | Confira o diretório atual e a presença de CLAUDE.md |
| Nota não aparece | Confirme que ambos usam o mesmo cofre; reabra o explorador de arquivos do Obsidian |
| Mermaid aparece como código | Use modo de leitura; confira cercas de código e sintaxe; tente flowchart básico |
| Template não aparece | Ative Templates nativo e selecione Templates como pasta |
| Criação de pasta negada | Crie apenas a pasta necessária pelo explorador; não conceda bypass |
| PDF ilegível | Forneça texto extraído por ferramenta confiável, mantendo a referência |
| Resposta imprecisa | Compare com fonte original e peça correção localizada |
| Limite de uso da IA | Consulte o plano do fornecedor; mantenha as notas disponíveis localmente |
| Arquivo alterado ou perdido | Pare edições e recupere de backup separado |

## Backup
Feche Obsidian e Claude. Copie a pasta estudos-pessoais inteira, incluindo arquivos ocultos, para mídia independente e protegida. Nomeie com data. Faça cópias antes de mudanças amplas e periodicamente conforme o volume de estudo. A pasta pode conter documentos pessoais; não publique nem compartilhe automaticamente. O estado global de autenticação do Claude não faz parte do cofre e não deve ser copiado para o repositório.

Teste: restaure uma cópia em um diretório novo, abra como cofre separado e confira notas, anexos, links, templates e mapas. Não substitua o original até confirmar o resultado. Excluir o kit sem salvar o cofre pode apagar todo o estudo.

## Atualizações
Baixe versões novas em outra pasta. Compare mudanças no padrão editorial, CLAUDE.md e templates antes de copiá-las seletivamente; nunca substitua integralmente o cofre. Atualize Obsidian e Claude pelos fornecedores. Revise permissões após atualização. Não há mecanismo automático de migração de notas. Reinstalar o kit na mesma pasta preserva a cópia pessoal existente, mas não é backup.

## Riscos residuais
O Claude roda com acesso potencial aos recursos do usuário fora do cofre; permissões e instruções reduzem riscos mas não equivalem a sandbox. O agente pode alterar notas aprovadas. O processamento remoto implica exposição dos materiais enviados ao fornecedor. Git ignore não protege arquivos já rastreados. Não há controle de saída de rede nem isolamento por projeto nesta edição. Para dados sensíveis, prefira não enviar ou utilize um ambiente separado com controles adequados.
