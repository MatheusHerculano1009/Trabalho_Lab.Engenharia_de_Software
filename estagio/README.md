# Sistema de Estágio

Trabalho de Laboratório de Engenharia de Software / Banco de Dados (FATEC).
Sistema web para cadastro e consulta de **empresas**, **estagiários** e **contratos de estágio**, com uma tela e uma API de **análise de dados** sobre o perfil dos alunos, a origem escolar e a relação aluno–empresa.

## Tecnologias

- Java 25
- Spring Boot 4.1.1 (Web MVC, Data JPA, Validation)
- Thymeleaf + Tailwind CSS (arquivo local em `/js/tailwind.js`, funciona sem internet)
- MySQL
- Lombok
- Maven (wrapper `mvnw` incluído)

## Como rodar

1. Instale o **JDK 25** e o **MySQL** (porta 3306 ou a sua de preferência).
2. **Banco de dados** (escolha uma opção):
   - **Com dados de exemplo (recomendado):** importe o script `src/SQL/EstagioBanco.sql`.
   - **Banco vazio:** não faça nada. O banco `estagio` e as tabelas são criados sozinhos na primeira execução.
3. Abra `estagio/src/main/resources/application.properties` e ajuste `spring.datasource.password` para a senha do **seu** MySQL.
4. Na pasta `estagio/`, rode:
   ```bash
   ./mvnw spring-boot:run
   ```
   No Windows (PowerShell): `.\mvnw.cmd spring-boot:run`. Também dá para executar a classe `EstagioApplication` pela IDE.
5. Acesse http://localhost:8080

Para parar a aplicação, use `Ctrl + C` no terminal.

## Banco de dados

O script `src/SQL/EstagioBanco.sql` cria o banco `estagio`, as tabelas `empresa`, `estagiario` e `contrato` e insere dados de exemplo (8 empresas, 22 estagiários e 16 contratos).

```bash
mysql -u root -p < src/SQL/EstagioBanco.sql
```

Também funciona pelo MySQL Workbench: abra o arquivo e execute.

> **Atenção:** o script apaga as três tabelas antes de recriá-las. Rodar de novo zera os dados cadastrados.

Modelo das tabelas:

| Tabela | Campos principais |
|---|---|
| `empresa` | nome, CNPJ, área de atuação, cidade, CEP, e-mail, site, telefone, contato, cargo do contato, departamento, LinkedIn |
| `estagiario` | nome, RA (único, 13 dígitos), contato, curso, semestre, período, turno, escola de origem, endereço da escola, vezes no vestibular, faixa de renda, etnia, gênero |
| `contrato` | empresa (FK), estagiário (FK), início, término, carga horária, área, cargo, função, modalidade, supervisor, cargo do supervisor |

## Telas

Com a aplicação rodando, estas são as telas principais:

| Tela | Link |
|---|---|
| Início | http://localhost:8080/ |
| Análise de dados | http://localhost:8080/analise |
| Empresas: listagem | http://localhost:8080/empresa/listar |
| Empresas: cadastro | http://localhost:8080/empresa/cadastrar |
| Estagiários: listagem | http://localhost:8080/estagiario/listar |
| Estagiários: cadastro | http://localhost:8080/estagiario/cadastrar |
| Contratos: listagem | http://localhost:8080/contrato/listar |
| Contratos: cadastro | http://localhost:8080/contrato/cadastrar |

A edição e a exclusão são feitas pelos botões da listagem de cada cadastro.

## Análise de dados

A tela `/analise` mostra os totais (empresas, estagiários, contratos e contratos em vigor) e a quantidade de registros agrupados por:

- **Estagiários:** curso, escola de origem, faixa de renda, etnia, gênero e vezes que prestou vestibular
- **Empresas:** área de atuação e cidade
- **Contratos:** modalidade e área

Campos sem preenchimento aparecem como "Não informado". Um contrato está "em vigor" quando não tem data de término ou o término é hoje ou posterior.

## API REST

Prefixo `/api/v1`. As rotas exigem o cabeçalho `X-API-KEY` (exceto `/api/v1/public/**`) (chaves definidas em `estagio.api.keys`, no `application.properties`).

| Método | Rota | Descrição |
|---|---|---|
| GET/POST | `/api/v1/empresas` | Lista / cadastra |
| GET/PUT/DELETE | `/api/v1/empresas/{id}` | Busca / altera / remove |
| GET/POST | `/api/v1/estagiarios` | Lista / cadastra |
| GET/PUT/DELETE | `/api/v1/estagiarios/{id}` | Busca / altera / remove |
| GET/POST | `/api/v1/contratos` | Lista / cadastra |
| GET/PUT/DELETE | `/api/v1/contratos/{id}` | Busca / altera / remove |
| GET | `/api/v1/estagiarios/ra/{ra}` | Busca estagiário pelo RA |
| GET | `/api/v1/public/status` | Status da API (não exige chave) |
| GET | `/api/v1/analise` | Mesmos dados da tela de análise, em JSON |

Exemplo:

```bash
curl -H "X-API-KEY: cco123" http://localhost:8080/api/v1/analise
```


## Estrutura do projeto

```
src/
├── SQL/EstagioBanco.sql   Script do MySQL (tabelas + dados de exemplo)
└── main/java/br/edu/fatec/estagio/
    ├── controller/   Telas web (Home, Empresa, Estagiario, Contrato, Analise)
    ├── service/      Regras de negócio (inclui AnaliseService)
    ├── repository/   Acesso ao banco (Spring Data JPA)
    ├── model/        Entidades JPA
    ├── dto/          Objetos de formulário com validação
    └── api/          API REST (controllers, DTOs, tratamento de erros, chave de API)
```

Fluxo de uma requisição: `controller → service → repository → MySQL`.


## FIM