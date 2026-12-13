import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十四条（节选）　黄河河道堤防安全保护区的范围：黄河堤脚外临河五十米，背河一百米；沁河堤脚外临河三十米，背河五十米。
两河堤脚外分向保护范围
-/
-- 两河堤脚外分向保护范围。只核对黄河与沁河按堤脚计的距离，按所在河段二选一、临河或背河区分，距离按整米计，库区另计。
def riverLevee_af5bc69ebd3e_34 (yellowRiver qinRiver towardWater : Bool) (meters : Nat) : Bool :=
  (yellowRiver && !qinRiver && decide (meters ≤ (if towardWater then 50 else 100))) || (qinRiver && !yellowRiver && decide (meters ≤ (if towardWater then 30 else 50)))
theorem rule_af5bc69ebd3e_34 : riverLevee_af5bc69ebd3e_34 true false true 50 = true ∧ riverLevee_af5bc69ebd3e_34 true false true 51 = false := by decide
example : riverLevee_af5bc69ebd3e_34 true false true 50 = true := by decide
example : riverLevee_af5bc69ebd3e_34 true false false 100 = true := by decide
example : riverLevee_af5bc69ebd3e_34 false true true 30 = true := by decide
example : riverLevee_af5bc69ebd3e_34 false true false 50 = true := by decide
example : riverLevee_af5bc69ebd3e_34 true false true 51 = false := by decide
example : riverLevee_af5bc69ebd3e_34 true false false 101 = false := by decide
example : riverLevee_af5bc69ebd3e_34 false true true 31 = false := by decide
example : riverLevee_af5bc69ebd3e_34 false true false 51 = false := by decide
example : riverLevee_af5bc69ebd3e_34 false false true 0 = false := by decide
example : riverLevee_af5bc69ebd3e_34 true true true 0 = false := by decide

end LocalLaw.Supplement
