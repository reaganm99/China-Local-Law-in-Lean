import Std

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
按索引 2024-08-02 公布版本，2024-08-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«茂名市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表，区、县级市人民代表大会常务委员会以及有关机关、组织和专家征求意见。征求意见的时间一般不少于十五天。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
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

end LocalLaw.«广东省».«茂名市».«草案征求意见»


/- 《茂名市制定地方性法规条例》
茂名市人民代表大会 · 索引公布日 2024-08-02，施行日 2024-08-02
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市制定地方性法规条例».Extra13

/- 原文
第十三条　有权提出地方性法规案的机关或者人员向常务委员会提出年度立法计划建议项目的，应当在每年第三季度提出，同时提交立法建议书，其内容应当包括：建议制定地方性法规的名称、立法必要性、可行性、合法性，需要解决的主要问题和拟采取的对策。
-/

/- 建议提交时点及建议书内容。有权提案者向常委会提交年度计划建议，应于第三季度同时提交载有法规名称、必要性、可行性、合法性、主要问题和拟采取对策的建议书 -/
def annualProposalSubmittedProperly (quarter : Nat)
    (authorized simultaneous title necessity feasibility legality problems solutions : Bool) : Bool :=
  authorized && decide (quarter = 3) && simultaneous && title && necessity &&
    feasibility && legality && problems && solutions

theorem fourthQuarterOutsideWindow (a b c d e f g h : Bool) :
    annualProposalSubmittedProperly 4 a b c d e f g h = false := by
  cases a <;> rfl

example : annualProposalSubmittedProperly 3 true true true true true true true true = true := by decide
example : annualProposalSubmittedProperly 3 true true true true true true true false = false := by decide

/- 原文
第四十二条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和市人民代表大会有关的专门委员会的审议报告或者常务委员会有关的工作机构的初步审查报告；常务委员会分组会议就法规草案的必要性、可行性、合法性及法规案主要问题等进行初步审议。
-/

/- 全体会议听取材料及分组初审。第一次审议应在全体会议听取提案人说明和专委会审议报告或常委会工作机构初审报告，并在分组会议初审必要性、可行性、合法性及主要问题 -/
def firstReadingProcedure (proponent committeeReport workingBodyReport groupNecessity
    groupFeasibility groupLegality groupMainIssues : Bool) : Bool :=
  proponent && (committeeReport || workingBodyReport) && groupNecessity && groupFeasibility &&
    groupLegality && groupMainIssues

theorem alternativeReportStillNeedsProponent (p : Bool) :
    firstReadingProcedure p false true true true true true = p := by
  cases p <;> rfl

example : firstReadingProcedure true false true true true true true = true := by decide
example : firstReadingProcedure true true false true true true false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市制定地方性法规条例».Extra13
