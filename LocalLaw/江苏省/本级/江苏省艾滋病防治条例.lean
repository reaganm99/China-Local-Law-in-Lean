import Std

/- 《江苏省艾滋病防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2004-08-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
-/

namespace LocalLaw.«江苏省».«本级».«江苏省艾滋病防治条例»

/- 原文
第七条　对在艾滋病防治工作中作出突出贡献的单位、个人，地方各级人民政府以及卫生行政部门应当给予表彰和奖励。
-/

/- 突出贡献表彰奖励。地方各级人民政府及卫生行政部门应对作出突出贡献的单位和个人给予表彰和奖励。 -/
def contributionAwardFulfilled (outstanding recognized rewarded : Bool) : Prop :=
  outstanding = true → recognized = true ∧ rewarded = true

theorem recognition_alone_insufficient : ¬ contributionAwardFulfilled true true false := by
  intro fulfilled
  exact Bool.noConfusion ((fulfilled rfl).2)

example : contributionAwardFulfilled true true true := by
  unfold contributionAwardFulfilled
  decide
example : ¬ contributionAwardFulfilled true false true := by
  unfold contributionAwardFulfilled
  decide

/- 原文
第二十八条　任何单位和个人不得歧视艾滋病病人及病毒感染者及其亲属；不得侵犯其依法享有的获得医疗服务、劳动就业、学习和参加社会活动等合法权利。
-/

/- 劳动就业权益。任何单位和个人不得歧视所列当事人及其亲属，也不得侵犯其依法享有的劳动就业权利。 -/
def employmentProtectionSatisfied
    (protectedPerson discriminated employmentInfringed : Bool) : Prop :=
  protectedPerson = true → discriminated = false ∧ employmentInfringed = false

theorem employment_infringement_violates (discriminated : Bool) :
    ¬ employmentProtectionSatisfied true discriminated true := by
  intro satisfied
  exact Bool.noConfusion ((satisfied rfl).2)

example : employmentProtectionSatisfied true false false := by
  unfold employmentProtectionSatisfied
  decide
example : ¬ employmentProtectionSatisfied true true false := by
  unfold employmentProtectionSatisfied
  decide

end LocalLaw.«江苏省».«本级».«江苏省艾滋病防治条例»
