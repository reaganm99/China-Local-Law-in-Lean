import Std

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
双鸭山市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市人民代表大会及其常务委员会立法条例»

/- 原文
第十五条　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。市人民代表大会有权改变或者撤销常务委员会制定的不适当的地方性法规。市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
-/

/- 第三句的闭会期间部分补充和修改。市人民代表大会闭会期间，常委会可以部分补充和修改市人民代表大会制定的地方性法规，但不得抵触其基本原则 -/
def adjournmentAmendmentAuthorized
    (congressAdjourned adoptedByCongress partialAmendment conflictsWithPrinciples : Bool) :
    Prop :=
  congressAdjourned = true ∧ adoptedByCongress = true ∧
    partialAmendment = true ∧ conflictsWithPrinciples = false

theorem conflictDefeatsAdjournmentAuthority
    (adjourned adopted partialAmendment conflicts : Bool) (h : conflicts = true) :
    ¬ adjournmentAmendmentAuthorized adjourned adopted partialAmendment conflicts := by
  intro hAuthorized
  have incompatible : true = false := h.symm.trans hAuthorized.2.2.2
  cases incompatible

example : adjournmentAmendmentAuthorized true true true false :=
  ⟨rfl, rfl, rfl, rfl⟩

example : ¬ adjournmentAmendmentAuthorized true true true true :=
  conflictDefeatsAdjournmentAuthority true true true true rfl

/- 原文
第六十条　交付常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。
-/

/- 地方性法规案未通过后重新提出。交付常委会全体会议表决未获通过且提案人认为必须制定时，可以按本条例程序重新提出 -/
def canResubmitAfterVote
    (votedAtPlenary passed sponsorDeemsNecessary followsProcedure : Bool) : Prop :=
  votedAtPlenary = true ∧ passed = false ∧ sponsorDeemsNecessary = true ∧
    followsProcedure = true

theorem renewalRequiresPrescribedProcedure (plenary passed necessary procedure : Bool)
    (h : canResubmitAfterVote plenary passed necessary procedure) : procedure = true :=
  h.2.2.2

example : canResubmitAfterVote true false true true := ⟨rfl, rfl, rfl, rfl⟩

example : ¬ canResubmitAfterVote true false true false := by
  intro h
  cases renewalRequiresPrescribedProcedure true false true false h

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市人民代表大会及其常务委员会立法条例»
