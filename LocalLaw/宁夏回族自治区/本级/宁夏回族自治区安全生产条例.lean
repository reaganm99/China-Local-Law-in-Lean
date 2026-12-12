import Std

/- 《宁夏回族自治区安全生产条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区安全生产条例»

/- 原文
第十七条　生产经营单位的全员安全生产责任制，应当明确从主要负责人到一线从业人员的安全生产责任，以及各部门、各岗位的责任人员、责任范围、责任内容和考核标准。
生产经营单位应当至少每年对全员安全生产责任制落实情况进行一次考核，考核结果作为从业人员职务调整、收入分配等的重要依据，并在本单位公示。
-/

/- 第二款的年度责任制考核。每年至少考核一次，结果须作为职务调整、收入分配等的重要依据并在本单位公示。 -/
def assessmentCompliant (yearlyCount : Nat) (usedAsBasis postedInternally : Bool) : Prop :=
  1 ≤ yearlyCount ∧ usedAsBasis = true ∧ postedInternally = true

theorem annual_assessment_conditions (yearlyCount : Nat) (usedAsBasis postedInternally : Bool)
    (countPositive : 0 < yearlyCount) (basis : usedAsBasis = true)
    (disclosed : postedInternally = true) :
    assessmentCompliant yearlyCount usedAsBasis postedInternally :=
  ⟨countPositive, basis, disclosed⟩

example : assessmentCompliant 1 true true := by unfold assessmentCompliant; decide
example : ¬ assessmentCompliant 0 true true := by unfold assessmentCompliant; decide
example : ¬ assessmentCompliant 2 true false := by unfold assessmentCompliant; decide

/- 原文
第十八条　生产经营单位的主要负责人应当定期主持召开安全生产例会，听取工作汇报，研究解决安全生产重大问题，每年向职工大会或者职工代表大会报告安全生产工作和个人履行安全生产管理职责的情况。
-/

/- 年度职工报告。主要负责人每年向职工大会或职工代表大会报告安全生产工作和个人履职情况。 -/
def annualReportCompliant (workersMeeting delegatesMeeting reportsWork reportsOwnDuties : Bool) : Bool :=
  (workersMeeting || delegatesMeeting) && (reportsWork && reportsOwnDuties)

theorem annual_report_conditions (workersMeeting delegatesMeeting reportsWork reportsOwnDuties : Bool) :
    annualReportCompliant workersMeeting delegatesMeeting reportsWork reportsOwnDuties = true ↔
      (workersMeeting = true ∨ delegatesMeeting = true) ∧
        reportsWork = true ∧ reportsOwnDuties = true := by
  simp [annualReportCompliant, Bool.and_eq_true, Bool.or_eq_true]

example : annualReportCompliant false true true true = true := by decide
example : annualReportCompliant true false true false = false := by decide
example : annualReportCompliant false false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区安全生产条例»
