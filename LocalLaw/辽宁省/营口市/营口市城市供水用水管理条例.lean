import Std

/- 《营口市城市供水用水管理条例》
营口市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市城市供水用水管理条例»

/- 原文
第四十一条　产生或者使用有毒有害物质的用户，应当以间接方式取用城市供水，禁止将生产用水管网与城市供水管网直接连接。
-/

/- 特定用户的城市供水取用方式。产生或使用有毒有害物质的用户须间接取水，生产用水管网不得直接连接城市供水管网。 -/
def waterIntakeComplies (produces uses indirect directConnection : Bool) : Bool :=
  !(produces || uses) || (indirect && !directConnection)

theorem indirectIntakeCannotCureDirectConnection (produces uses : Bool)
    (h : produces = true ∨ uses = true) :
    waterIntakeComplies produces uses true true = false := by
  have covered : (produces || uses) = true := by simpa using h
  simp [waterIntakeComplies, covered]

example : waterIntakeComplies true false true false = true := by decide
example : waterIntakeComplies false true true true = false := by decide
example : waterIntakeComplies true false false false = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市城市供水用水管理条例»


/- 《营口市城市供水用水管理条例》
营口市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市城市供水用水管理条例».Extra19

/- 原文
第十九条　新建、改建、扩建的城市供水管道或者供水设施，在投入使用或者与城市公共供水管网连接前，城市公共供水单位、建设单位应当进行清洗消毒，经具有水质检测资质的机构检测合格后，方可投入使用。
-/

/- 新建、改建、扩建城市供水管道或设施的投用前置条件。供水单位和建设单位应当在投用或者接入城市公共供水管网前完成清洗消毒，投用须经具有水质检测资质的机构检测合格。 -/
inductive ConstructionKind where
  | newBuild | alteration | expansion | other

def coveredWork (kind : ConstructionKind) (urbanSupplyPipelineOrFacility : Bool) : Bool :=
  match kind with
  | .newBuild | .alteration | .expansion => urbanSupplyPipelineOrFacility
  | .other => false

def cleaningRequiredBefore (kind : ConstructionKind) (urbanSupplyPipelineOrFacility use connection : Bool) : Bool :=
  coveredWork kind urbanSupplyPipelineOrFacility && (use || connection)

def clearsArticleUseConditions (kind : ConstructionKind)
    (urbanSupplyPipelineOrFacility cleaned disinfected qualifiedTester passed : Bool) : Bool :=
  !(coveredWork kind urbanSupplyPipelineOrFacility) ||
    (cleaned && disinfected && qualifiedTester && passed)

theorem unqualifiedTesterCannotClearUse (kind : ConstructionKind)
    (covered : coveredWork kind true = true) (cleaned disinfected passed : Bool) :
    clearsArticleUseConditions kind true cleaned disinfected false passed = false := by
  simp [clearsArticleUseConditions, covered]

example : cleaningRequiredBefore .alteration true false true = true := by decide
example : clearsArticleUseConditions .expansion true true true true true = true := by decide
example : clearsArticleUseConditions .newBuild true true true true false = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市城市供水用水管理条例».Extra19
