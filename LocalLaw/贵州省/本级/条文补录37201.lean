import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第八条（节选）　每年第一季度为贵州省义务植树活动季。
贵州省义务植树活动季
-/
-- 适用于公历有效月份，只核对法定活动季的范围。
def guizhouSeason_2893ef6bba5b_8 (inGuizhou : Bool) (month : Nat) : Bool :=
  inGuizhou && decide (1 ≤ month ∧ month ≤ 3)
theorem rule_2893ef6bba5b_8 : guizhouSeason_2893ef6bba5b_8 true 1 = true ∧ guizhouSeason_2893ef6bba5b_8 true 4 = false := by decide
example : guizhouSeason_2893ef6bba5b_8 true 1 = true := by decide
example : guizhouSeason_2893ef6bba5b_8 true 3 = true := by decide
example : guizhouSeason_2893ef6bba5b_8 true 4 = false := by decide
example : guizhouSeason_2893ef6bba5b_8 false 3 = false := by decide
example : guizhouSeason_2893ef6bba5b_8 true 0 = false := by decide

end LocalLaw.Supplement
