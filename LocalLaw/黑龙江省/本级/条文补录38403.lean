import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七十五条（节选）　本条例规定的期限以工作日计算，不含法定节假日。
工作日期限中法定节假日的排除
-/
-- 工作日期限中法定节假日的排除。按本条例适用日历给定两个属性。
def countDay_5c0b07f7e66c_75 (workday holiday : Bool)  : Bool :=
  workday && !holiday
theorem rule_5c0b07f7e66c_75 : countDay_5c0b07f7e66c_75 true false = true ∧ countDay_5c0b07f7e66c_75 false false = false := by decide
example : countDay_5c0b07f7e66c_75 true false = true := by decide
example : countDay_5c0b07f7e66c_75 false false = false := by decide
example : countDay_5c0b07f7e66c_75 true true = false := by decide

end LocalLaw.Supplement
