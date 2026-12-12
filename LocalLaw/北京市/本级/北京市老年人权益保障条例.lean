import Std

/-
《北京市老年人权益保障条例》 · 1995年9月22日通过，1996年1月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
-/

namespace LocalLaw.«北京市».«老年人权益保障»

/- 原文
第十二条 赡养人对患病的老年人有提供医疗费用和护理的义务。
-/

-- 适用于患病老年人与负有赡养义务的人。
@[reducible]
def illnessCareMeetsArticle (medicalExpenses nursing : Bool) : Prop :=
  medicalExpenses = true ∧ nursing = true

theorem illnessCareRequiresBoth {medicalExpenses nursing : Bool}
    (h : illnessCareMeetsArticle medicalExpenses nursing) :
    nursing = true ∧ medicalExpenses = true :=
  ⟨h.2, h.1⟩

example : illnessCareMeetsArticle true true := by decide
example : ¬ illnessCareMeetsArticle true false := by decide
example : ¬ illnessCareMeetsArticle false true := by decide

/- 原文
第十六条
老年人的财产依法由老年人自主支配，子女或者其他亲属不得向老年人强行索取。
-/

-- 仅建模第二分句的禁止。
@[reducible]
def demandProhibited (childOrOtherRelative forcibleDemand : Bool) : Prop :=
  childOrOtherRelative = true ∧ forcibleDemand = true

theorem forcibleDemandByRelativeIsProhibited (childOrOtherRelative : Bool) :
    demandProhibited childOrOtherRelative true ↔ childOrOtherRelative = true := by
  simp [demandProhibited]

example : demandProhibited true true := by decide
example : ¬ demandProhibited true false := by decide
example : ¬ demandProhibited false true := by decide

end LocalLaw.«北京市».«老年人权益保障»
