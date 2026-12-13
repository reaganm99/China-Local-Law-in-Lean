import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第三十一条（节选）　本条例规定的期限以工作日计算，不含法定节假日。
工作日期限中法定节假日的排除
-/
-- 工作日期限中法定节假日的排除。按本条例适用日历给定两个属性。
def countDay_cd437c1825a7_31 (workday holiday : Bool)  : Bool :=
  workday && !holiday
theorem rule_cd437c1825a7_31 : countDay_cd437c1825a7_31 true false = true ∧ countDay_cd437c1825a7_31 false false = false := by decide
example : countDay_cd437c1825a7_31 true false = true := by decide
example : countDay_cd437c1825a7_31 false false = false := by decide
example : countDay_cd437c1825a7_31 true true = false := by decide

end LocalLaw.Supplement
