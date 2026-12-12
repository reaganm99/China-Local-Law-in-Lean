import Std

/- 《河北省保护公民举报权利条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fe866c3fb1
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
-/

namespace LocalLaw.«河北省».«本级».«河北省保护公民举报权利条例»

/- 原文
第六条　公民行使举报权利，应当坚持实事求是的原则。
对利用举报捏造事实诬告陷害他人的，受理举报机关或有关单位应依照有关规定严肃处理；构成犯罪的，由司法机关依法追究刑事责任。
由于对事实了解不全面而发生误告、错告等举报失实的，不适用前款规定。
-/

/- 举报失实的区分。区分捏造事实诬告陷害与因了解不全面发生的误告错告；后者不适用前款规定。 -/
inductive Article6ReportFinding where
  | fabricatedToFrame
  | mistakenDueToIncompleteKnowledge
  | other
  deriving DecidableEq

def article6RequiresHandling (finding : Article6ReportFinding) : Bool :=
  decide (finding = .fabricatedToFrame)

theorem limited_knowledge_error_excluded :
    article6RequiresHandling .mistakenDueToIncompleteKnowledge = false := by decide

example : article6RequiresHandling .fabricatedToFrame = true := by decide
example : article6RequiresHandling .other = false := by decide

/- 原文
第八条　受理举报机关对受理的举报案件，应当在六个月内将调查情况或处理结果答复举报人。
举报人对受理举报机关处理结果有异议的，可向受理举报机关或其上级机关陈述意见，受理机关应当在一个月内将受理情况告知举报人。
-/

/- 举报案件答复及异议告知。已受理举报案件须在六个月内答复调查情况或处理结果；受理机关对异议须在一个月内告知受理情况。 -/
def article8ReplyOK (reportAccepted inquiryReplied outcomeReplied : Bool)
    (months : Nat) : Bool :=
  !reportAccepted || ((inquiryReplied || outcomeReplied) && decide (months ≤ 6))

def article8NoticeOK (objectionReceived noticeSent : Bool) (months : Nat) : Bool :=
  !objectionReceived || (noticeSent && decide (months ≤ 1))

theorem late_objection_notice_despite_timely_reply :
    article8ReplyOK true true false 6 = true ∧
      article8NoticeOK true true 2 = false := by decide

example : article8ReplyOK true false true 6 = true := by decide
example : article8ReplyOK true true false 7 = false := by decide
example : article8NoticeOK true true 1 = true := by decide
example : article8NoticeOK true false 0 = false := by decide

end LocalLaw.«河北省».«本级».«河北省保护公民举报权利条例»
