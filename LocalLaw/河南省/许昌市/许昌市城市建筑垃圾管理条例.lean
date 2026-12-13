import Std

/- 《许昌市城市建筑垃圾管理条例》
许昌市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市城市建筑垃圾管理条例»

/- 原文
第二十九条　市城乡一体化示范区、经济技术开发区、东城区管委会，按照市人民政府规定的职责权限执行本条例。
-/

/- 管委会的执行职责。三类管委会执行本条例的具体事项须落在市人民政府规定的职责权限内。 -/
inductive Committee where
  | urbanRuralDemonstration | economicTechnologicalDevelopment | easternUrbanDistrict | other

def mayImplement (committee : Committee) (assignedByMunicipalGovernment : Bool) : Bool :=
  assignedByMunicipalGovernment && match committee with
  | .urbanRuralDemonstration | .economicTechnologicalDevelopment | .easternUrbanDistrict => true
  | .other => false

theorem requiresMunicipalAssignment (committee : Committee) :
    mayImplement committee false = false := rfl

example : mayImplement .economicTechnologicalDevelopment true = true := rfl
example : mayImplement .easternUrbanDistrict false = false := rfl
example : mayImplement .other true = false := rfl

end LocalLaw.«河南省».«许昌市».«许昌市城市建筑垃圾管理条例»
