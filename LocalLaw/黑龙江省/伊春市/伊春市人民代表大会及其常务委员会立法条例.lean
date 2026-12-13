import Std

/- 《伊春市人民代表大会及其常务委员会立法条例》
伊春市人民代表大会常务委员会 · 索引公布日 2024-12-19，施行日 2024-12-19
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市人民代表大会及其常务委员会立法条例»

/- 原文
第十七条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 市人大常委会在市人大闭会期间对市人大制定法规的部分补充和修改。适用本条权限须处于闭会期间、仅作部分变动且与原法规基本原则相容 -/
def article17MayAmend (inRecess isPartial conflicts : Bool) : Bool :=
  inRecess && isPartial && !conflicts

theorem article17RespectsBasicPrinciples (inRecess isPartial conflicts : Bool)
    (h : article17MayAmend inRecess isPartial conflicts = true) : conflicts = false := by
  cases conflicts <;> simp_all [article17MayAmend]

example : article17MayAmend true true false = true := by decide
example : article17MayAmend true true true = false := by decide

/- 原文
第二十四条　立法规划和年度立法计划经常务委员会主任会议（以下简称主任会议）通过后向社会公布，并报送省人民代表大会常务委员会法制工作机构。
-/

/- 立法规划和年度立法计划经主任会议通过后的程序。通过后应公开，并报送省人大常委会法制工作机构 -/
def article24Compliant (approved published submitted : Bool) : Bool :=
  !approved || (published && submitted)

theorem article24PublicationAloneInsufficient :
    article24Compliant true true false = false := by decide

example : article24Compliant true true true = true := by decide
example : article24Compliant true false true = false := by decide

/- 原文
第六十八条　交付市人民代表大会或者市人民代表大会常务委员会全体会议表决未获得通过的法规案，提案人认为必须制定该地方性法规，可以按照本规定的程序重新提出。
-/

/- 交付市人大或其常委会全体会议表决未获通过的法规案。提案人认为必须制定且依规定程序时，可以重新提出 -/
def article68MayResubmit (rejected considersNecessary followsProcedure : Bool) : Bool :=
  rejected && considersNecessary && followsProcedure

theorem article68RequiresProcedure (rejected necessary : Bool) :
    article68MayResubmit rejected necessary false = false := by
  simp [article68MayResubmit]

example : article68MayResubmit true true true = true := by decide
example : article68MayResubmit true false true = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市人民代表大会及其常务委员会立法条例»
