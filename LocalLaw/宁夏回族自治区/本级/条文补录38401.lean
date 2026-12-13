import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第六条（节选）　每年9月的第三个星期六为全民国防教育日。
全民国防教育日的日历条件
-/
-- 全民国防教育日的日历条件。序数为该星期几在当月的第几次出现。
def educationDay_d3b9d52bebc2_6 (saturday : Bool) (month ordinal : Nat) : Bool :=
  month == 9 && saturday && ordinal == 3
theorem rule_d3b9d52bebc2_6 : educationDay_d3b9d52bebc2_6 true 9 3 = true ∧ educationDay_d3b9d52bebc2_6 true 9 2 = false := by decide
example : educationDay_d3b9d52bebc2_6 true 9 3 = true := by decide
example : educationDay_d3b9d52bebc2_6 true 9 2 = false := by decide
example : educationDay_d3b9d52bebc2_6 true 8 3 = false := by decide
example : educationDay_d3b9d52bebc2_6 false 9 3 = false := by decide

end LocalLaw.Supplement
