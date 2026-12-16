# Manual do estudante — Community 0.1.1

## Requisitos
Windows 10/11 com WinGet (ou instalação manual), Linux ou macOS, acesso à internet e conta Claude compatível. Não é necessário criar conta GitHub para baixar o ZIP. Os programas são instalados separadamente pelos fornecedores.

Links oficiais: [Obsidian](https://obsidian.md/download), [Claude Code](https://code.claude.com/docs/en/setup), [WinGet](https://learn.microsoft.com/windows/package-manager/winget/).

## Windows: alternativa manual
Se o script estiver bloqueado, não reduza a política de segurança global. Instale os aplicativos pelos links oficiais ou execute no PowerShell `winget install Obsidian.Obsidian` e `winget install Anthropic.ClaudeCode`. Copie a pasta inteira `modelo` (inclusive arquivos ocultos) como `estudos-pessoais`, sem misturá-la com um cofre existente. Abra-a no Obsidian. Se o comando claude não aparecer, reinicie o terminal ou siga a documentação oficial de PATH. Git for Windows é recomendado pelo fornecedor para Bash, mas a versão atual pode usar PowerShell; este kit não precisa de shell do agente. Se o instalador exigir elevação, interrompa e consulte a opção oficial adequada ao seu computador.

## Configuração e uso
Verifique Templates → pasta `Templates`; Sync desabilitado e nenhum plugin comunitário. Abra o exemplo e veja os dois diagramas em modo de leitura. Crie uma nota descartável usando um template e confirme as propriedades. Se preferir Claude Desktop com Code, escolha a pasta pessoal e modo de aprovação padrão; disponibilidade depende do plano e plataforma. Não selecione a raiz do kit, Downloads ou Documentos inteiros.

## Primeira mensagem
“Produza a revisão conforme CLAUDE.md e o padrão editorial, a partir das orientações do coach e Bizu abaixo.” Cole os materiais. Para PDF, copie o arquivo autorizado em Referências e indique nome e páginas. Leitura de PDF depende da versão e não foi testada nesta distribuição; se falhar, forneça o texto.

## Backup e atualização
Feche ambos os aplicativos e copie `estudos-pessoais` para dispositivo independente. Teste a abertura da cópia em pasta separada. Não copie credenciais do Claude. Para atualizar o kit, baixe uma nova versão em outra pasta e compare templates/padrão manualmente; não substitua seu cofre. Para desinstalar, remova somente o kit depois de salvar a pasta pessoal. Não há serviço residente.

## Caminho de leitura
Depois da instalação, siga [Primeiros estudos](Primeiros-estudos.md). Consulte [Manutenção](Manutencao.md) em caso de problemas e [Validação](Validacao.md) para confirmar o funcionamento. A instalação não inclui assinatura de IA.
