import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第四十七条（节选）　本条例规定的行政机关实施行政许可的期限以工作日计算，不含法定节假日。
行政机关实施许可的期限
-/
-- 行政机关实施许可的期限。法定节假日排除在工作日计数之外。
def licenseDay_dcb392ab084b_47 (administrativeLicense workday holiday : Bool)  : Bool :=
  administrativeLicense && workday && !holiday
theorem rule_dcb392ab084b_47 : licenseDay_dcb392ab084b_47 true true false = true ∧ licenseDay_dcb392ab084b_47 true false false = false := by decide
example : licenseDay_dcb392ab084b_47 true true false = true := by decide
example : licenseDay_dcb392ab084b_47 true false false = false := by decide
example : licenseDay_dcb392ab084b_47 true true true = false := by decide
example : licenseDay_dcb392ab084b_47 false true false = false := by decide

end LocalLaw.Supplement
