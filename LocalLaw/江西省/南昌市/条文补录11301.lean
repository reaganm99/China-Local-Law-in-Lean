import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第十八条（节选）　每年的6月30日为住房公积金结算利息日，结息后，利息转入本金。
逐年活动日期核对
-/
def check_f9e05c0efb2a_18 : Rule :=
  ⟨"每年的6月30日为住房公积金结算利息日，结息后，利息转入本金。", .day, 6, 30, 0⟩
theorem rule_f9e05c0efb2a_18 (c : Calendar) (offset : Int) :
    within check_f9e05c0efb2a_18 c offset = some true ↔
      ∃ a b, window check_f9e05c0efb2a_18 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_f9e05c0efb2a_18 c offset
example : tests check_f9e05c0efb2a_18 (29) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第六条（节选）　每年四月为本市爱国卫生月。
逐年活动月份核对
-/
def check_467c592e8ec3_6 : Rule :=
  ⟨"每年四月为本市爱国卫生月。", .month, 4, 0, 0⟩
theorem rule_467c592e8ec3_6 (c : Calendar) (offset : Int) :
    within check_467c592e8ec3_6 c offset = some true ↔
      ∃ a b, window check_467c592e8ec3_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_467c592e8ec3_6 c offset
example : tests check_467c592e8ec3_6 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
