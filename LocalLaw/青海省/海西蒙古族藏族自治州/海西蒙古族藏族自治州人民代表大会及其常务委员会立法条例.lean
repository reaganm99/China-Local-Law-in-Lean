import Std

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
海西蒙古族藏族自治州人民代表大会 · 索引公布日 2024-07-08，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第五条　自治州人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对制定地方性法规事项另有规定的，从其规定。
-/

/- 州人大及其常委会制定地方性法规的一般条件。限定列举事项的一般立法路径，法律有另行规定时退出该路径。 -/
def ordinaryLegislation (localNeed listedMatter superiorConflict specialLaw : Bool) : Bool :=
  localNeed && listedMatter && !superiorConflict && !specialLaw

theorem conflictBlocksOrdinaryRoute (need matter special : Bool) : ordinaryLegislation need matter true special = false := by
  simp [ordinaryLegislation]

example : ordinaryLegislation true true false false = true := by decide
example : ordinaryLegislation true true false true = false := by decide

/- 原文
第二十一条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 列入州人大会议议程的法规案审议与印发。核对统一审议、报告和修改稿提交、重要不同意见说明及主席团审议通过。 -/
def circulationReady (reviewed report draft dissent explained approved : Bool) : Bool :=
  reviewed && report && draft && (!dissent || explained) && approved

theorem omittedDissentBlocksCirculation (reviewed report draft approved : Bool) : circulationReady reviewed report draft true false approved = false := by
  simp [circulationReady]

example : circulationReady true true true true true true = true := by decide
example : circulationReady true true true true false true = false := by decide

/- 原文
第三十一条　常务委员会会议第一次审议地方性法规案，听取提案人的说明。会议对地方性法规草案的合法性、必要性、可行性及可操作性等主要问题进行审议。
常务委员会会议第二次审议地方性法规案，听取法制委员会关于地方性法规草案审议结果报告和修改情况及主要问题的汇报。会议对地方性法规草案修改稿的重点、难点及主要分歧意见进行审议。
-/

/- 常委会会议前两次审议地方性法规案。按审次核对听取说明或汇报的主体及相应审议事项。 -/
def reviewComplete (reading : Nat) (sponsorExplanation committeeReport mainIssues revisedIssues : Bool) : Bool :=
  match reading with
  | 1 => sponsorExplanation && mainIssues
  | 2 => committeeReport && revisedIssues
  | _ => false

theorem firstReviewDoesNotSatisfySecond :
    reviewComplete 1 true false true false = true ∧
    reviewComplete 2 true false true false = false := by decide

example : reviewComplete 2 false true false true = true := by decide
example : reviewComplete 2 false true false false = false := by decide

/- 原文
第五十一条　自治州人民代表大会闭会期间，常务委员会可以对州人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 闭会期间常委会对州人大制定的地方性法规作部分补充和修改。核对闭会、制定主体、修改范围和基本原则限制。 -/
def partialAmendmentAllowed (inRecess enactedByCongress partialChange principleConflict : Bool) : Bool :=
  inRecess && enactedByCongress && partialChange && !principleConflict

theorem principleConflictBlocksAmendment (recess congress partialChange : Bool) : partialAmendmentAllowed recess congress partialChange true = false := by
  simp [partialAmendmentAllowed]

example : partialAmendmentAllowed true true true false = true := by decide
example : partialAmendmentAllowed false true true false = false := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例»
