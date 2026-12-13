import Std

/- 《哈尔滨市城市绿化条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市绿化条例»

/- 原文
第五十一条　经批准砍伐树木的，每伐一株，应当补栽五株以上同类型树木，第五十条第三款第四项的情形，申请人还应当向树木保护管理责任人缴纳树木赔偿费。
-/

/- 批准砍伐后的补栽与赔偿。每株获准砍伐的树木至少补栽五株同类型树木。属于第五十条第三款第四项的，另向树木保护管理责任人缴纳赔偿费。 -/
def fellingCompliance (felled replantedSameType : Nat)
    (approved coveredCase paidResponsibleParty : Prop) : Prop :=
  approved → (5 * felled ≤ replantedSameType ∧ (coveredCase → paidResponsibleParty))

theorem coveredFellingRequiresBoth (felled replantedSameType : Nat)
    (approved coveredCase paidResponsibleParty : Prop)
    (h : fellingCompliance felled replantedSameType approved coveredCase paidResponsibleParty)
    (ha : approved) (hc : coveredCase) :
    5 * felled ≤ replantedSameType ∧ paidResponsibleParty :=
  ⟨(h ha).1, (h ha).2 hc⟩

example : fellingCompliance 2 10 True False False := fun _ => ⟨by decide, False.elim⟩
example : ¬ fellingCompliance 2 9 True False True := by
  intro h
  exact (by decide : ¬ 5 * 2 ≤ 9) (h trivial).1
example : ¬ fellingCompliance 2 10 True True False := fun h => (h trivial).2 trivial

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市绿化条例»
