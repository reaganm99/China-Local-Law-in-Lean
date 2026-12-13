import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第五条（节选）　每年5月8日世界红十字日所在周为省红十字博爱周，集中开展红十字活动。
逐年活动所在周核对
-/
def check_ff18f64d3188_5 : Rule :=
  ⟨"每年5月8日世界红十字日所在周为省红十字博爱周，集中开展红十字活动。", .week, 5, 8, 0⟩
theorem rule_ff18f64d3188_5 (c : Calendar) (offset : Int) :
    within check_ff18f64d3188_5 c offset = some true ↔
      ∃ a b, window check_ff18f64d3188_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ff18f64d3188_5 c offset
example : tests check_ff18f64d3188_5 (5) 12 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
