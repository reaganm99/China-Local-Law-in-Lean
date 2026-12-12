import Std

/- 《广西壮族自治区安全生产条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区安全生产条例»

/- 原文
第十七条　生产经营单位主要负责人应当依法履行职责，定期研究安全生产工作，组织全面检查，并向职工大会或者职工代表大会报告安全生产情况。
依法不需要建立职工大会或者职工代表大会的企业、个体工商户等生产经营单位，应当每年至少向从业人员通报一次安全生产工作情况。
-/

/- 生产经营单位安全生产情况的报告或通报。依法应建立职工大会或职工代表大会的单位向职工大会或者职工代表大会报告。依法无须建立的单位每年至少向从业人员通报一次。 -/
def safetyReportingSatisfied (meetingRequired reportToMeeting : Bool) (annualNotices : Nat) : Prop :=
  if meetingRequired then reportToMeeting = true else 1 ≤ annualNotices
theorem oneAnnualNoticeSufficesForExemptUnit :
    safetyReportingSatisfied false false 1 := by
  unfold safetyReportingSatisfied
  decide
example : safetyReportingSatisfied true true 0 := by
  unfold safetyReportingSatisfied
  decide
example : ¬ safetyReportingSatisfied true false 2 := by
  unfold safetyReportingSatisfied
  decide
example : ¬ safetyReportingSatisfied false true 0 := by
  unfold safetyReportingSatisfied
  decide

/- 原文
第五十五条　设区的市、县级人民政府和负有安全生产监督管理职责的部门接到生产安全事故报告后，应当立即按照国家和自治区有关规定上报事故情况。
设区的市、县级人民政府应当在接到生产安全事故报告后三十分钟内直报自治区人民政府应急管理部门；属于较大以上等级事故的，还应当在一小时内书面报告。
-/

/- 设区的市、县级人民政府接报后的直报和书面报告时限。接报后三十分钟内直报自治区人民政府应急管理部门；较大以上等级事故另须一小时内书面报告。分钟数从接报时起计。 -/
def accidentFollowupTimely (majorOrAbove : Bool) (directMinutes : Nat)
    (writtenMinutes : Option Nat) : Prop :=
  directMinutes ≤ 30 ∧
    (if majorOrAbove then
      match writtenMinutes with
      | some minutes => minutes ≤ 60
      | none => False
    else True)
theorem bothAccidentReportingDeadlinesAreInclusive :
    accidentFollowupTimely true 30 (some 60) := by
  unfold accidentFollowupTimely
  decide
example : accidentFollowupTimely false 30 none := by
  unfold accidentFollowupTimely
  decide
example : ¬ accidentFollowupTimely true 30 none := by
  unfold accidentFollowupTimely
  decide
example : ¬ accidentFollowupTimely false 31 none := by
  unfold accidentFollowupTimely
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区安全生产条例»
