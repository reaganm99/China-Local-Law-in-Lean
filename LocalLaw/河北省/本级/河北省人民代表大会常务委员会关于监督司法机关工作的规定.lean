import Std

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
河北省人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-05-30
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于监督司法机关工作的规定»

/- 原文
第八条　常务委员会对司法机关专项工作报告的审议意见，交由司法机关研究处理。有关司法机关应当按照审议意见的要求，在规定时间内向常务委员会提出研究处理情况的报告。
-/

/- 司法机关报送研究处理情况。对已经交付的专项工作报告审议意见，报告应报送常务委员会，符合审议意见要求，并在规定时间内提出。 -/
def reviewReportRequirementsMet
    (opinionReferred contentMeetsOpinion sentToCommittee : Bool)
    (reportDay deadline : Nat) : Bool :=
  !opinionReferred || (contentMeetsOpinion && sentToCommittee && decide (reportDay ≤ deadline))

theorem reviewReportDeadlineApplies (reportDay deadline : Nat) :
    reviewReportRequirementsMet true true true reportDay deadline =
      decide (reportDay ≤ deadline) := rfl

example : reviewReportRequirementsMet true true true 12 12 = true := by decide
example : reviewReportRequirementsMet true true true 13 12 = false := by decide
example : reviewReportRequirementsMet true false true 11 12 = false := by decide

/- 原文
第九条　常务委员会认为必要时，可以对司法机关专项工作报告作出决议。司法机关应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
-/

/- 执行专项工作报告决议的情况报告。仅建模决议作出后的报告要求。司法机关须在决议规定期限内向常务委员会报告执行情况。 -/
def resolutionReportRequirementsMet
    (resolutionIssued reportsImplementation sentToCommittee : Bool)
    (reportDay deadline : Nat) : Bool :=
  !resolutionIssued ||
    (reportsImplementation && sentToCommittee && decide (reportDay ≤ deadline))

theorem timelyResolutionReportNeedsContentAndRecipient
    (reportsImplementation sentToCommittee : Bool) (reportDay deadline : Nat)
    (timely : reportDay ≤ deadline) :
    resolutionReportRequirementsMet true reportsImplementation sentToCommittee reportDay deadline =
      (reportsImplementation && sentToCommittee) := by
  simp [resolutionReportRequirementsMet, timely]

example : resolutionReportRequirementsMet true true true 5 6 = true := by decide
example : resolutionReportRequirementsMet true true false 5 6 = false := by decide
example : resolutionReportRequirementsMet true true true 7 6 = false := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于监督司法机关工作的规定»
