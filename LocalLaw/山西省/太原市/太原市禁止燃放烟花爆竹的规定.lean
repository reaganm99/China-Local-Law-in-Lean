import Std

/- 《太原市禁止燃放烟花爆竹的规定》
太原市人民代表大会常务委员会 · 施行日 1994-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
-/

namespace LocalLaw.«山西省».«太原市».«太原市禁止燃放烟花爆竹的规定»

/- 原文
第八条　无行为能力人违反本规定，限制行为能力人违反本规定本人没有经济收入的，损害赔偿责任由其监护人承担。
-/

/- 监护人的损害赔偿责任。违法者无行为能力，或者违法者为限制行为能力人且本人没有经济收入，触发本条的监护人赔偿规则 -/
inductive Capacity
  | none | limited | full
  deriving DecidableEq

def guardianCompensation (violation : Bool) (capacity : Capacity)
    (hasIncome : Bool) : Prop :=
  violation = true ∧
    (capacity = .none ∨ (capacity = .limited ∧ hasIncome = false))

theorem limitedWithIncome_notGuardianCompensation (violation : Bool) :
    ¬ guardianCompensation violation .limited true := by
  simp [guardianCompensation]

example : guardianCompensation true .none true := by
  unfold guardianCompensation
  decide

example : guardianCompensation true .limited false := by
  unfold guardianCompensation
  decide

example : ¬ guardianCompensation false .none false := by
  unfold guardianCompensation
  decide

/- 原文
第十条　对违反本规定燃放、销售、运入烟花爆竹的行为，单位和公民均可以劝阻、举报；举报有功的，由人民政府给予表彰或奖励。
-/

/- 有功举报的表彰或奖励。人民政府应当对举报有功者给予表彰或者奖励 -/
def reportRecognition (meritorious commendation reward : Bool) : Prop :=
  meritorious = true → commendation = true ∨ reward = true

theorem reportRecognition_iff (commendation reward : Bool) :
    reportRecognition true commendation reward ↔
      (commendation || reward) = true := by
  unfold reportRecognition
  cases commendation <;> cases reward <;> decide

example : reportRecognition true true false := by
  unfold reportRecognition
  decide

example : reportRecognition true false true := by
  unfold reportRecognition
  decide

example : ¬ reportRecognition true false false := by
  unfold reportRecognition
  decide

end LocalLaw.«山西省».«太原市».«太原市禁止燃放烟花爆竹的规定»
