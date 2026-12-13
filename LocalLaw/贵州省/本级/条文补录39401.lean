import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第十条（节选）　每年11月为"全省国防教育月"。
全省国防教育月
-/
-- 全省国防教育月。以公历有效月份核对全省活动范围。
def educationMonth_1cba9b5b6430_10 (provinceWide : Bool) (month : Nat) : Bool :=
  provinceWide && month == 11
theorem rule_1cba9b5b6430_10 : educationMonth_1cba9b5b6430_10 true 11 = true ∧ educationMonth_1cba9b5b6430_10 true 10 = false := by decide
example : educationMonth_1cba9b5b6430_10 true 11 = true := by decide
example : educationMonth_1cba9b5b6430_10 true 10 = false := by decide
example : educationMonth_1cba9b5b6430_10 false 11 = false := by decide

end LocalLaw.Supplement
