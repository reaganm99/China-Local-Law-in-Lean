import Std

/- 《七台河市人民代表大会及其常务委员会立法条例》
七台河市人民代表大会 · 索引公布日 2024-10-31，施行日 2024-10-31
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市人民代表大会及其常务委员会立法条例»

/- 原文
第六十九条　经常务委员会会议表决未获通过的地方性法规案，如果提案人认为必须制定地方性法规的，可以依照本章规定的程序重新提出。
-/

/- 表决未通过的地方性法规案重新提出。常务委员会表决未通过后，提案人认为必须制定的，可依本章程序重新提出。 -/
def article69MayResubmit (failedVote sponsorDeemsNecessary followsChapterProcedure : Bool) : Bool :=
  failedVote && sponsorDeemsNecessary && followsChapterProcedure

theorem article69_failed_bill_may_be_resubmitted :
    article69MayResubmit true true true = true := by decide

example : article69MayResubmit true true true = true := by decide
example : article69MayResubmit true true false = false := by decide

/- 原文
第七十八条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得与该地方性法规的基本原则相抵触。
-/

/- 市人民代表大会闭会时常务委员会部分补充修改法规。市人大闭会时，常委会可以部分补充和修改市人大制定的地方性法规，但不得抵触其基本原则。 -/
def article78MayAmend (assemblyInRecess assemblyEnacted partialChange conflicts : Bool) : Bool :=
  assemblyInRecess && assemblyEnacted && partialChange && !conflicts

theorem article78_conflicting_amendment_not_authorized :
    article78MayAmend true true true true = false := by decide

example : article78MayAmend true true true false = true := by decide
example : article78MayAmend false true true false = false := by decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市人民代表大会及其常务委员会立法条例»
