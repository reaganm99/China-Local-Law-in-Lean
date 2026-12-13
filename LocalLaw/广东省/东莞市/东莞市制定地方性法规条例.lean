import Std

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«东莞市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关的工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关的工作机构应当将法规草案发送相关领域的人民代表大会代表、镇人大主席团、人大街道工委以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«东莞市».«草案征求意见»


/- 《东莞市制定地方性法规条例》
东莞市人民代表大会 · 索引公布日 2024-06-07，施行日 2024-06-07
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市制定地方性法规条例».Extra68

/- 原文
第六十八条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。
-/

/- 列入常委会会议议程后的说明和审议。常务委员会法制工作机构在会议上作法规解释草案说明，并由分组会议审议草案 -/
inductive InterpretationStep where
  | explanationByLegislativeAffairsOfficeAtMeeting
  | deliberationInGroupMeeting
  | plenaryVote
  deriving DecidableEq

def requiredInterpretationStep (onStandingCommitteeAgenda : Bool)
    (step : InterpretationStep) : Bool :=
  onStandingCommitteeAgenda &&
    (decide (step = .explanationByLegislativeAffairsOfficeAtMeeting) ||
      decide (step = .deliberationInGroupMeeting))

theorem agendaItemRequiresExplanationAndGroupDeliberation :
    requiredInterpretationStep true .explanationByLegislativeAffairsOfficeAtMeeting = true ∧
    requiredInterpretationStep true .deliberationInGroupMeeting = true := by decide

example : requiredInterpretationStep true .deliberationInGroupMeeting = true := by decide
example : requiredInterpretationStep false .deliberationInGroupMeeting = false := by decide
example : requiredInterpretationStep true .plenaryVote = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市制定地方性法规条例».Extra68
