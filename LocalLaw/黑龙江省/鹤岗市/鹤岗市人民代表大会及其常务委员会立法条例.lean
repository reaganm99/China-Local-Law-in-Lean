import Std

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
鹤岗市人民代表大会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市人民代表大会及其常务委员会立法条例»

/- 原文
第十六条　市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）可以依照本条例规定的程序对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 闭会期间的部分补充和修改。市人大常委会依条例程序补充或修改市人大制定的地方性法规时，须处于市人大闭会期间且与原法规基本原则相容。 -/
def partialRevisionAllowed (inRecess councilLaw limitedScope followsProcedure conflicts : Bool) : Bool :=
  inRecess && councilLaw && limitedScope && followsProcedure && !conflicts

theorem principleConflictBarsPartialRevision (r law limitedScope procedure : Bool) :
    partialRevisionAllowed r law limitedScope procedure true = false := by
  simp [partialRevisionAllowed]

example : partialRevisionAllowed true true true true false = true := by decide
example : partialRevisionAllowed false true true true false = false := by decide

/- 原文
第五十二条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团或者主任会议同意，并向大会或者常务委员会报告，对该地方性法规案的审议即行终止。
-/

/- 表决前撤回法规案。列入议程的法规案拟在交付表决前撤回，须由提案人提出并说明理由，获得相应会议同意并向相应机关报告。 -/
def reviewTerminatesOnWithdrawal (onAgenda beforeVote proposerRequests reasonsGiven
    meetingAgrees reported : Bool) : Bool :=
  onAgenda && beforeVote && proposerRequests && reasonsGiven && meetingAgrees && reported

theorem missingReportPreventsTermination (agenda preVote requests reasons agrees : Bool) :
    reviewTerminatesOnWithdrawal agenda preVote requests reasons agrees false = false := by
  simp [reviewTerminatesOnWithdrawal]

example : reviewTerminatesOnWithdrawal true true true true true true = true := by decide
example : reviewTerminatesOnWithdrawal true true true true false true = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市人民代表大会及其常务委员会立法条例»
