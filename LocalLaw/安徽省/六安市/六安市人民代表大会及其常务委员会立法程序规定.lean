import Std

/- 《六安市人民代表大会及其常务委员会立法程序规定》
六安市人民代表大会 · 索引公布日 2017-04-18，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
-/

namespace LocalLaw.«安徽省».«六安市».«六安市人民代表大会及其常务委员会立法程序规定»

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、废止和解释法规的活动。
-/

/- 适用范围。市人大及其常委会的法规制定、修改、废止、解释活动适用本规定 -/
def procedureApplies (municipalCongress standingCommittee : Bool) (activity : String) : Bool := (municipalCongress || standingCommittee) && ["制定","修改","废止","解释"].contains activity
theorem procedureAppliesRule : procedureApplies false true "解释" = true ∧ procedureApplies false false "解释" = false := by decide
example : procedureApplies true false "废止" = true := by decide
example : procedureApplies true false "执法" = false := by decide

/- 原文
第二十九条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
法规的修改和废止程序，适用本规定的有关规定。
法规被修改的，应当公布修改决定和新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，应当公布废止决定。
-/

/- 闭会期间部分补充和修改。市人大闭会期间，常委会部分补充修改市人大制定的法规须与其基本原则相容 -/
def committeeMayPartiallyAmend (congressInRecess congressEnacted partialAmendment compatible : Bool) : Bool := congressInRecess && congressEnacted && partialAmendment && compatible
theorem committeeMayPartiallyAmendRule : committeeMayPartiallyAmend true true true false = false ∧ committeeMayPartiallyAmend true true true true = true := by decide
example : committeeMayPartiallyAmend true true true true = true := by decide
example : committeeMayPartiallyAmend false true true true = false := by decide

/- 原文
第三十一条　本规定自2017年5月1日起施行。
PAGE
— 9 —
-/

/- 施行日。按正文规定的日期 20170501 起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def procedureInForce (dateCode : Nat) : Bool := decide (20170501 ≤ dateCode)
theorem procedureInForceBoundary : procedureInForce 20170430 = false ∧ procedureInForce 20170501 = true := by decide
example : procedureInForce 20170501 = true := by decide
example : procedureInForce 20170430 = false := by decide

end LocalLaw.«安徽省».«六安市».«六安市人民代表大会及其常务委员会立法程序规定»
