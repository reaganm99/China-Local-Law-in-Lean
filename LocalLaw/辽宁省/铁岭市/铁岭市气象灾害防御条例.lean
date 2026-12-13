import Std

/- 《铁岭市气象灾害防御条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2023-10-16，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市气象灾害防御条例»

/- 原文
第二十六条　公安、交通主管部门应当根据气象主管机构对城市道路、高速公路和城市轨道交通沿线的天气实况监测和预报预警信息，及时调整交通疏导和管制措施，避免和减轻气象灾害对道路交通的影响。
-/

/- 依据气象信息调整交通措施。公安、交通主管部门应当根据气象主管机构对规定交通线路的天气实况监测和预报预警信息，及时调整交通疏导和管制措施。 -/
inductive TrafficAuthority where
  | publicSecurity
  | transport
  | other
  deriving DecidableEq

inductive RouteKind where
  | urbanRoad
  | expressway
  | urbanRail
  | other
  deriving DecidableEq

def weatherArticleApplies (authority : TrafficAuthority) (route : RouteKind) : Prop :=
  (authority = .publicSecurity ∨ authority = .transport) ∧
    (route = .urbanRoad ∨ route = .expressway ∨ route = .urbanRail)

def satisfiesWeatherAdjustment (authority : TrafficAuthority) (route : RouteKind)
    (usesMeteorologicalInformation timelyGuidance timelyControl : Bool) : Prop :=
  weatherArticleApplies authority route →
    usesMeteorologicalInformation = true ∧ timelyGuidance = true ∧ timelyControl = true

theorem guidanceAloneIsInsufficient (authority : TrafficAuthority) (route : RouteKind)
    (h : weatherArticleApplies authority route) :
    ¬ satisfiesWeatherAdjustment authority route true true false := by
  intro adjustment
  cases (adjustment h).2.2

example : satisfiesWeatherAdjustment .transport .urbanRoad true true true :=
  fun _ => ⟨rfl, rfl, rfl⟩

example : ¬ satisfiesWeatherAdjustment .publicSecurity .expressway true true false :=
  guidanceAloneIsInsufficient .publicSecurity .expressway ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩

end LocalLaw.«辽宁省».«铁岭市».«铁岭市气象灾害防御条例»
