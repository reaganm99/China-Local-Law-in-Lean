import Std

/- 《上海市人民建议征集若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2021-06-23，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
-/

namespace LocalLaw.«上海市».«上海市人民建议征集若干规定»

/- 原文
第八条　本市各级国家机关采取主动征求、收集和日常接收等方式，征集人民建议。
本市各级国家机关制定地方性法规、政府规章、规范性文件和作出重大决策，涉及社会公共利益和重大民生问题的，以及就人民群众反映集中的问题等主动征求、收集人民建议的，可以根据需要开展专项征集，并逐步实施目录管理。
专项征集的议题及相关情况说明、建议提交的途径和方式、征集期限应当向社会公开，相关信息同时在人民建议征集信息系统上发布。
-/

/- 专项征集的信息公开。专项征集须向社会公开议题及说明、建议提交途径和方式、征集期限，并同时在人民建议征集信息系统发布相关信息。 -/
def specialCollectionPublicationMet
    (topicAndExplanationPublic submissionChannelsAndMethodsPublic deadlinePublic
      simultaneouslyPublishedInSystem : Bool) : Bool :=
  topicAndExplanationPublic && submissionChannelsAndMethodsPublic &&
    deadlinePublic && simultaneouslyPublishedInSystem

theorem specialCollectionRequiresSystemPublication
    (topicAndExplanationPublic submissionChannelsAndMethodsPublic deadlinePublic : Bool) :
    specialCollectionPublicationMet topicAndExplanationPublic
      submissionChannelsAndMethodsPublic deadlinePublic false = false := by
  simp [specialCollectionPublicationMet]

example : specialCollectionPublicationMet true true true true = true := by decide
example : specialCollectionPublicationMet true true false true = false := by decide
example : specialCollectionPublicationMet true true true false = false := by decide

/- 原文
第十一条　本市各级国家机关应当按照规定的时限要求，登记、受理、转送、办理人民建议，并对具有价值的建议予以充分吸纳、落实。
本市各级国家机关办理人民建议，可以采用座谈会、研讨会、听证会、实地走访等形式进行调研论证，邀请建议人、专家学者等参加；人民建议涉及两个或者两个以上国家机关职责范围的，应当邀请相关国家机关共同参加。相关调研论证形成的意见作为办理人民建议的参考依据。
-/

/- 办理中的共同参加义务。人民建议涉及两个或者两个以上国家机关职责范围的，应当邀请相关国家机关共同参加。以涉及的不同国家机关数表示门槛。 -/
def jointInvitationRequired (agencyCount : Nat) : Prop :=
  2 ≤ agencyCount

theorem twoAgenciesTriggerJointInvitation : jointInvitationRequired 2 := by
  unfold jointInvitationRequired
  decide

example : jointInvitationRequired 3 := by
  unfold jointInvitationRequired
  decide

example : ¬ jointInvitationRequired 1 := by
  unfold jointInvitationRequired
  decide

end LocalLaw.«上海市».«上海市人民建议征集若干规定»


/- 《上海市人民建议征集若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2021-06-23，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
-/

namespace LocalLaw.«上海市».«本级».«上海市人民建议征集若干规定».Extra5

/- 原文
第五条　本市各级国家机关是开展人民建议征集工作的主体，应当将人民建议征集作为贯彻落实"人民城市人民建，人民城市为人民"重要理念的工作方式方法，根据需要确定负责人民建议征集的工作机构，或者配备从事人民建议征集工作的人员，并保障工作所需经费。
-/

/- 全文。国家机关负责建议征集，按需明确机构或人员并保障经费。 -/
def publicSuggestionsDuties5 (stateOrgan designatesUnit assignsPersonnel fundsWork : Bool) : Bool := stateOrgan && (designatesUnit || assignsPersonnel) && fundsWork
theorem publicSuggestionsDuties5Positive : publicSuggestionsDuties5 true false true true = true := rfl
example : publicSuggestionsDuties5 true false true true = true := rfl
example : publicSuggestionsDuties5 true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市人民建议征集若干规定».Extra5
