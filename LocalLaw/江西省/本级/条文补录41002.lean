import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十二条（节选）　每年的4月至11月为省保护的有益的或者有重要经济、科学研究价值的鸟类、兽类野生动物的禁猎期。每年的11月至翌年的7月为省保护的有益的或者有重要经济、科学研究价值的两栖、爬行类野生动物的禁捕期。
受保护动物禁猎禁捕期
-/
-- 受保护动物禁猎禁捕期。限省保护且满足本条价值条件的动物，真指鸟兽，假限两栖爬行，分别核对禁猎和禁捕月份。
def closedPeriod_ef334dbfde52_22 (birdOrMammal : Bool) (month : Nat) : Bool :=
  decide (1 ≤ month) && decide (month ≤ 12) && (if birdOrMammal then decide (4 ≤ month ∧ month ≤ 11) else decide (11 ≤ month ∨ month ≤ 7))
theorem rule_ef334dbfde52_22 : closedPeriod_ef334dbfde52_22 true 4 = true ∧ closedPeriod_ef334dbfde52_22 true 3 = false := by decide
example : closedPeriod_ef334dbfde52_22 true 4 = true := by decide
example : closedPeriod_ef334dbfde52_22 true 11 = true := by decide
example : closedPeriod_ef334dbfde52_22 false 11 = true := by decide
example : closedPeriod_ef334dbfde52_22 false 1 = true := by decide
example : closedPeriod_ef334dbfde52_22 false 7 = true := by decide
example : closedPeriod_ef334dbfde52_22 true 3 = false := by decide
example : closedPeriod_ef334dbfde52_22 true 12 = false := by decide
example : closedPeriod_ef334dbfde52_22 false 8 = false := by decide
example : closedPeriod_ef334dbfde52_22 false 10 = false := by decide
example : closedPeriod_ef334dbfde52_22 false 0 = false := by decide
example : closedPeriod_ef334dbfde52_22 false 13 = false := by decide

end LocalLaw.Supplement
