import Std

/- 《盐城市反食品浪费规定》
盐城市人民代表大会常务委员会 · 索引公布日 2025-10-17，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市反食品浪费规定»

/- 原文
第三条　反食品浪费工作应当坚持政府主导、部门协同、行业推进、公众参与、社会监督的原则。
-/

/- 反食品浪费工作的原则。政府主导、部门协同、行业推进、公众参与、社会监督须同时满足 -/
def observesWastePreventionPrinciples (governmentLeadership departmentalCoordination
    industryPromotion publicParticipation socialOversight : Bool) : Bool :=
  governmentLeadership && departmentalCoordination && industryPromotion &&
    publicParticipation && socialOversight

theorem principlesStillRequireSocialOversight (socialOversight : Bool) :
    observesWastePreventionPrinciples true true true true socialOversight = socialOversight := by
  rfl

example : observesWastePreventionPrinciples true true true true true = true := by decide
example : observesWastePreventionPrinciples true true true true false = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市反食品浪费规定»
