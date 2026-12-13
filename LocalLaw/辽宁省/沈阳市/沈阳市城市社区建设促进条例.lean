import Std

/- 《沈阳市城市社区建设促进条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市社区建设促进条例»

/- 原文
第三十七条　本市行政区域内农村社区建设工作，由市人民政府参照本条例，结合农村社区实际情况，作出相应的规定。
-/

/- 本市行政区域内农村社区建设规定的制定。在本市行政区域内的农村社区建设事项上，市人民政府参照条例并结合农村社区实际制定规定。 -/
inductive RulemakingAuthority where
  | municipalPeopleGovernment | other

def ruralCommunityRuleConforms (authority : RulemakingAuthority)
    (inCity ruralCommunityConstruction refersToOrdinance reflectsLocalConditions : Bool) : Bool :=
  let municipal := match authority with
    | .municipalPeopleGovernment => true
    | .other => false
  municipal && inCity && ruralCommunityConstruction && refersToOrdinance && reflectsLocalConditions

theorem rural_community_rules_require_local_conditions (authority : RulemakingAuthority)
    (inCity ruralCommunityConstruction refersToOrdinance : Bool) :
    ruralCommunityRuleConforms authority inCity ruralCommunityConstruction refersToOrdinance false = false := by
  cases authority <;> simp [ruralCommunityRuleConforms]

example : ruralCommunityRuleConforms .municipalPeopleGovernment true true true true = true := by decide
example : ruralCommunityRuleConforms .other true true true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市社区建设促进条例»
