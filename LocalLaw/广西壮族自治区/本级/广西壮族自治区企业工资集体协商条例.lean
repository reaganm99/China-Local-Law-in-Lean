import Std

/- 《广西壮族自治区企业工资集体协商条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区企业工资集体协商条例»

/- 原文
第十二条　协商双方可以书面聘请本企业以外的专业人员作为本方的协商代表，但聘请人数不得超过本方代表总数的三分之一。
-/

/- 书面聘请企业外专业人员的数量上限。聘请人数的三倍不得超过本方代表总数。 -/
def externalRepCap (total hired : Nat) : Prop := 3 * hired ≤ total

theorem externalCapForSix (hired : Nat) :
    externalRepCap 6 hired ↔ hired ≤ 2 := by
  unfold externalRepCap
  omega

example : externalRepCap 6 2 := by unfold externalRepCap; decide
example : ¬ externalRepCap 6 3 := by unfold externalRepCap; decide

/- 原文
第十九条　协商双方协商确定的劳动定额标准，应当是本企业相同岗位百分之九十以上的职工在法定工作时间内、正常劳动条件下能够完成的工作量。
-/

/- 同岗位职工完成劳动定额的比例。把可在法定工作时间和正常劳动条件下完成定额的人数作为分子。 -/
def quotaThreshold (total able : Nat) : Prop :=
  0 < total ∧ able ≤ total ∧ 9 * total ≤ 10 * able

theorem quotaForTen (able : Nat) :
    quotaThreshold 10 able ↔ 9 ≤ able ∧ able ≤ 10 := by
  unfold quotaThreshold
  omega

example : quotaThreshold 10 9 := by unfold quotaThreshold; decide
example : ¬ quotaThreshold 10 8 := by unfold quotaThreshold; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区企业工资集体协商条例»
