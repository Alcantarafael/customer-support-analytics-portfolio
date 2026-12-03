# Inventário do Power BI / Power BI inventory

## Português

Os números abaixo são um resumo estático dos metadados revisados do projeto original. Os arquivos PBIP/PBIX, conteúdos visuais e valores de configuração não fazem parte deste repositório.

- O inventário revisado inclui 10 páginas, 148 definições visuais, 12 bookmarks, 24 arquivos TMDL, 202 declarações DAX, seis partições M e uma expressão compartilhada.
- A comparação estática entre o extrato DAX e o TMDL encontrou 202 declarações de cada lado: 201 nomes correspondentes e uma declaração sem par em cada lado. Entre os pares, 184 fórmulas são textualmente iguais após normalização de espaços/comentários e 17 diferem em literais. As estruturas coincidem após mascarar literais; isso não é compilação nem validação semântica.
- O extrato tem sete expressões M de nível superior. Os sete corpos coincidem com os blocos TMDL após normalização de espaços/comentários, preservando literais, mas não foi possível associar cada corpo a um nome de partição/expressão. Isso não é compilação integral do M.
- Uma heurística encontrou 58 nomes de medidas em referências textuais do relatório e 100 como dependências entre fórmulas. Esses números servem para priorizar revisão e não classificam medidas como ativas, obsoletas, testes ou rascunhos.
- 28 candidatos numéricos de metadados foram classificados pelo contexto: 27 eram larguras de coluna e um era uma referência técnica de bookmark. Os valores não foram publicados.
- A demonstração sintética corrigiu quatro fórmulas segmentadas; a recompilação dessas fórmulas continua pendente. A simultaneidade não foi concluída antes do encerramento da empresa.

## English

The figures below are a static summary of reviewed metadata from the original project. PBIP/PBIX files, visual contents, and configuration values are not part of this repository.

- The reviewed inventory includes 10 pages, 148 visual definitions, 12 bookmarks, 24 TMDL files, 202 DAX declarations, six M partitions, and one shared expression.
- Static comparison between the DAX extract and TMDL found 202 declarations on each side: 201 matching names and one unmatched declaration on each side. Among matching pairs, 184 formulas are text-identical after whitespace/comment normalization and 17 differ in literals. Their structures match after masking literals; this is not compilation or semantic validation.
- The extract has seven top-level M expressions. Their bodies match the TMDL blocks after whitespace/comment normalization with literals preserved, but each body could not be mapped to a partition/expression name. This is not full M compilation.
- A heuristic found 58 measure names in textual report references and 100 as formula dependencies. These counts help prioritize review; they do not classify measures as active, obsolete, tests, or drafts.
- 28 numeric metadata candidates were classified by context: 27 were column widths and one was a technical bookmark reference. Their values were not published.
- Four segmented formulas were corrected in the synthetic demo; recompilation is still pending. Concurrency was not completed before the company closed.
