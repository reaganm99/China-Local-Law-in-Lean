import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第六条（节选）　国有资产报告按公历年度编制，以上年度1月1日至12月31日各类国有资产监督管理情况为基础。
国有资产报告的基准年度
-/
-- 国有资产报告的基准年度。公历年月日有效，月日按月乘一百加日表示。
def assetYear_cf03917619ca_6 (reportYear baseYear startMD endMD : Nat) : Bool :=
  reportYear == baseYear + 1 && startMD == 101 && endMD == 1231
theorem rule_cf03917619ca_6 : assetYear_cf03917619ca_6 2025 2024 101 1231 = true ∧ assetYear_cf03917619ca_6 2025 2025 101 1231 = false := by decide
example : assetYear_cf03917619ca_6 2025 2024 101 1231 = true := by decide
example : assetYear_cf03917619ca_6 2025 2025 101 1231 = false := by decide
example : assetYear_cf03917619ca_6 2025 2024 102 1231 = false := by decide

end LocalLaw.Supplement
