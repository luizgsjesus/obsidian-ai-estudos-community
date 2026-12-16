---
tipo: revisao
disciplina: "Exemplo didático"
assunto: "Conjuntos"
data: 2026-12-16
tags:
  - exemplo
---
# Exemplo: operações entre conjuntos

Nota original ilustrativa, não retirada de curso. Para A = {1,2} e B = {2,3}:

| Operação | Significado | Resultado |
|---|---|---|
| União | Elementos de A ou B | {1,2,3} |
| Interseção | Elementos comuns | {2} |
| Diferença A − B | Elementos de A fora de B | {1} |

```mermaid
mindmap
  root((Conjuntos))
    União
      Pelo menos um conjunto
    Interseção
      Ambos os conjuntos
    Diferença
      Apenas o primeiro
```

```mermaid
flowchart TD
 A[Elemento x] --> B{Pertence a A e B?}
 B -->|Sim| C[Está na interseção]
 B -->|Não| D[Não está na interseção]
```

## Recuperação ativa
Qual operação identifica elementos comuns? Resposta: interseção.

[[Início]]
