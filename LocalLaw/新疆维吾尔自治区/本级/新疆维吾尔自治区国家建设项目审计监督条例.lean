import Std

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2020-09-19
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区国家建设项目审计监督条例»

/- 原文
第八条　国家建设项目主管部门和建设单位可以委托具有法定资质的社会中介机构对国家建设项目进行审计，主管部门、建设单位应当将审计结果报送审计机关。
审计机关依法对社会中介机构的审计质量进行监督。
-/

/- 主管部门或建设单位委托社会中介机构审计国家建设项目。委托应选择具有法定资质的机构，并将审计结果报送审计机关。 -/
def commissionedAuditComplies (qualified reported : Bool) : Bool :=
  qualified && reported

theorem commissionedAuditRequiresQualificationAndReport (qualified reported : Bool) :
    commissionedAuditComplies qualified reported = true ↔
      qualified = true ∧ reported = true := by
  cases qualified <;> cases reported <;> decide

example : commissionedAuditComplies true true = true := by decide
example : commissionedAuditComplies true false = false := by decide
example : commissionedAuditComplies false true = false := by decide

/- 原文
第十三条　国家建设项目建设单位应当在项目竣工后的3个月内，按有关规定编报竣工决算，并提请审计机关进行竣工决算审计。
审计机关接到建设单位提请竣工决算审计的申请后，应当在3个月内完成竣工决算审计。对建设周期较长、投资数额较大的国家重大建设项目，或因特殊情况不能在规定的时间内完成竣工决算审计的，经审计机关负责人批准，可以适当延长审计时间，但延长的时间最长不得超过三个月。
-/

/- 竣工决算编报、审计申请及接件后完成审计的期限。建设单位应在竣工后三个月内编报决算并提请审计。审计机关收到申请后三个月内完成审计。建设周期较长且投资数额较大的国家重大建设项目，或因特殊情况不能按期完成的，经负责人批准可延期，延长最多三个月。 -/
def submissionInTime (reportMonth requestMonth : Nat) : Bool :=
  decide (reportMonth ≤ 3 ∧ requestMonth ≤ 3)

def completionInTime (elapsed extension : Nat)
    (major longCycle largeInvestment specialPreventsCompletion approved : Bool) : Bool :=
  decide (elapsed ≤ 3) ||
    ((major && longCycle && largeInvestment || specialPreventsCompletion) && approved &&
      decide (extension ≤ 3 ∧ elapsed ≤ 3 + extension))

theorem completionExceededSixMonths (elapsed extension : Nat)
    (major longCycle largeInvestment specialPreventsCompletion approved : Bool)
    (tooLate : elapsed > 6) :
    completionInTime elapsed extension major longCycle largeInvestment
      specialPreventsCompletion approved = false := by
  have ordinaryLate : ¬ elapsed ≤ 3 := by omega
  have extendedLate : ¬ (extension ≤ 3 ∧ elapsed ≤ 3 + extension) := by omega
  simp [completionInTime, ordinaryLate, extendedLate]

example : submissionInTime 3 3 = true := by decide
example : submissionInTime 3 4 = false := by decide
example : completionInTime 6 3 true true true false true = true := by decide
example : completionInTime 4 1 true true false false true = false := by decide
example : completionInTime 4 1 false false false true false = false := by decide
example : completionInTime 7 4 false false false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区国家建设项目审计监督条例»
