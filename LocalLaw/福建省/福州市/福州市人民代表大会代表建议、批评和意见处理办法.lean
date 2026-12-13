import Std

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612807e70949c9
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
-/

namespace LocalLaw.«福建省».«福州市».«福州市人民代表大会代表建议、批评和意见处理办法»

/- 原文
第二条　 
本办法所称的代表建议、批评和意见，是指代表向市人民代表大会及其常务委员会提出的对本市各方面工作的建议、批评和意见。
-/

/- 代表建议、批评和意见的定义。定义要求由代表向市人大或其常委会提出并涉及本市工作 -/
def qualifiesAsRepresentativeSubmission
    (representative statutoryRecipient concernsMunicipalWork : Bool) : Bool :=
  representative && statutoryRecipient && concernsMunicipalWork

theorem submissionRequiresRepresentative (recipient municipalWork : Bool) :
    qualifiesAsRepresentativeSubmission false recipient municipalWork = false := rfl

example : qualifiesAsRepresentativeSubmission true true true = true := rfl
example : qualifiesAsRepresentativeSubmission true true false = false := rfl

/- 原文
第三条　 
代表在市人民代表大会会议期间和闭会期间分别向市人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见，是执行代表职务，参加管理国家事务、管理经济和文化事业、管理社会事务的一项重要工作。
-/

/- 按会议状态确定接收机关。会议期间向市人大提出，闭会期间向市人大常委会提出 -/
inductive SubmissionRecipient where
  | congress | standingCommittee
  deriving DecidableEq

def representativeDutyRecipient (congressInSession : Bool) : SubmissionRecipient :=
  if congressInSession then .congress else .standingCommittee

theorem recessRoutesToStandingCommittee :
    representativeDutyRecipient false = .standingCommittee := rfl

example : representativeDutyRecipient true = .congress := rfl
example : representativeDutyRecipient true ≠ .standingCommittee := by decide

/- 原文
第四条　 
办理代表建议、批评和意见并负责答复，是市人大常委会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的法定职责。
-/

/- 承办答复职责。对属于本条规定的承办机关、组织，法定职责包括办理和答复 -/
def fulfillsHandlingAndReplyDuty (handled replied : Bool) : Bool :=
  handled && replied

theorem handlingAloneDoesNotFulfillDuty : fulfillsHandlingAndReplyDuty true false = false := rfl

example : fulfillsHandlingAndReplyDuty true true = true := rfl
example : fulfillsHandlingAndReplyDuty false true = false := rfl

/- 原文
第六条　 
代表主要围绕本市改革发展稳定的大局，政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，对市人民代表大会及其常务委员会、市人民政府及其部门、市中级人民法院、市人民检察院和其他机关、组织的各方面工作提出建议、批评和意见。
-/

/- 提出建议的主要议题。重点包括本市改革发展稳定、各领域重大问题和群众普遍关心的问题 -/
def principalSubmissionTopic
    (reformDevelopmentStability majorPublicAffair widespreadPublicConcern : Bool) : Bool :=
  reformDevelopmentStability || majorPublicAffair || widespreadPublicConcern

theorem publicConcernSufficesAsPrincipalTopic (reform major : Bool) :
    principalSubmissionTopic reform major true = true := by
  simp [principalSubmissionTopic]

example : principalSubmissionTopic false true false = true := rfl
example : principalSubmissionTopic false false false = false := rfl

/- 原文
第三十条　代表有权了解承办单位办理代表建议、批评和意见的情况，经市人大常委会安排，可以持代表证对承办单位办理代表建议、批评和意见的情况进行视察。
-/

/- 代表持证视察程序。代表经市人大常委会安排可以持代表证视察承办情况 -/
def mayInspectHandling (isRepresentative committeeArranged hasCredential : Bool) : Bool :=
  isRepresentative && committeeArranged && hasCredential

theorem identificationDoesNotReplaceArrangement :
    mayInspectHandling true false true = false := rfl

example : mayInspectHandling true true true = true := rfl
example : mayInspectHandling true true false = false := rfl

end LocalLaw.«福建省».«福州市».«福州市人民代表大会代表建议、批评和意见处理办法»
