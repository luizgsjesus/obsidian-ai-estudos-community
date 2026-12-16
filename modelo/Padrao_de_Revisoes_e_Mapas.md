# Padrão de revisões e mapas mentais

Community 0.1.1. Aplicável a notas criadas manualmente ou por IA.

## 1. Objetivo pedagógico
Revisar para compreender, discriminar conceitos próximos e recuperar informações sem consultar a fonte. Resumir sem eliminar condições, exceções e distinções relevantes para concurso. Não transformar a revisão em simulado. A extensão depende da complexidade, não de uma meta de palavras.

## 2. Organização
Uma nota por assunto coerente. Preferir `Disciplinas/<disciplina>/<assunto>.md` para conteúdo canônico e `Revisões/` para sínteses de sessões ou temas transversais. Usar `Caderno de erros/` para dificuldades conceituais, `Referências/` para materiais bibliográficos e `Templates/` apenas para modelos. Anexos ao lado da nota em `Anexos/` quando necessário. Criar novas pastas apenas por demanda. Atualizar o índice da disciplina com links reais; usar caminho completo em links ambíguos. Evitar duplicação entre teoria e revisão; referenciar o conteúdo canônico.

## 3. Estrutura editorial
YAML com `tipo`, `disciplina`, `assunto`, `data` (ou `criado` para teoria, conforme template) e `tags` em lista. Datas ISO YYYY-MM-DD. Usar valores concretos. Campos extras somente se úteis. Título único e descritivo. Adaptar seções do template ao assunto; não preencher seções com texto artificial.

Uma revisão deve conter, conforme pertinência:
- Síntese e conceitos fundamentais, com definições precisas.
- Regras, classificações, condições, exceções e pegadinhas justificadas.
- Comparações em tabela quando houver critérios comparáveis.
- Exemplos e contraexemplos identificados como didáticos.
- Mapas mentais ou conceituais seletivos.
- Perguntas de recuperação ativa, com respostas separadas para permitir tentativa antes da consulta; sem simulado ou pontuação.
- Pontos de atenção, links relacionados e referências.

## 4. Fontes e rigor
Registrar nome do material, aula, página/seção quando conhecida e data/versão para normas. Distinguir página impressa de página do PDF se divergirem. Não inventar número de página, artigo, julgado ou referência. Em direito e AFO, distinguir regra legal, entendimento jurisprudencial, classificação doutrinária e exceções; verificar vigência em fonte primária quando necessária e autorizada. Em tecnologia, distinguir modelo conceitual, padrão e implementação específica. Se o material estiver incompleto ou contraditório, sinalizar a lacuna. Não introduzir complemento externo como se estivesse no material fornecido.

## 5. Mapas automatizados
Automação significa gerar blocos Mermaid no momento da produção ou atualização da revisão, não criar processo residente ou exigir scripts. Use `mindmap`, `flowchart TD` e `flowchart LR`. A compatibilidade deve ser verificada na instalação de cada estudante.

| Conteúdo | Representação preferida |
|---|---|
| Hierarquia ou taxonomia | mindmap ou flowchart TD |
| Relações semânticas | flowchart com arestas rotuladas |
| Processo ou sequência | flowchart LR/TD |
| Condições e exceções | árvore de decisão com ramos rotulados |
| Comparação de atributos | tabela, não necessariamente mapa |
| Assunto extenso | visão geral opcional e mapas temáticos complementares |

Regras: selecionar uma questão cognitiva por mapa; usar como referência 6–15 nós, sem limite rígido; evitar nós longos, cruzamentos e cores decorativas; usar IDs simples e únicos, rótulos legíveis e relações explícitas. Não confundir hierarquia com causalidade nem associação com equivalência. Usar aspas em rótulos complexos. Evitar sintaxe avançada sem testar. Se mindmap falhar em nota específica, tentar flowchart básico antes de considerar dependências. Não adicionar plugins. Se mapa não agregar, omiti-lo. Manter fonte textual completa para pesquisa e acessibilidade.

### Exemplo de revisão com mapas complementares

O mapa abaixo representa seleção de chaves candidatas; não implica que toda superchave seja candidata.

```mermaid
flowchart TD
 S[Superchave] -->|mínima por inclusão| C[Chave candidata]
 C -->|selecionada| P[Chave primária]
 C -->|não selecionada| A[Chave alternativa]
 P --> U[Unicidade]
 P --> N[Não nulidade]
```

O segundo mapa representa a organização temática, não substitui as definições:

```mermaid
mindmap
  root((Modelo relacional))
    Estrutura
      Relações
      Atributos
      Tuplas
    Chaves
      Candidatas
      Primária
      Estrangeiras
    Integridade
      Entidade
      Referencial
```

Caso a revisão aborde integridade referencial, criar mapa próprio sobre condições de referência e valores nulos, respeitando particularidades das chaves compostas. Não inserir detalhes que a fonte não sustenta. Incorporar mapas junto à seção relevante; se separados, vincular à revisão e ao índice quando pertinente. Canvas é opcional para navegação visual editável; Graph View é rede de links, não mapa conceitual automaticamente validado.

## 6. Critérios de aceitação
- Fidelidade às fontes e precisão conceitual; dúvidas explícitas.
- Markdown UTF-8 e propriedades coerentes; título, índice e links válidos.
- Ausência de duplicação desnecessária, placeholders ou seções vazias sem função.
- Mapas legíveis, semanticamente corretos, correspondentes ao texto; dividir quando necessário.
- Perguntas de recuperação ativa pertinentes, sem métricas ou agendamento.
- Alterações limitadas ao escopo autorizado, com preservação de conteúdo anterior.
- Relatório de validação: distinguir revisão textual, teste sintático e renderização realmente observada.

## 7. Evolução
Aprimorar o padrão a partir de revisões reais. Somente propor scripts de validação, extração de PDF, modelos locais ou Canvas em escala se houver benefício comprovado. Não tornar a produção de notas dependente de uma ferramenta de IA específica.
