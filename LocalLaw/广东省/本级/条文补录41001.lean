import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第二十一条（节选）　归侨、侨眷自费出国留学，从出境之日起保留公职或者学籍一年。
自费留学保留期限
-/
-- 自费留学保留期限。仅归侨侨眷自费出国留学，自出境日起保留公职或学籍一年。
def overseasStudy_a17c065ff8c9_21 (returneeOrRelative selfFundedAbroad retainedFromDeparture : Bool) (months : Nat) : Bool :=
  returneeOrRelative && selfFundedAbroad && retainedFromDeparture && months == 12
theorem rule_a17c065ff8c9_21 : overseasStudy_a17c065ff8c9_21 true true true 12 = true ∧ overseasStudy_a17c065ff8c9_21 true true false 12 = false := by decide
example : overseasStudy_a17c065ff8c9_21 true true true 12 = true := by decide
example : overseasStudy_a17c065ff8c9_21 true true false 12 = false := by decide
example : overseasStudy_a17c065ff8c9_21 true true true 11 = false := by decide
example : overseasStudy_a17c065ff8c9_21 false true true 12 = false := by decide

end LocalLaw.Supplement
