# Segurança e escopo / Security and scope

## Português

### Incluído neste pacote

- Documentação conceitual, sem nomes de organizações ou pessoas, incluindo nomes dos dois schemas e contagens gerais de objetos.
- Mapa de dependências derivado estaticamente do DDL e resumo agregado do inventário PBIP; as views não foram executadas.
- Modelo vazio de dicionário, sem catálogo de colunas de origem.
- Painel HTML autocontido e fixture de 12 linhas com dados sintéticos.
- Exemplos DAX/M sintéticos e verificador estático; as quatro medidas corrigidas ainda não foram recompiladas no mecanismo DAX.

### Excluído

- DDL de origem, dicionário detalhado de colunas e definições SQL das views.
- Extratos DAX/M originais e arquivos PBIP/PBIX.
- Caches, conexões e conteúdo visual detalhado dos relatórios.
- Registros empresariais, conversas, identificadores e mapeamentos reais.
- Regras de negócio originais, relatórios internos de diretoria/jurídico, arquivos de segurança/status e instruções de acesso ao repositório privado.

Uma busca automática por padrões comuns pode encontrar exposições óbvias, mas não prova anonimização nem substitui revisão contextual. Este documento descreve limites técnicos; não é certificação de anonimização nem parecer jurídico. O escopo público limita-se aos materiais sintéticos e conceituais incluídos neste pacote.

## English

### Included in this package

- Conceptual documentation without organization or person names, including the two schema names and high-level object counts.
- A dependency map inferred statically from DDL and an aggregate PBIP inventory summary; the views were not executed.
- A blank data dictionary template with no source column catalog.
- A self-contained HTML dashboard and a 12-row synthetic fixture.
- Synthetic DAX/M examples and a static validator; the four corrected measures have not been recompiled in the DAX engine.

### Excluded

- Source DDL, detailed column dictionary, and SQL view definitions.
- Original DAX/M extracts and PBIP/PBIX files.
- PBIP, PBIX, caches, connections, and detailed report metadata.
- Enterprise records, conversations, identifiers, and real mappings.
- Original business rules, internal director/legal reports, security/status files, and private-repository access instructions.

Automated searches for common patterns can identify obvious exposures but cannot prove anonymization or replace contextual review. This document describes technical limits; it is not an anonymization certification or legal opinion. Public scope is limited to the synthetic and conceptual materials included in this package.
