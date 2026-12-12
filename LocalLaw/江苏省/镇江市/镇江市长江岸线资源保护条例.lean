import Std

/- 《镇江市长江岸线资源保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市长江岸线资源保护条例»

/- 原文
第七条　任何单位和个人都有义务保护长江岸线资源，造成长江岸线生态环境损害的，应当承担修复和损害赔偿责任。
对在长江岸线资源保护工作中做出显著成绩的，按照国家和省有关规定给予表彰、奖励。
-/

/- 第一款的生态损害责任。外部核定损害发生在长江岸线生态环境，并核定与该主体之间的因果关系。两项均成立时，本款同时要求修复和损害赔偿。不确定损失数额、履行方式或其他条款的责任。 -/
inductive ShoreObligation where
  | restoration | compensation
  deriving DecidableEq

def shoreDuties (shoreDamage causedByParty : Bool) : List ShoreObligation :=
  if shoreDamage && causedByParty then [.restoration, .compensation] else []

theorem bothDutiesOnDamage (shoreDamage causedByParty : Bool) :
    (.restoration ∈ shoreDuties shoreDamage causedByParty ∧
     .compensation ∈ shoreDuties shoreDamage causedByParty) ↔
     shoreDamage = true ∧ causedByParty = true := by
  cases shoreDamage <;> cases causedByParty <;> decide

example : shoreDuties true true = [.restoration, .compensation] := rfl
example : shoreDuties true false = [] := rfl
example : shoreDuties false true = [] := rfl

/- 原文
第十八条　长江岸线资源利用条件较好，对防洪安全、河势稳定、供水安全以及生态环境影响较小的区域，可以规划为开发利用区。
-/

/- 开发利用区的规划条件。岸线资源利用条件较好，且对防洪安全、河势稳定、供水安全和生态环境的影响均较小，方满足本条所列规划条件。 -/
def satisfiesDevelopmentCriteria
    (favorableUse lowFloodImpact lowRiverImpact lowSupplyImpact lowEcologicalImpact : Bool) :
    Bool :=
  favorableUse && lowFloodImpact && lowRiverImpact && lowSupplyImpact && lowEcologicalImpact

theorem ecologicalImpactRequired (use flood river supply : Bool) :
    satisfiesDevelopmentCriteria use flood river supply false = false := by
  simp [satisfiesDevelopmentCriteria]

example : satisfiesDevelopmentCriteria true true true true true = true := rfl

example : satisfiesDevelopmentCriteria true true true true false = false :=
  ecologicalImpactRequired true true true true

end LocalLaw.«江苏省».«镇江市».«镇江市长江岸线资源保护条例»
