import Std

/- 《辽宁省乡镇人民代表大会工作条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-03-25
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省乡镇人民代表大会工作条例»

/- 原文
第二十一条　乡、镇人民代表大会主席团对本级人民代表大会负责并报告工作。
-/

/- 乡镇人大主席团责任。主席团须同时对本级人大负责并向其报告工作 -/
def fulfillsPresidiumDuties (accountableToAssembly reportsToAssembly : Bool) : Bool :=
  accountableToAssembly && reportsToAssembly

theorem reportingAloneInsufficient (reports : Bool) :
    fulfillsPresidiumDuties false reports = false := by
  cases reports <;> decide

example : fulfillsPresidiumDuties true true = true := by decide
example : fulfillsPresidiumDuties true false = false := by decide

/- 原文
第三十二条　乡、镇人民代表大会的会议经费及本级人民代表大会代表在履行代表职责时的各项活动经费，由本级财政开支。
-/

/- 乡镇人大经费。人大会议经费和本级代表履职活动经费由本级财政开支 -/
inductive Expense where
  | assemblyMeeting
  | representativeActivity (sameLevel officialDuty : Bool)
  | other

def paidBySameLevelTreasury : Expense → Bool
  | .assemblyMeeting => true
  | .representativeActivity sameLevel officialDuty => sameLevel && officialDuty
  | .other => false

theorem officialActivityLocallyFunded (sameLevel : Bool) :
    paidBySameLevelTreasury (.representativeActivity sameLevel true) = sameLevel := by
  cases sameLevel <;> decide

example : paidBySameLevelTreasury .assemblyMeeting = true := by decide
example : paidBySameLevelTreasury (.representativeActivity true false) = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省乡镇人民代表大会工作条例»
