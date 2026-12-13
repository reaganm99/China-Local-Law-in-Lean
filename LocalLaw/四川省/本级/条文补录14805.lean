import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第八条（节选）　每年8月8日为四川省全民健身日。
逐年活动日期核对
-/
def check_b9927828a38e_8 : Rule :=
  ⟨"每年8月8日为四川省全民健身日。", .day, 8, 8, 0⟩
theorem rule_b9927828a38e_8 (c : Calendar) (offset : Int) :
    within check_b9927828a38e_8 c offset = some true ↔
      ∃ a b, window check_b9927828a38e_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_b9927828a38e_8 c offset
example : tests check_b9927828a38e_8 (7) 8 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
