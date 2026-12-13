import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十一条（节选）　每年5月为本溪市生态文明活动月。
逐年活动月份核对
-/
def check_bc8565d3c73d_41 : Rule :=
  ⟨"每年5月为本溪市生态文明活动月。", .month, 5, 0, 0⟩
theorem rule_bc8565d3c73d_41 (c : Calendar) (offset : Int) :
    within check_bc8565d3c73d_41 c offset = some true ↔
      ∃ a b, window check_bc8565d3c73d_41 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_bc8565d3c73d_41 c offset
example : tests check_bc8565d3c73d_41 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
