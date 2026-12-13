import Std

/- 《黄山市制止餐饮浪费行为条例》
黄山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市制止餐饮浪费行为条例»

/- 原文
第三条　制止餐饮浪费工作坚持政府主导、行业自律、社会共治、公众参与的原则，系统推进制止餐饮浪费综合治理体系建设。
-/

/- 制止餐饮浪费工作的四项治理原则。工作坚持政府主导、行业自律、社会共治和公众参与，并系统推进综合治理体系建设。 -/
def followsGovernancePrinciples (government industry society participation : Bool) : Bool :=
  government && industry && society && participation

theorem noPublicParticipationFails (government industry society : Bool) :
    followsGovernancePrinciples government industry society false = false := by
  simp [followsGovernancePrinciples]

example : followsGovernancePrinciples true true true true = true := by decide
example : followsGovernancePrinciples true false true true = false := by decide

end LocalLaw.«安徽省».«黄山市».«黄山市制止餐饮浪费行为条例»
