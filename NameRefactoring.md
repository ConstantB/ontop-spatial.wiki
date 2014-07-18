# Proposals

Here we are collecting ideas about new names for Ontop 2.0.

- [ ]  CQIE -> (Datalog)Rule

- [ ]  QuestDB (module, package, class) -> QuestRepository

- [ ] MappingAnalyser -> Mapping2DatalogConverter (may be improved)

- [ ] Predicate -> FunctionSymbol

- [ ] Function -> CompositeTerm

- [ ] OBDAMappingAxiom (getTargetQuery) -> ? getTargetTerms

- [x] VisitedQuery -> ParsedSQLQuery

  - [x] ParsedSQLQuery (String queryString, boolean unquote) -> ParsedSQLQuery (String queryString, boolean deepParsing) 

  - [x] ParsedSQLQuery (Statement statement, boolean unquote) -> ParsedSQLQuery (Statement statement, boolean deepParsing) 

  - [x] getTableList -> getTables

  - [x] getSubSelectList -> getSubSelects

- [x] SQLQueryTranslator -> SQLQueryParser

  - [x] constructParser(String query, boolean generateViews) -> parse(query, deeply)

- [x] TablesNameVisitor -> TableNameVisitor
 
  - [x] getTableList -> getTables

- [x] SubSelectVisitor (getSubSelectList) -> getSubSelects







