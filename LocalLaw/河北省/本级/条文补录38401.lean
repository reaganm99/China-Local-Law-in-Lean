import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十二条（节选）　配套工程水量调度年度为每年11月1日至次年10月31日。
配套工程水量调度年度的首尾
-/
-- 配套工程水量调度年度的首尾。按公历核对起始和次年终止日期。
def waterYear_2d3df403292f_22 (openingYear openingMonth openingDay lastYear lastMonth lastDay : Nat) : Bool :=
  openingMonth == 11 && openingDay == 1 && lastYear == openingYear + 1 && lastMonth == 10 && lastDay == 31
theorem rule_2d3df403292f_22 : waterYear_2d3df403292f_22 2023 11 1 2024 10 31 = true ∧ waterYear_2d3df403292f_22 2023 11 1 2023 10 31 = false := by decide
example : waterYear_2d3df403292f_22 2023 11 1 2024 10 31 = true := by decide
example : waterYear_2d3df403292f_22 2023 11 1 2023 10 31 = false := by decide
example : waterYear_2d3df403292f_22 2023 11 2 2024 10 31 = false := by decide
example : waterYear_2d3df403292f_22 2023 11 1 2024 11 1 = false := by decide

end LocalLaw.Supplement
