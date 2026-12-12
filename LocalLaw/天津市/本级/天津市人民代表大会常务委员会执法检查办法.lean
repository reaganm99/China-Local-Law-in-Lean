import Std

/- 《天津市人民代表大会常务委员会执法检查办法》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
-/

namespace LocalLaw.«天津市».«天津市人民代表大会常务委员会执法检查办法»

/- 原文
第二十六条　市人大常委会分组会议审议执法检查报告时，法律、法规或者相关法律制度实施主管机关应当派人到会，听取意见，回答询问。
市人大常委会全体会议、联组会议审议执法检查报告时，法律、法规或者相关法律制度实施主管机关的负责人应当到会听取意见，回答询问。
-/

/- 市人大常委会审议执法检查报告时实施主管机关的到会要求。分组会议要求派人到会。全体会议和联组会议要求负责人到会。到会人员均须听取意见并回答询问。 -/
inductive ReviewMeeting where
  | group | plenary | joint

inductive Attendee where
  | absent | delegate | head

def attendanceMeetsArticle26 (meeting : ReviewMeeting) (attendee : Attendee)
    (heardComments answeredQuestions : Bool) : Bool :=
  let acceptedRole :=
    match meeting, attendee with
    | _, .head => true
    | .group, .delegate => true
    | _, _ => false
  acceptedRole && heardComments && answeredQuestions

theorem delegateSufficesOnlyForGroup :
    attendanceMeetsArticle26 .group .delegate true true = true ∧
    attendanceMeetsArticle26 .plenary .delegate true true = false ∧
    attendanceMeetsArticle26 .joint .delegate true true = false := by decide

example : attendanceMeetsArticle26 .joint .head true true = true := by decide
example : attendanceMeetsArticle26 .group .delegate true false = false := by decide

end LocalLaw.«天津市».«天津市人民代表大会常务委员会执法检查办法»
