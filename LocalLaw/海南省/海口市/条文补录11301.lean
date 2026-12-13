import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第七条（节选）　每年四月为本市爱国卫生月，集中宣传和普及爱国卫生知识，开展爱国卫生活动。
逐年活动月份核对
-/
def check_6b5b02c7cf71_7 : Rule :=
  ⟨"每年四月为本市爱国卫生月，集中宣传和普及爱国卫生知识，开展爱国卫生活动。", .month, 4, 0, 0⟩
theorem rule_6b5b02c7cf71_7 (c : Calendar) (offset : Int) :
    within check_6b5b02c7cf71_7 c offset = some true ↔
      ∃ a b, window check_6b5b02c7cf71_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_6b5b02c7cf71_7 c offset
example : tests check_6b5b02c7cf71_7 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
