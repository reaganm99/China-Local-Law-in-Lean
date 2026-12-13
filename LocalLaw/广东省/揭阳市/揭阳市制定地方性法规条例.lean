import Std

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
按索引 2026-04-01 公布版本，2026-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«揭阳市».«草案征求意见»

/- 原文 · 第五十八条
第五十八条　市人民代表大会常务委员会有关工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入市人民代表大会常务委员会会议议程的地方性法规案，应当在市人民代表大会常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为市人民代表大会常务委员会会议审议参阅资料。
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

end LocalLaw.«广东省».«揭阳市».«草案征求意见»


/- 《揭阳市制定地方性法规条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市制定地方性法规条例».Extra71

/- 原文
第七十一条　列入市人民代表大会常务委员会会议议程的地方性法规解释案，由市人民代表大会常务委员会法制工作机构在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
-/

/- 第七十一条。地方性法规解释案列入市人大常委会会议议程后，由常委会法制工作机构在会议上说明，解释草案由分组会议审议。 -/
inductive Explainer where
  | standingCommitteeLegalAffairsBody | other
  deriving DecidableEq

inductive DeliberationMeeting where
  | groupMeeting | other
  deriving DecidableEq

def article71ExplanationOnAgenda (onAgenda atMeeting : Bool) (explainer : Explainer) : Bool :=
  onAgenda && atMeeting && decide (explainer = .standingCommitteeLegalAffairsBody)

def article71DraftDeliberation (onAgenda : Bool) (meeting : DeliberationMeeting) : Bool :=
  onAgenda && decide (meeting = .groupMeeting)

theorem agendaAssignments :
    article71ExplanationOnAgenda true true .standingCommitteeLegalAffairsBody = true ∧
    article71DraftDeliberation true .groupMeeting = true := by decide

example : article71ExplanationOnAgenda true true .other = false := by decide
example : article71DraftDeliberation false .groupMeeting = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市制定地方性法规条例».Extra71
