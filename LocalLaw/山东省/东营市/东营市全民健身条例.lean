import Std

/- 《东营市全民健身条例》
东营市人民代表大会常务委员会 · 索引公布日 2025-11-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
-/

namespace LocalLaw.«山东省».«东营市».«东营市全民健身条例»

/- 原文
第四十八条　市、县（区）人民政府每届任期内至少向本级人民代表大会或者其常务委员会报告一次全民健身工作。
-/

/- 市及县（区）政府的全民健身工作报告。每届任期内至少向本级人民代表大会或其常务委员会报告一次全民健身工作 -/
def meetsFitnessReportingDuty (reportsToSameLevelCongress reportsToItsStandingCommittee : Nat) : Bool :=
  decide (1 ≤ reportsToSameLevelCongress + reportsToItsStandingCommittee)

theorem eitherSameLevelRecipientSuffices :
    meetsFitnessReportingDuty 1 0 = true ∧ meetsFitnessReportingDuty 0 1 = true := by decide

example : meetsFitnessReportingDuty 0 0 = false := by decide
example : meetsFitnessReportingDuty 0 1 = true := by decide
example : meetsFitnessReportingDuty 2 3 = true := by decide

end LocalLaw.«山东省».«东营市».«东营市全民健身条例»
