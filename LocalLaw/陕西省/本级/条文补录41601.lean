import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十九条（节选）　本条例所称的地方病重病区指：有三种以上地方病流行的县（市、区）或者虽流行病种在三种以下，但患病率尚未达到国家控制标准的县（市、区）。
地方病重病区的行政认定
-/
-- 地方病重病区的行政认定。限确有地方病流行的县市区，输入流行病种数及患病率尚未达到国家控制标准的外部判断。
def endemicCounty_b07df037f05a_29 (countyOrEquivalent belowControlTarget : Bool) (kinds : Nat) : Bool :=
  countyOrEquivalent && (decide (3 ≤ kinds) || (decide (kinds ≤ 3) && belowControlTarget))
theorem rule_b07df037f05a_29 : endemicCounty_b07df037f05a_29 true false 3 = true ∧ endemicCounty_b07df037f05a_29 true false 2 = false := by decide
example : endemicCounty_b07df037f05a_29 true false 3 = true := by decide
example : endemicCounty_b07df037f05a_29 true true 2 = true := by decide
example : endemicCounty_b07df037f05a_29 true false 2 = false := by decide
example : endemicCounty_b07df037f05a_29 false true 3 = false := by decide

end LocalLaw.Supplement
