import Std

/- 《通化市人民代表大会议事规则》
通化市人民代表大会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人民代表大会议事规则»

/- 原文
第三十四条　全市国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
-/

/- 计划和预算的部分调整。经市人大批准的计划或预算在执行中必须作部分调整时，由市政府提请市人大常委会审查和批准。 -/
def requiresStandingCommitteeReview (approved inExecution necessaryPartialAdjustment : Bool) : Bool :=
  approved && inExecution && necessaryPartialAdjustment

theorem approvedAdjustmentRequiresSubmission (approved : Bool) :
    requiresStandingCommitteeReview approved true true = approved := by
  cases approved <;> rfl

example : requiresStandingCommitteeReview true true true = true := rfl
example : requiresStandingCommitteeReview true true false = false := rfl

end LocalLaw.«吉林省».«通化市».«通化市人民代表大会议事规则»
