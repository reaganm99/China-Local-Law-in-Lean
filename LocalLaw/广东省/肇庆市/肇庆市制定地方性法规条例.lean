import Std

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
按索引 2024-06-03 公布版本，2024-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«肇庆市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发，作为常务委员会会议审议参阅资料。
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

end LocalLaw.«广东省».«肇庆市».«草案征求意见»


/- 《肇庆市制定地方性法规条例》
肇庆市人民代表大会 · 索引公布日 2024-06-03，施行日 2024-06-03
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市制定地方性法规条例».Extra67

/- 原文
第六十七条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
-/

/- 列入常委会会议议程的法规解释案的说明与审议。列入会议议程后，常委会法制工作机构在会上作法规解释说明，分组会议对解释草案进行审议。 -/
inductive ProceduralStep where
  | explanationAtMeeting | reviewOfDraft

inductive ProceduralActor where
  | legalAffairsBody | groupMeeting
  deriving DecidableEq

def stepRequiredOf (onAgenda : Bool) (step : ProceduralStep)
    (actor : ProceduralActor) : Bool :=
  onAgenda && decide (actor = match step with
    | .explanationAtMeeting => .legalAffairsBody
    | .reviewOfDraft => .groupMeeting)

theorem agenda_case_requires_both_steps :
    stepRequiredOf true .explanationAtMeeting .legalAffairsBody = true ∧
    stepRequiredOf true .reviewOfDraft .groupMeeting = true :=
  ⟨rfl, rfl⟩

example : stepRequiredOf true .reviewOfDraft .groupMeeting = true := rfl
example : stepRequiredOf true .reviewOfDraft .legalAffairsBody = false := rfl
example : stepRequiredOf false .explanationAtMeeting .legalAffairsBody = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市制定地方性法规条例».Extra67
