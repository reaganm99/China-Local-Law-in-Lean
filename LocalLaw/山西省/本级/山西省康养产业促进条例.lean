import Std

/- 《山西省康养产业促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
-/

namespace LocalLaw.«山西省».«本级».«山西省康养产业促进条例»

/- 原文
第二条　本条例所称康养产业，是指以提高人民群众健康水平为核心形成的综合性产业，包括直接或者间接为康养活动提供物质或者非物质服务的养老、养生以及医疗、文化、体育、旅居等产业。
-/

/- 产业定义所列服务方式。以提高健康水平为核心，并直接或间接为康养活动提供物质或非物质服务 -/
def coversWellnessService (healthFocus direct indirect material intangible : Bool) : Bool :=
  healthFocus && (direct || indirect) && (material || intangible)

theorem indirectIntangibleHealthService :
    coversWellnessService true false true false true = true ∧
    coversWellnessService false false true false true = false :=
  ⟨rfl, rfl⟩

example : coversWellnessService true true false true false = true := rfl
example : coversWellnessService true true false false false = false := rfl

/- 原文
第十四条　鼓励康养产业经营者将小杂粮、红枣、核桃、沙棘等特色农产品以及连翘、黄芩、黄芪、党参、远志、款冬花、柴胡等道地优势中药材与康养项目相融合，开发具有山西特色的康养产业项目。
-/

/- 特色农产品融合方向。对经营者将特色农产品与康养项目融合以开发山西特色项目作鼓励性规定 -/
def encouragedProductProject (operator integratesLocalProduce developsShanxiProject : Bool) : Bool :=
  operator && integratesLocalProduce && developsShanxiProject

theorem encouragesLocalProductIntegration (operator integrated localProject : Bool)
    (hOperator : operator = true) (hIntegrated : integrated = true)
    (hLocal : localProject = true) :
    encouragedProductProject operator integrated localProject = true := by
  simp [encouragedProductProject, hOperator, hIntegrated, hLocal]

example : encouragedProductProject true true true = true := rfl
example : encouragedProductProject true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省康养产业促进条例»
