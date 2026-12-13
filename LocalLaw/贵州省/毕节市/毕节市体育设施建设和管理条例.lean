import Std

/- 《毕节市体育设施建设和管理条例》
毕节市人民代表大会常务委员会 · 索引公布日 2024-11-20，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市体育设施建设和管理条例»

/- 原文
第二十六条　高危险性体育项目设施的建设和管理按照国家有关规定执行。
-/

/- 高危险性体育项目设施的建设和管理。该类设施在建设和管理两方面均按国家有关规定执行。 -/
inductive FacilityActivity where
  | construction
  | management
  | use

def article26RefersToNationalRules
    (highRiskSportFacility : Bool) (activity : FacilityActivity) : Bool :=
  match activity with
  | .construction | .management => highRiskSportFacility
  | .use => false

theorem highRiskFacilityConstructionAndManagementFollowNationalRules :
    article26RefersToNationalRules true .construction = true ∧
    article26RefersToNationalRules true .management = true :=
  ⟨rfl, rfl⟩

example : article26RefersToNationalRules true .management = true := rfl
example : article26RefersToNationalRules false .construction = false := rfl
example : article26RefersToNationalRules true .use = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市体育设施建设和管理条例»
