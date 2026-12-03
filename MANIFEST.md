# Conteúdo do pacote de portfólio / Portfolio package contents

## Arquivos incluídos / Included files

- `.gitignore` — excludes common source, data, report, and credential files.
- `MANIFEST.md` — inventory, exclusions, and screening limits.
- `README.pt-BR.md` — apresentação em português.
- `README.md` — presentation in English.
- `docs/architecture.md` — arquitetura conceitual bilíngue com schemas e contagens de objetos.
- `docs/dependencies.md` — dependências inferidas estaticamente do DDL; segundo relato do autor, as 24 views foram executadas e validadas no trabalho original, mas os resultados individuais não estão incluídos.
- `docs/data-dictionary-template.md` — modelo vazio e bilíngue, sem catálogo de colunas de origem.
- `docs/metric-catalog.md` — rótulos legíveis nas capturas Power BI, sem fórmulas inferidas.
- `docs/powerbi-inventory.md` — resumo agregado de metadados e validações estáticas do Power BI.
- `docs/project-insights-and-roadmap.md` — aprendizados, sugestões de dashboards e próximos passos.
- `docs/synthetic-validation.md` — resultados e limites da fixture sintética.
- `docs/technical-status.md` — factual scope and validation limits.
- `docs/security-and-scope.md` — included and excluded material.
- `powerbi/dashboard-synthetic.html` — self-contained synthetic dashboard.
- `powerbi/synthetic/` — fixture CSV, M, DAX e verificador estáticos inteiramente sintéticos.

## Fora do pacote / Excluded from the package

Não estão incluídos SQL de origem, dicionário detalhado de colunas, extratos DAX/M originais, PBIP/PBIX, registros empresariais, regras de negócio originais, relatórios internos de diretoria/jurídico ou instruções de acesso a repositórios privados. Os exemplos DAX/M incluídos operam somente sobre a fixture sintética e permanecem sujeitos aos limites documentados.

The package excludes source SQL, the detailed column dictionary, original DAX/M extracts, PBIP/PBIX files, enterprise records, original business rules, internal director/legal reports, and private-repository access instructions. Included DAX/M examples operate only on the synthetic fixture and remain subject to the documented limits.

## Integridade e triagem

Este pacote se limita a documentação conceitual e demonstração sintética. A triagem automática de padrões comuns é auxiliar: não certifica anonimização e não substitui revisão contextual. Nenhum arquivo empresarial excluído deve ser acrescentado sem nova revisão e autorização específica.

## Integrity and screening

This package is limited to conceptual documentation and a synthetic demonstration. Automated checks for common patterns are only a screening aid: they do not certify anonymization or replace contextual review. Excluded enterprise files must not be added without renewed review and specific authorization.
