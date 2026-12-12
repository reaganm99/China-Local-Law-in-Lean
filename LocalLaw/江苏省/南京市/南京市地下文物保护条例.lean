import Std

/- 《南京市地下文物保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-12-29，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
-/

namespace LocalLaw.«江苏省».«南京市».«南京市地下文物保护条例»

/- 原文
第八条　符合本条例第七条第一款规定的河道、堤防、水库、铁路、轨道交通、道路等重要基础设施的建设项目用地，经相关文物行政主管部门同意，可以先进行考古调查，再确定可能埋藏地下文物的具体勘探范围。
-/

/- 重要基础设施建设项目用地先行考古调查。适用第七条第一款的重大基础设施用地经有关文物行政主管部门同意，可以先调查后确定勘探范围。 -/
def surveyFirst (coveredByArticle7 importantInfrastructure authorityConsents : Bool) : Prop :=
  coveredByArticle7 = true ∧ importantInfrastructure = true ∧ authorityConsents = true

theorem surveyFirst_iff (coveredByArticle7 importantInfrastructure authorityConsents : Bool) :
    surveyFirst coveredByArticle7 importantInfrastructure authorityConsents ↔
      coveredByArticle7 = true ∧ importantInfrastructure = true ∧ authorityConsents = true := Iff.rfl

example : surveyFirst true true true := ⟨rfl, rfl, rfl⟩
example : ¬ surveyFirst true true false := by
  intro permitted
  cases permitted.2.2

/- 原文
第十一条　本条例第七条第一款规定之外的建设项目用地，鼓励建设单位在施工前依法向文物行政主管部门申请考古调查、勘探。
前款规定的建设项目用地未申请考古调查、勘探的，建设单位应当在施工前制定地下文物保护预案。
-/

/- 第十一条第二款的施工前预案义务。第七条第一款范围之外的项目未申请考古调查、勘探时，建设单位应当在施工前制定地下文物保护预案。 -/
def requiresProtectionPlan (coveredByArticle7 appliedForArchaeology : Bool) : Prop :=
  coveredByArticle7 = false ∧ appliedForArchaeology = false

theorem requiresProtectionPlan_iff (coveredByArticle7 appliedForArchaeology : Bool) :
    requiresProtectionPlan coveredByArticle7 appliedForArchaeology ↔
      coveredByArticle7 = false ∧ appliedForArchaeology = false := Iff.rfl

example : requiresProtectionPlan false false := ⟨rfl, rfl⟩
example : ¬ requiresProtectionPlan false true := by
  intro required
  cases required.2

end LocalLaw.«江苏省».«南京市».«南京市地下文物保护条例»
