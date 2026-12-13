import Std

/- 《沧州市南大港湿地保护规定》
沧州市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市南大港湿地保护规定»

/- 原文
第二条　本规定适用于南大港湿地的保护、利用、修复及相关管理活动。
本规定所称南大港湿地是指国务院林业草原主管部门依法列入国家重要湿地名录的南大港国家重要湿地。
-/

/- 适用活动和湿地范围。保护、利用、修复及相关管理活动以依法列入国家重要湿地名录的南大港国家重要湿地为范围 -/
inductive WetlandActivity where
  | protection
  | use
  | restoration
  | relatedManagement
  | other

def wetlandRegulationApplies (withinListedNandagang : Bool) :
    WetlandActivity → Bool
  | .protection | .use | .restoration | .relatedManagement => withinListedNandagang
  | .other => false

theorem enumeratedActivitiesWithinListedWetland (withinListedNandagang : Bool) :
    wetlandRegulationApplies withinListedNandagang .protection = withinListedNandagang ∧
    wetlandRegulationApplies withinListedNandagang .use = withinListedNandagang ∧
    wetlandRegulationApplies withinListedNandagang .restoration = withinListedNandagang ∧
    wetlandRegulationApplies withinListedNandagang .relatedManagement = withinListedNandagang := by
  simp [wetlandRegulationApplies]

example : wetlandRegulationApplies true .restoration = true := by decide
example : wetlandRegulationApplies false .relatedManagement = false := by decide
example : wetlandRegulationApplies true .other = false := by decide

/- 原文
第十六条　进入南大港湿地参观、旅游的单位和个人，应当自觉遵守湿地的管理规定，爱护公共设施，保护湿地资源。
组织无人驾驶航空器在南大港湿地上空实施飞行活动，应当严格遵守法律法规有关规定。公安机关依法查处违规飞行行为。
-/

/- 第一款。进入湿地参观或旅游的单位和个人，应遵守管理规定、爱护公共设施并保护湿地资源 -/
def visitDutiesApply (entered visiting touring : Bool) : Bool :=
  entered && (visiting || touring)

def visitDutiesSatisfied (managementRules publicFacilities wetlandResources : Bool) : Bool :=
  managementRules && publicFacilities && wetlandResources

def compliesWithVisitParagraph (entered visiting touring managementRules
    publicFacilities wetlandResources : Bool) : Bool :=
  !visitDutiesApply entered visiting touring ||
    visitDutiesSatisfied managementRules publicFacilities wetlandResources

theorem applicableVisitRequiresAllDuties (entered visiting touring rules facilities resources : Bool)
    (h : visitDutiesApply entered visiting touring = true)
    (hComplies : compliesWithVisitParagraph entered visiting touring rules facilities resources = true) :
    rules = true ∧ facilities = true ∧ resources = true := by
  simpa [compliesWithVisitParagraph, visitDutiesSatisfied, h, Bool.and_eq_true, and_assoc] using hComplies

example : compliesWithVisitParagraph true false true true true true = true := by decide
example : compliesWithVisitParagraph true true false true false true = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市南大港湿地保护规定»
