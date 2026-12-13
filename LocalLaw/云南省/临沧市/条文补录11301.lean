import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第七条（节选）　每年3月为文明行为促进月，集中开展文明行为促进工作宣传教育和实践活动。
逐年活动月份核对
-/
def check_3a5fdf284e94_7 : Rule :=
  ⟨"每年3月为文明行为促进月，集中开展文明行为促进工作宣传教育和实践活动。", .month, 3, 0, 0⟩
theorem rule_3a5fdf284e94_7 (c : Calendar) (offset : Int) :
    within check_3a5fdf284e94_7 c offset = some true ↔
      ∃ a b, window check_3a5fdf284e94_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_3a5fdf284e94_7 c offset
example : tests check_3a5fdf284e94_7 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
