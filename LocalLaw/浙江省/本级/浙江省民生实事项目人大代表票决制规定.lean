import Std

/- 《浙江省民生实事项目人大代表票决制规定》
浙江省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
-/

namespace LocalLaw.«浙江省».«本级».«浙江省民生实事项目人大代表票决制规定»

/- 原文
第十三条　设区的市、县（市、区）、乡镇人民政府应当将民生实事候选项目提请每年年初举行的本级人民代表大会会议审议。
设区的市、县（市、区）人民代表大会常务委员会和乡镇人民代表大会主席团，应当在本级人民代表大会会议举行前将民生实事候选项目及其具体情况发送给人大代表。
-/

/- 候选项目提请审议与会前发送。分别记录年初本级会议的提请审议，以及会议举行前向代表发送项目及具体情况。 -/
def submissionAndDeliveryComplete (submittedToAnnualOpeningSession sentProjectsBeforeSession
    sentDetailsBeforeSession : Bool) : Prop :=
  submittedToAnnualOpeningSession = true ∧ sentProjectsBeforeSession = true ∧
  sentDetailsBeforeSession = true

theorem advanceDetailsRequired : ¬ submissionAndDeliveryComplete true true false := by
  unfold submissionAndDeliveryComplete
  decide

example : submissionAndDeliveryComplete true true true := by unfold submissionAndDeliveryComplete; decide
example : ¬ submissionAndDeliveryComplete false true true := by unfold submissionAndDeliveryComplete; decide

/- 原文
第十四条　大会全体会议听取关于民生实事候选项目的说明后，由各代表团或者代表小组对民生实事候选项目进行审议；同级人民政府应当派员听取意见，回答询问，并根据代表团或者代表小组的要求介绍具体情况。
-/

/- 候选项目审议中政府派员的职责。在代表团或代表小组审议时，派员听取意见、回答询问；有要求时还应介绍具体情况。 -/
def governmentParticipationComplete (delegated listened answered requested explained : Bool) : Prop :=
  delegated = true ∧ listened = true ∧ answered = true ∧ (requested = false ∨ explained = true)

theorem requestMakesDetailedPresentationNecessary (explained : Bool)
    (h : governmentParticipationComplete true true true true explained) : explained = true := by
  rcases h.2.2.2 with impossible | completed
  · cases impossible
  · exact completed

example : governmentParticipationComplete true true true false false := by
  unfold governmentParticipationComplete
  decide
example : ¬ governmentParticipationComplete true true true true false := by
  unfold governmentParticipationComplete
  decide

end LocalLaw.«浙江省».«本级».«浙江省民生实事项目人大代表票决制规定»
