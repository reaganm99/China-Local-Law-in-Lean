import Std

/-!
《山西省人口和计划生育条例》 · 2021年9月29日第二次修订
https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml

第25条第二款　符合条例规定生育且子女不满三周岁，双方所在单位每年分别给 15 日育儿假。

按一个孩子、同一年内的资格时点检查。月龄是按出生日期已满的月数。
不推算年度折算或多个孩子的合并待遇。none 表示本款条件未满足。
-/

namespace LocalLaw.«山西省».«婚育假期»

/- 原文 · 第二十五条第二款首句（节选）
第二十五条第二款　符合本条例规定生育且子女不满三周岁的，夫妻双方所在单位分别给予每年十五日的育儿假。……
-/
def annual (lawful : Bool) (months : Nat) : Option (Nat × Nat) :=
  if lawful = true ∧ months < 3 * 12 then some (15, 15) else none

theorem both_iff (lawful : Bool) (months : Nat) :
    annual lawful months = some (15, 15) ↔ lawful = true ∧ months ≤ 35 := by
  simp [annual]
  omega

example : annual true 35 = some (15, 15) := by decide
example : annual true 36 = none ∧ annual false 35 = none := by decide

end LocalLaw.«山西省».«婚育假期»
