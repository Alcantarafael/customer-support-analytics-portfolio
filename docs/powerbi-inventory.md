# Inventário do Power BI / Power BI inventory

## Português

Os números abaixo são um resumo estático dos metadados revisados do projeto original. Os arquivos PBIP/PBIX, conteúdos visuais e valores de configuração não fazem parte deste repositório.

- O inventário revisado inclui 10 páginas, 148 definições visuais, 12 bookmarks, 24 arquivos TMDL, 202 declarações DAX, seis partições M e uma expressão compartilhada.
- A comparação estática entre o extrato DAX e o TMDL encontrou 202 declarações de cada lado: 201 nomes correspondentes e uma declaração sem par em cada lado. Entre os pares, 184 fórmulas são textualmente iguais após normalização de espaços/comentários e 17 diferem em literais. As estruturas coincidem após mascarar literais; isso não é compilação nem validação semântica.
- O extrato tem sete expressões M de nível superior. Os sete corpos coincidem com os blocos TMDL após normalização de espaços/comentários, preservando literais, mas não foi possível associar cada corpo a um nome de partição/expressão. Isso não é compilação integral do M.
- Uma heurística encontrou 58 nomes de medidas em referências textuais do relatório e 100 como dependências entre fórmulas. A classificação estática das 202 declarações é:

  | Evidência encontrada | Medidas |
  | --- | ---: |
  | Referenciada no relatório e por outra fórmula | 29 |
  | Referenciada somente no relatório | 29 |
  | Dependência somente de outra fórmula | 71 |
  | Nenhuma referência encontrada nos textos examinados | 73 |
  | **Total** | **202** |

  A classificação serve para orientar revisão. “Nenhuma referência encontrada” não prova que uma medida esteja sem uso; os sinais não determinam se ela é ativa, teste ou rascunho.
- 28 candidatos numéricos de metadados foram classificados pelo contexto: 27 eram larguras de coluna e um era uma referência técnica de bookmark. Os valores não foram publicados.
- As quatro fórmulas segmentadas corrigidas da demonstração sintética foram compiladas e avaliadas no Power BI Desktop usando somente a fixture; os resultados por tipo constam em `synthetic-validation.md`. Isso não compila nem valida o inventário das 202 medidas originais. A simultaneidade não foi concluída antes do encerramento da empresa.

## English

The figures below are a static summary of reviewed metadata from the original project. PBIP/PBIX files, visual contents, and configuration values are not part of this repository.

- The reviewed inventory includes 10 pages, 148 visual definitions, 12 bookmarks, 24 TMDL files, 202 DAX declarations, six M partitions, and one shared expression.
- Static comparison between the DAX extract and TMDL found 202 declarations on each side: 201 matching names and one unmatched declaration on each side. Among matching pairs, 184 formulas are text-identical after whitespace/comment normalization and 17 differ in literals. Their structures match after masking literals; this is not compilation or semantic validation.
- The extract has seven top-level M expressions. Their bodies match the TMDL blocks after whitespace/comment normalization with literals preserved, but each body could not be mapped to a partition/expression name. This is not full M compilation.
- A heuristic found 58 measure names in textual report references and 100 as formula dependencies. The static classification of all 202 declarations is:

  | Evidence found | Measures |
  | --- | ---: |
  | Referenced in the report and by another formula | 29 |
  | Referenced only in the report | 29 |
  | Dependency of another formula only | 71 |
  | No reference found in the examined text | 73 |
  | **Total** | **202** |

  This classification helps guide review. “No reference found” does not prove that a measure is unused; these signals do not determine whether a measure is active, a test, or a draft.
- 28 numeric metadata candidates were classified by context: 27 were column widths and one was a technical bookmark reference. Their values were not published.
- The four corrected segmented formulas in the synthetic demo were compiled and evaluated in Power BI Desktop using only the fixture; by-type results are documented in `synthetic-validation.md`. This does not compile or validate the 202 original measures. Concurrency was not completed before the company closed.

