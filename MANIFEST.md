# Manifesto do pacote / Portfolio package manifest

Este arquivo descreve o conteúdo e os limites do pacote público. The same inventory and sharing limits are provided in English below.

## Arquivos incluídos / Included files

| Caminho / Path | Descrição em português | Description in English |
|---|---|---|
| `.gitignore` | Exclui arquivos comuns de origem, dados, relatórios, credenciais e artefatos locais. | Excludes common source, data, report, credential, and local artifact files. |
| `MANIFEST.md` | Este inventário, as exclusões e os limites da triagem. | This inventory, exclusions, and screening limits. |
| `README.pt-BR.md` | Apresentação do portfólio em português. | Portfolio overview in Portuguese. |
| `README.md` | Apresentação do portfólio em inglês. | Portfolio overview in English. |
| `docs/architecture.md` | Arquitetura conceitual bilíngue e composição dos schemas. | Bilingual conceptual architecture and schema composition. |
| `docs/dependencies.md` | Chaves estrangeiras e dependências de views inferidas estaticamente do DDL. | Foreign keys and view dependencies inferred statically from DDL. |
| `docs/data-dictionary-template.md` | Modelo bilíngue vazio, sem catálogo de colunas de origem. | Blank bilingual template with no source column catalog. |
| `docs/metric-catalog.md` | Rótulos vistos nas capturas, interpretações em inglês e limites de definição. | Labels visible in screenshots, English interpretations, and definition limits. |
| `docs/powerbi-inventory.md` | Inventário agregado de metadados e comparações estáticas do Power BI. | Aggregate inventory of Power BI metadata and static comparisons. |
| `docs/project-insights-and-roadmap.md` | Insights, análises, validações, sugestões de dashboards e próximos passos em português e inglês. | Insights, analyses, validation history, dashboard suggestions, and next steps in Portuguese and English. |
| `docs/security-and-scope.md` | Materiais incluídos/excluídos e limites da revisão de segurança. | Included/excluded materials and security-review limits. |
| `docs/synthetic-validation.md` | Resultados e limites da validação sintética. | Results and limits of synthetic validation. |
| `docs/technical-status.md` | Status técnico, evidências e pendências. | Technical status, evidence, and outstanding work. |
| `powerbi/dashboard-synthetic.html` | Painel demonstrativo sintético em português. | Synthetic demo dashboard in Portuguese. |
| `powerbi/dashboard-synthetic.en.html` | Painel demonstrativo sintético em inglês, com a mesma fixture. | Synthetic demo dashboard in English, using the same fixture. |
| `powerbi/synthetic/README.md` | Documentação bilíngue da fixture, dos exemplos e do verificador. | Bilingual documentation for the fixture, examples, and validator. |
| `powerbi/synthetic/SyntheticSupportCases.csv` | Dados sintéticos de 12 linhas. | Synthetic 12-row data fixture. |
| `powerbi/synthetic/dAtendimento.csv` | Dimensão sintética Humano/BOT; nomes de colunas mantidos como identificadores do modelo. | Synthetic Human/BOT dimension; column names are retained as model identifiers. |
| `powerbi/synthetic/synthetic_transform.m` | Transformação Power Query sobre a fixture sintética. | Power Query transformation over the synthetic fixture. |
| `powerbi/synthetic/synthetic_measures.dax` | Medidas DAX demonstrativas sobre dados sintéticos. | Demonstration DAX measures over synthetic data. |
| `powerbi/synthetic/validate_synthetic.ps1` | Verificações estáticas e aritmética independente da fixture. | Static checks and independent fixture arithmetic. |

Names of source fields and measures are retained where needed as technical identifiers. Explanatory documentation and the demonstration interface are available in both languages.

Nomes de campos e medidas de origem são mantidos quando necessários como identificadores técnicos. A documentação explicativa e a interface demonstrativa estão disponíveis nos dois idiomas.

## Fora do pacote / Excluded from the package

Não estão incluídos SQL de origem, dicionário detalhado de colunas, extratos DAX/M originais, PBIP/PBIX, registros empresariais, regras de negócio originais, relatórios internos de diretoria/jurídico ou instruções de acesso a repositórios privados. Os exemplos DAX/M incluídos operam somente sobre a fixture sintética e permanecem sujeitos aos limites documentados.

The package excludes source SQL, the detailed column dictionary, original DAX/M extracts, PBIP/PBIX files, enterprise records, original business rules, internal director/legal reports, and private-repository access instructions. Included DAX/M examples operate only on the synthetic fixture and remain subject to the documented limits.

## Integridade e triagem / Integrity and screening

Este pacote se limita a documentação conceitual e demonstração sintética. A triagem automática de padrões comuns é auxiliar: não certifica anonimização e não substitui revisão contextual. Nenhum arquivo empresarial excluído deve ser acrescentado sem nova revisão e autorização específica.

This package is limited to conceptual documentation and a synthetic demonstration. Automated checks for common patterns are only a screening aid: they do not certify anonymization or replace contextual review. Excluded enterprise files must not be added without renewed review and specific authorization.
