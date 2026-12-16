# Publicação e versões no GitHub

## Primeira publicação (mantenedor)
Pré-requisitos: Git e GitHub CLI (`gh`) instalados, conta GitHub autorizada a criar repositório público. Use uma pasta nova contendo somente a distribuição Community. Não use o cofre pessoal nem o diretório de outro projeto.

```bash
bash publicar-github.sh
```

O script solicita autenticação web se necessário, consulta a conta autenticada, verifica se o nome `obsidian-ai-estudos-community` existe, copia somente os arquivos enumerados em DISTRIBUICAO.txt para um diretório temporário, cria o Git inicial e publica um pré-lançamento. O repositório é público. Verifique a conta mostrada por `gh api user --jq .login` antes de iniciar. Não forneça tokens em mensagens ou no código.

Se o repositório já existir, o script para sem alterá-lo. Se falhar depois da criação, não apague o repositório para tentar novamente: confira os arquivos e a release no GitHub; conclua manualmente a operação faltante. O script não é um atualizador de repositório existente.

## Auditoria pré-publicação
Confirme que DISTRIBUICAO.txt inclui os arquivos pretendidos e não contém estudos-pessoais, PDFs de cursos, credenciais, históricos, configurações de máquinas pessoais ou dados privados. Revise o conteúdo de cada arquivo novo; a lista fechada limita caminhos, mas não detecta segredos dentro de arquivos autorizados. Não adicione links simbólicos. Licencie somente conteúdo próprio ou autorizado.

## Distribuição aos colegas
Compartilhe a página Releases do repositório, indicando que 0.1.1 é uma prévia. O ZIP de código-fonte gerado pelo GitHub inclui o modelo e scripts; os estudantes devem extrair tudo antes de executar. Não precisam criar conta GitHub para baixar um projeto público. Cada estudante precisa de sua conta Claude compatível. Não divulgue o kit como oficialmente afiliado aos fornecedores.

## Manutenção de versões
Para alterações posteriores use clone separado do repositório público, branch, revisão do diff, atualização do changelog e da lista de distribuição. Execute os testes aplicáveis e registre resultados reais. Faça tag/release somente após revisão. Não execute o publicador inicial para atualizar um repositório existente. Não promova a versão a estável antes da homologação de Windows e demais plataformas anunciadas.

## Contribuições
Abra issues para bugs e sugestões sem incluir dados de estudo, logs com credenciais ou informações pessoais. Pull requests devem explicar o problema, mudança e testes. Preserve compatibilidade de caminhos Windows, instalação não destrutiva, recursos nativos e ausência de dependências obrigatórias novas. Atualize documentação junto com código.
