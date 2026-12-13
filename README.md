# Data Warehouse & Analytics Project

[![License: MIT](https://img.shields.io/badge/License-MIT-2EA043?style=for-the-badge)](LICENSE) [![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)

Este repositório contém um projeto de **Data Warehouse e Analytics**, desenvolvido com foco na aplicação de boas práticas de Engenharia de Dados, desde a ingestão e transformação de dados até a construção de um modelo analítico.

O projeto utiliza dados provenientes de dois sistemas de origem, CRM e ERP, para construir um Data Warehouse utilizando SQL Server, transformando dados brutos em informações estruturadas e prontas para análise.

⭐ Se este projeto for útil, considere deixar uma estrela no repositório.

---

## 📁 Estrutura do Projeto

```text
sql-data-warehouse-project/
│
├── datasets/               Arquivos de dados de origem
│   ├── source_crm/         Arquivos provenientes do CRM
│   └── source_erp/         Arquivos provenientes do ERP
│
├── docs/                   Documentação e diagramas do projeto
│
├── scripts/                Scripts SQL do projeto
│   ├── init_database.sql   Inicialização do banco de dados
│   ├── bronze/             Ingestão dos dados brutos
│   ├── silver/             Limpeza e transformação dos dados
│   └── gold/               Modelagem dos dados para análise
│
└── tests/                  Scripts de validação da qualidade dos dados
```

---

## 🏗️ Arquitetura de Dados

O projeto segue a **Medallion Architecture**, organizando o processamento dos dados em três camadas: Bronze, Silver e Gold.

![Data Architecture](docs/arquitetura_do_projeto.png)

1. **Bronze Layer:** armazena os dados brutos, preservando sua estrutura original. Os arquivos CSV dos sistemas CRM e ERP são carregados para o SQL Server.
2. **Silver Layer:** realiza processos de limpeza, padronização, tratamento de inconsistências e integração dos dados.
3. **Gold Layer:** disponibiliza dados estruturados e modelados em um Star Schema, preparados para consultas analíticas e relatórios.

---

## 📖 Visão Geral do Projeto

Durante o desenvolvimento, serão realizadas as seguintes etapas:

1. **Planejamento e arquitetura:** definição dos requisitos, arquitetura de dados e organização das camadas do Data Warehouse.
2. **Ingestão de dados:** importação dos arquivos de origem e carregamento na camada Bronze.
3. **Transformação de dados:** limpeza, padronização e integração dos dados na camada Silver.
4. **Modelagem dimensional:** construção de tabelas fato e dimensão na camada Gold.
5. **Validação e qualidade:** implementação de testes para verificar a consistência e integridade dos dados.
6. **Análise de dados:** desenvolvimento de consultas SQL para responder a questões relacionadas ao negócio.

---

## 🛠️ Tecnologias e Ferramentas

- **SQL Server:** banco de dados utilizado para construção do Data Warehouse.
- **SQL:** linguagem utilizada para ingestão, transformação, modelagem e análise dos dados.
- **SQL Server Management Studio (SSMS):** gerenciamento e execução de consultas SQL.
- **Git e GitHub:** versionamento e documentação do projeto.
- **Draw.io:** criação dos diagramas de arquitetura e modelagem.
- **Notion:** organização e acompanhamento das etapas do projeto.

---

## 🚀 Requisitos do Projeto

### Construção do Data Warehouse (Engenharia de Dados)

#### Objetivo

Desenvolver um Data Warehouse moderno utilizando SQL Server para consolidar dados de vendas, permitindo a geração de relatórios analíticos e apoiando a tomada de decisões.

#### Especificações

- **Fontes de dados:** importar dados de dois sistemas de origem (ERP e CRM), disponibilizados em arquivos CSV.
- **Qualidade dos dados:** identificar, tratar e resolver problemas de qualidade dos dados antes das análises.
- **Integração:** combinar os dados das duas fontes em um único modelo de dados, estruturado e intuitivo, projetado para consultas analíticas.
- **Escopo:** trabalhar apenas com o conjunto de dados mais recente, sem necessidade de implementar historização dos dados.
- **Documentação:** fornecer documentação clara do modelo de dados para apoiar tanto os usuários de negócio quanto as equipes de Analytics.

---

### BI: Analytics & Relatórios (Análise de Dados)

#### Objetivo

Desenvolver análises utilizando SQL para gerar insights detalhados sobre:

- **Comportamento dos Clientes:** analisar padrões de compra, frequência de consumo e comportamento dos clientes.
- **Desempenho dos Produtos:** avaliar o desempenho comercial dos produtos, identificando os mais e menos vendidos.
- **Tendências de Vendas:** analisar a evolução das vendas ao longo do tempo, identificando padrões e tendências.

Essas análises têm como finalidade fornecer indicadores relevantes e informações estratégicas para apoiar a tomada de decisões.

---

## 📚 Documentação e Materiais

A documentação complementar está organizada na pasta `docs/`, incluindo:

- Requisitos do projeto.
- Arquitetura de dados.
- Fluxos de ingestão e transformação.
- Convenções de nomenclatura.
- Modelo dimensional.
- Catálogo de dados.

Os scripts SQL estão organizados na pasta `scripts/`, seguindo a sequência de construção das camadas do Data Warehouse.

Os testes de qualidade estão disponíveis na pasta `tests/`.

---

## 📄 Licença

Este projeto está licenciado sob a licença **MIT**. Consulte o arquivo [LICENSE](LICENSE) para mais informações.

---

## 👨‍💻 Sobre mim

Olá! Sou **Jean Marcos**, estudante de Bacharelado em Sistemas de Informação e profissional em transição para a área de **Engenharia de Dados**.

Tenho experiência com análise de dados, Business Intelligence e desenvolvimento de soluções para automatização de processos. Atualmente, estou aprofundando meus conhecimentos em SQL, Python, bancos de dados e construção de pipelines de dados.

Meu objetivo é desenvolver soluções de dados eficientes, escaláveis e capazes de transformar dados em informações relevantes para o negócio.

- **LinkedIn:** [Jean Marcos](https://www.linkedin.com/in/jeanmarcoscor/)
- **GitHub:** [jeanmcorreia](https://github.com/jeanmcorreia)

---

## 🙏 Créditos

Este projeto é baseado no material educacional desenvolvido por **Baraa Khatib Salkini**, da [Data With Baraa](https://www.datawithbaraa.com/).

- [Repositório original](https://github.com/DataWithBaraa/sql-data-warehouse-project)
- [Curso completo no YouTube](https://youtu.be/9GVqKuTVANE)
- [Building a Modern Data Warehouse – Udemy](https://www.udemy.com/course/building-a-modern-data-warehouse-data-engineering-bootcamp/)
