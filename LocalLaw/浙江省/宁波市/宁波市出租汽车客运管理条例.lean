import Std

/- 《宁波市出租汽车客运管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2012-12-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市出租汽车客运管理条例»

/- 原文
第十一条　出租汽车营运权应当逐步实行无偿使用。无偿使用的具体实行时间及办法由市和县（市）人民政府另行确定。
本条例施行后取得的出租汽车营运权不得转让，法律、法规另有规定的除外。
按照规定或者约定不得转让的出租汽车营运权，出租汽车经营者在经营期限内无法继续经营的，由出租汽车管理机构依法收回出租汽车营运权，并按本条例规定重新投放。
-/

/- 第二、三款。条例施行后取得的营运权原则上不得转让，法律法规另有规定的除外 -/
def transferProhibited (acquiredAfter otherLawProvides : Bool) : Bool :=
  acquiredAfter && !otherLawProvides

theorem transferProhibitedWithoutException :
    transferProhibited true false = true := by decide

example : transferProhibited true true = false := by decide
example : transferProhibited false false = false := by decide

def recoveryRequired (nontransferable withinTerm cannotContinue : Bool) : Bool :=
  nontransferable && withinTerm && cannotContinue

theorem recoveryWhileUnableToContinue :
    recoveryRequired true true true = true := by decide

example : recoveryRequired true true false = false := by decide
example : recoveryRequired false true true = false := by decide

/- 原文
第十二条　出租汽车营运权期限为八年，期满后终止，由出租汽车管理机构注销出租汽车营运权证。
原出租汽车营运权期限为十五年的，期满后终止，由出租汽车管理机构注销出租汽车营运权证。
-/

/- 营运权期限与期满处理。一般营运权期限为八年，原十五年期限的营运权按十五年期满处理 -/
def terminationAndCancellationDue (originalFifteenYears : Bool) (elapsedYears : Nat) : Bool :=
  decide ((if originalFifteenYears then 15 else 8) ≤ elapsedYears)

theorem eightYearExpiryDependsOnOriginalTerm :
    terminationAndCancellationDue false 8 = true ∧
    terminationAndCancellationDue true 8 = false := by decide

example : terminationAndCancellationDue false 7 = false := by decide
example : terminationAndCancellationDue true 15 = true := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市出租汽车客运管理条例»
