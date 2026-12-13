import Std

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
按索引 2024-08-06 公布版本，2024-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«梅州市».«草案征求意见»

/- 原文 · 第五十五条
第五十五条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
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

end LocalLaw.«广东省».«梅州市».«草案征求意见»


/- 《梅州市制定地方性法规条例》
梅州市人民代表大会 · 索引公布日 2024-08-06，施行日 2024-08-06
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市制定地方性法规条例».Extra69

/- 原文
第六十九条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释说明，由常
务委员会分组会议对法规解释草案进行审议。
-/

/- 列入议程的地方性法规解释案。由常务委员会法制工作机构在会议上作解释说明，由常务委员会分组会议审议解释草案。 -/
inductive InterpretationAssignment where
  | explanationAtMeetingByLegislativeAffairsBody
  | draftDeliberationByStandingCommitteeGroups
  deriving DecidableEq

def interpretationAssignments (onStandingCommitteeAgenda : Bool) : List InterpretationAssignment :=
  if onStandingCommitteeAgenda then
    [.explanationAtMeetingByLegislativeAffairsBody, .draftDeliberationByStandingCommitteeGroups]
  else []

theorem listedInterpretationAssignments : interpretationAssignments true =
    [.explanationAtMeetingByLegislativeAffairsBody, .draftDeliberationByStandingCommitteeGroups] := rfl

example : (interpretationAssignments true).length = 2 := rfl
example : interpretationAssignments false = [] := rfl

end LocalLaw.«广东省».«梅州市».«梅州市制定地方性法规条例».Extra69
