import Std

/- 《玉林市绩效管理条例》
玉林市人民代表大会常务委员会 · 索引公布日 2023-10-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市绩效管理条例»

/- 原文
第二十九条　对年度绩效考评结果为不合格等次的绩效责任单位，取消当年年度评优评先资格。
-/

/- 限绩效责任单位因年度绩效考评不合格被取消当年年度评优评先资格。。绩效责任单位的年度绩效考评不合格，且资格所属年度等于考评年度时，触发本条所定取消。 -/
def cancelsAnnualAwardEligibility
    (responsibleUnit failedEvaluation : Bool) (evaluationYear awardYear : Nat) : Bool :=
  responsibleUnit && failedEvaluation && (evaluationYear == awardYear)

theorem failedEvaluationCancelsSameYear (year : Nat) :
    cancelsAnnualAwardEligibility true true year year = true := by
  simp [cancelsAnnualAwardEligibility]

example : cancelsAnnualAwardEligibility true true 2024 2024 = true := by decide
example : cancelsAnnualAwardEligibility true true 2024 2025 = false := by decide
example : cancelsAnnualAwardEligibility true false 2024 2024 = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市绩效管理条例»
