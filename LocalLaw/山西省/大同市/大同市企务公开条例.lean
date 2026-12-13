import Std

/- 《大同市企务公开条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
-/

namespace LocalLaw.«山西省».«大同市».«大同市企务公开条例»

/- 原文
第八条　企务公开的主要形式是职工代表大会。企业每年至少向职工大会或者职工代表大会公开企务一次。企业工会或者三分之一以上职工代表有权提出属于公开事项的提案，由职工大会或者职工代表大会讨论决定。
遇有重大事项需要公开，经企业法定代表人、企业工会或者三分之一以上职工代表提议，应当召开临时职工大会或者职工代表大会予以公开。
法律、法规规定需要经职工大会或者职工代表大会审议、通过、决定的事项，应当事前予以公开，依法由职工大会或者职工代表大会审议、通过、决定。
-/

/- 前两款。企业每年至少向职工大会或职工代表大会公开一次，重大事项须公开且经任一列明主体提议的，应召开临时会议 -/
def annualMeetingDisclosureMet (staffMeetingCount delegateMeetingCount : Nat) : Bool :=
  decide (1 ≤ staffMeetingCount + delegateMeetingCount)

def specialMeetingRequired (majorDisclosureNeeded legalRepresentativeProposes
    unionProposes : Bool) (supportingDelegates totalDelegates : Nat) : Bool :=
  majorDisclosureNeeded &&
    (legalRepresentativeProposes || unionProposes ||
      decide (0 < totalDelegates ∧ 3 * supportingDelegates ≥ totalDelegates))

theorem oneThirdTriggersSpecialMeeting (n : Nat) (positive : 0 < n) :
    specialMeetingRequired true false false n (3 * n) = true := by
  simp [specialMeetingRequired, positive]

example : specialMeetingRequired true false false 2 7 = false := by decide
example : specialMeetingRequired true false true 0 9 = true := by decide
example : specialMeetingRequired false true true 3 9 = false := by decide
example : annualMeetingDisclosureMet 0 1 = true := by decide
example : annualMeetingDisclosureMet 0 0 = false := by decide

/- 原文
第十二条　任何组织和个人对违反本条例的行为有权举报和控告，市、县（区）人民政府及其有关行政部门接到举报、控告，应当依法及时进行调查、核实、处理。
-/

/- 主管机关接收举报或控告。市、县（区）政府及其有关行政部门接到违反本条例行为的举报或控告时，应依法及时调查、核实并处理 -/
def timelyInvestigationVerificationAndHandlingRequired
    (competentRecipient receivedReport receivedAccusation : Bool) : Bool :=
  competentRecipient && (receivedReport || receivedAccusation)

theorem eitherSubmissionTriggersResponse :
    timelyInvestigationVerificationAndHandlingRequired true true false = true ∧
    timelyInvestigationVerificationAndHandlingRequired true false true = true := by
  decide

example : timelyInvestigationVerificationAndHandlingRequired true true true = true := by decide
example : timelyInvestigationVerificationAndHandlingRequired true false false = false := by decide
example : timelyInvestigationVerificationAndHandlingRequired false true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市企务公开条例»
