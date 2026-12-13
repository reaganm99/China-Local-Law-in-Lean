import Std

/- 《长治市海绵城市建设管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
-/

namespace LocalLaw.«山西省».«长治市».«长治市海绵城市建设管理条例»

/- 原文
第十六条　市住房和城乡建设主管部门应当会同有关部门，结合本地实际确定可以不进行海绵城市建设的建设工程项目类别，并向社会公布。
-/

/- 可不进行海绵城市建设的工程项目类别。市住房和城乡建设主管部门会同有关部门，结合本地实际确定类别并向社会公布。 -/
def exemptionCategoryProcedure (jointlyDetermined reflectsLocalConditions publiclyAnnounced : Bool) : Bool :=
  jointlyDetermined && reflectsLocalConditions && publiclyAnnounced

theorem undisclosedCategoryProcedureIncomplete (jointlyDetermined reflectsLocalConditions : Bool) :
    exemptionCategoryProcedure jointlyDetermined reflectsLocalConditions false = false := by
  cases jointlyDetermined <;> cases reflectsLocalConditions <;> rfl

example : exemptionCategoryProcedure true true true = true := rfl
example : exemptionCategoryProcedure false true true = false := rfl

end LocalLaw.«山西省».«长治市».«长治市海绵城市建设管理条例»


/- 《长治市海绵城市建设管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
-/

namespace LocalLaw.«山西省».«长治市».«长治市海绵城市建设管理条例».Extra29

/- 原文
第二十九条　违反本条例规定，建设、勘察、设计、施工、监理单位的违法行为，依照国家规定记入本市建筑市场信用监管系统。
-/

/- 信用系统记入。建设、勘察、设计、施工、监理单位违反本条例的违法行为，依国家规定记入本市建筑市场信用监管系统。 -/
inductive SpongeCityEntity where
  | developer | siteSurvey | design | construction | supervision | other
  deriving DecidableEq
def constructionMarketCreditRecording (entity : SpongeCityEntity) (violatesOrdinance : Bool) : Bool :=
  (entity != .other) && violatesOrdinance
theorem constructionMarketCreditRecordingIff (entity : SpongeCityEntity) (violatesOrdinance : Bool) :
    constructionMarketCreditRecording entity violatesOrdinance = true ↔
    entity ≠ .other ∧ violatesOrdinance = true := by
  cases entity <;> cases violatesOrdinance <;> decide
example : constructionMarketCreditRecording .supervision true = true := by decide
example : constructionMarketCreditRecording .design false = false := by decide

end LocalLaw.«山西省».«长治市».«长治市海绵城市建设管理条例».Extra29
