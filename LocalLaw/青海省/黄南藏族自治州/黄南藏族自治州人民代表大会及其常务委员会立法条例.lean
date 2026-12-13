import Std

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
黄南藏族自治州人民代表大会 · 索引公布日 2024-07-25，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第十二条　自治州人民代表大会及其常务委员会根据本州的具体情况和实际需要，在不同宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律另有规定的，从其规定。
-/

/- 地方性法规制定的一般条件。一般规则下，自治州人大及其常委会可以在规定事项范围内制定地方性法规，须符合上位规范并遵守法律特别规定。 -/
def ordinaryLegislativeAuthority (authorizedBody coveredSubject consistentWithSuperiorLaw specialRule : Bool) : Bool :=
  authorizedBody && coveredSubject && consistentWithSuperiorLaw && !specialRule

theorem ordinaryLegislativeAuthorityApplies (authorizedBody coveredSubject consistentWithSuperiorLaw specialRule : Bool) :
    ordinaryLegislativeAuthority authorizedBody coveredSubject consistentWithSuperiorLaw specialRule = (authorizedBody && coveredSubject && consistentWithSuperiorLaw && !specialRule) := by
  rfl

example : ordinaryLegislativeAuthority true true true false = true := by decide
example : ordinaryLegislativeAuthority true true false false = false := by decide

/- 原文
第二十六条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由法制委员会进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 列入会议议程的法规案印发程序。法制委员会统一审议并提交审议结果报告和修改稿，重要不同意见在报告中说明，经主席团会议审议通过后印发会议。 -/
def billCirculationReady (onAgenda reviewed filesSubmitted hasImportantDissent dissentExplained approved : Bool) : Bool :=
  onAgenda && reviewed && filesSubmitted && (!hasImportantDissent || dissentExplained) && approved

theorem billCirculationReadyApplies (onAgenda reviewed filesSubmitted hasImportantDissent dissentExplained approved : Bool) :
    billCirculationReady onAgenda reviewed filesSubmitted hasImportantDissent dissentExplained approved = (onAgenda && reviewed && filesSubmitted && (!hasImportantDissent || dissentExplained) && approved) := by
  rfl

example : billCirculationReady true true true true true true = true := by decide
example : billCirculationReady true true true true false true = false := by decide

/- 原文
第五十四条　自治州人民代表大会闭会期间，常务委员会可以对州人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 闭会期间对州人大法规的部分补充和修改。州人大闭会期间，常委会可以部分补充或修改州人大制定的地方性法规，须与法规基本原则相容。 -/
def recessPartialAmendment (inRecess standingCommittee enactedByCongress partialChange principlesPreserved : Bool) : Bool :=
  inRecess && standingCommittee && enactedByCongress && partialChange && principlesPreserved

theorem recessPartialAmendmentApplies (inRecess standingCommittee enactedByCongress partialChange principlesPreserved : Bool) :
    recessPartialAmendment inRecess standingCommittee enactedByCongress partialChange principlesPreserved = (inRecess && standingCommittee && enactedByCongress && partialChange && principlesPreserved) := by
  rfl

example : recessPartialAmendment true true true true true = true := by decide
example : recessPartialAmendment true true true true false = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州人民代表大会及其常务委员会立法条例»
