# Segurança e privacidade

Esta edição é deliberadamente simples: não tem container, firewall próprio nem isolamento do sistema operacional. O arquivo de permissões nega Bash, PowerShell e ferramentas web indicadas, desabilita bypass e usa aprovação padrão. Regras dependem da versão e da precedência das configurações; não impedem todas as ferramentas, integrações ou leituras externas. Confira `/status` e `/permissions` no Claude, não habilite MCP/plugins adicionais e nunca autorize acesso fora do cofre. Não execute como administrador. Não confunda `CLAUDE.md` com sandbox.

O cofre pessoal é ignorado pelo Git, mas isso não protege arquivos já rastreados, cópias manuais ou pushes forçados. Nunca use `git add -f` para notas. O publicador usa uma lista fechada de arquivos distribuíveis, não o cofre pessoal. Não compartilhe credenciais, históricos, materiais protegidos ou dados pessoais. O processamento pelo Claude é remoto e sujeito às políticas e condições do fornecedor; não envie material sem autorização. Revise alterações antes de aprovar. Faça backups fora do alcance do agente.

As configurações do modelo são genéricas; nenhum conteúdo ou configuração de um ambiente pessoal foi copiado. Não há garantia absoluta de segurança. Para isolamento forte, use ambiente separado administrado por profissional.
