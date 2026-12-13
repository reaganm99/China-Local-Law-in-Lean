import Std

/- 《沈阳市城市地下空间开发利用管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市地下空间开发利用管理条例»

/- 原文
第二十一条　城市地下空间建设项目推广标准化设计、工厂化生产、装配化施工、信息化管理、智能化应用。
-/

/- 城市地下空间建设项目的推广事项。列举的五类措施受推广，项目类型作为输入。 -/
inductive ConstructionMeasure where
  | standardizedDesign
  | factoryProduction
  | assemblyConstruction
  | digitalManagement
  | intelligentApplications
  | other

def promotedForProject (urbanUnderground : Bool) (measure : ConstructionMeasure) : Bool :=
  urbanUnderground && (match measure with
    | .standardizedDesign | .factoryProduction | .assemblyConstruction
    | .digitalManagement | .intelligentApplications => true
    | .other => false)

theorem all_listed_measures_promoted_for_underground_projects :
    promotedForProject true .standardizedDesign = true ∧
    promotedForProject true .factoryProduction = true ∧
    promotedForProject true .assemblyConstruction = true ∧
    promotedForProject true .digitalManagement = true ∧
    promotedForProject true .intelligentApplications = true := by decide

example : promotedForProject true .assemblyConstruction = true := by decide
example : promotedForProject false .standardizedDesign = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市地下空间开发利用管理条例»
