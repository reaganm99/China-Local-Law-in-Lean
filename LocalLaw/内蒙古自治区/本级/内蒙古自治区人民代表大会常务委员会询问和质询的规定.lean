import Std

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2014-07-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会询问和质询的规定»

/- 原文
第十三条　质询案应当以书面形式提出，一事一案，并写明质询对象、质询的问题和内容。如果一件质询案质询的事项涉及两个或者两个以上的国家机关，可以对不同的国家机关分别提出，或者对承担主要职责的国家机关提出。
-/

/- 书面质询案的形式与记载事项。须书面提出，一事一案并写明对象、问题及内容 -/
def writtenInquiry (written : Bool) (matters : Nat) (target question content : Bool) : Prop :=
  written = true ∧ matters = 1 ∧ target = true ∧ question = true ∧ content = true

theorem writtenInquiryRequirements {written matters target question content}
    (h : writtenInquiry written matters target question content) :
    matters = 1 ∧ target = true ∧ question = true ∧ content = true :=
  h.2

example : writtenInquiry true 1 true true true := by unfold writtenInquiry; decide
example : ¬ writtenInquiry true 2 true true true := by unfold writtenInquiry; decide

/- 原文
第十九条　未在确定时间内答复质询案，或者对再答复仍不满意的，经常务委员会主任会议决定，可以依法启动其他监督方式。
-/

/- 依法启动其他监督方式的情形。未及时答复或对再答复仍不满意且经主任会议决定时可以依法启动 -/
def furtherOversight (lateReply dissatisfiedWithSecondReply directorMeetingDecides : Bool) : Prop :=
  (lateReply = true ∨ dissatisfiedWithSecondReply = true) ∧ directorMeetingDecides = true

theorem furtherOversightRequiresDecision {lateReply dissatisfiedWithSecondReply}
    (h : furtherOversight lateReply dissatisfiedWithSecondReply false) : False := by
  have decision : false = true := h.2
  contradiction

example : furtherOversight false true true := by unfold furtherOversight; decide
example : ¬ furtherOversight true true false := by unfold furtherOversight; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会常务委员会询问和质询的规定»
