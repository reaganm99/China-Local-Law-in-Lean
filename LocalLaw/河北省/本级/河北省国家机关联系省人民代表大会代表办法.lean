import Std

/- 《河北省国家机关联系省人民代表大会代表办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fc23dc3d1e
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
-/

namespace LocalLaw.«河北省».«本级».«河北省国家机关联系省人民代表大会代表办法»

/- 原文
第二十九条　省人民政府、省高级人民法院、省人民检察院应当就人民群众普遍关心的某些重点、难点或者热点问题向有关代表通报情况；也可以就某项重要工作召开代表座谈会，直接听取代表的建议、批评和意见。
-/

/- 群众关心问题的情况通报。省人民政府、省高级人民法院、省人民检察院应当就群众普遍关心的某些重点、难点或热点问题向有关代表通报情况 -/
def selectedIssueBriefingRequired
    (widelyConcerned keyIssue difficultIssue topicalIssue : Bool) : Bool :=
  widelyConcerned && (keyIssue || difficultIssue || topicalIssue)

theorem selectedPublicIssueTriggersBriefing
    (widelyConcerned keyIssue difficultIssue topicalIssue : Bool) :
    selectedIssueBriefingRequired widelyConcerned keyIssue difficultIssue topicalIssue = true ↔
      widelyConcerned = true ∧ (keyIssue = true ∨ difficultIssue = true ∨ topicalIssue = true) := by
  cases widelyConcerned <;> cases keyIssue <;> cases difficultIssue <;> cases topicalIssue <;> decide

example : selectedIssueBriefingRequired true false true false = true := rfl
example : selectedIssueBriefingRequired true false false false = false := rfl
example : selectedIssueBriefingRequired false true false false = false := rfl

/- 原文
第三十条　省人民政府、省高级人民法院、省人民检察院应当认真接待省人大常委会统一安排的代表视察、调查、检查和评议，接受代表对各方面工作的监督。参加上述活动的代表提出约见省级或者下级国家机关负责人时，被约见的国家机关负责人或者由他委托的负责人员应当向代表说明有关情况，听取代表的建议、批评和意见。
-/

/- 代表约见后的说明和听取意见。参加省人大常委会统一安排的视察、调查、检查或评议的代表提出约见省级或下级国家机关负责人时，被约见负责人或其委托的负责人员应说明情况并听取建议、批评和意见 -/
def explanationAndListeningRequired
    (uniformlyArranged representativeParticipated requestedQualifyingMeeting : Bool) : Bool :=
  uniformlyArranged && representativeParticipated && requestedQualifyingMeeting

theorem meetingRequestTriggersExplanationAndListening
    (uniformlyArranged representativeParticipated requestedQualifyingMeeting : Bool) :
    explanationAndListeningRequired uniformlyArranged representativeParticipated
      requestedQualifyingMeeting = true ↔
      uniformlyArranged = true ∧ representativeParticipated = true ∧
        requestedQualifyingMeeting = true := by
  cases uniformlyArranged <;> cases representativeParticipated <;>
    cases requestedQualifyingMeeting <;> decide

example : explanationAndListeningRequired true true true = true := rfl
example : explanationAndListeningRequired true false true = false := rfl
example : explanationAndListeningRequired true true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省国家机关联系省人民代表大会代表办法»
