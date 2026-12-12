import Std

/- 《杭州市人民调解条例》
杭州市人民代表大会常务委员会 · 索引公布日 2005-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市人民调解条例»

/- 原文
第二十四条　对人民法院或者其他单位转告、群众告知、人民调解员自己得知属于人民调解委员会受理范围的纠纷，人民调解委员会可以主动调解，但纠纷当事人表示异议的除外。
-/

/- 人民调解委员会主动调解。纠纷在受理范围内且由规定途径得知时，任何当事人提出异议即排除主动调解 -/
def mayInitiate (inScope referred notified learned objection : Bool) : Bool :=
  inScope && (referred || notified || learned) && !objection

theorem objectionBarsInitiative (inScope referred notified learned : Bool) :
    mayInitiate inScope referred notified learned true = false := by
  simp [mayInitiate]

example : mayInitiate true false true false false = true := by decide
example : mayInitiate true true false false true = false := by decide

/- 原文
第三十九条　人民调解委员会调解纠纷，一般在一个月内调结。如有特殊情况不能在一个月内调结的，经纠纷双方当事人同意可以继续调解。
-/

/- 特殊情形下的继续调解。因特殊情况不能在一个月内调结的，经双方当事人同意可以继续调解 -/
def mayExtend (special unableInMonth firstAgrees secondAgrees : Bool) : Bool :=
  special && unableInMonth && firstAgrees && secondAgrees

theorem extensionRequiresBothParties (special unableInMonth : Bool) :
    mayExtend special unableInMonth false true = false ∧
    mayExtend special unableInMonth true false = false := by
  simp [mayExtend]

example : mayExtend true true true true = true := by decide
example : mayExtend false true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市人民调解条例»
