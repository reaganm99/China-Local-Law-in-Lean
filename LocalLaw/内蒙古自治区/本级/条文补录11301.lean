import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第十条（节选）　每年8月8日全民健身日所在周为体育宣传周。
逐年活动所在周核对
-/
def check_35eaa63dfc74_10 : Rule :=
  ⟨"每年8月8日全民健身日所在周为体育宣传周。", .week, 8, 8, 0⟩
theorem rule_35eaa63dfc74_10 (c : Calendar) (offset : Int) :
    within check_35eaa63dfc74_10 c offset = some true ↔
      ∃ a b, window check_35eaa63dfc74_10 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_35eaa63dfc74_10 c offset
example : tests check_35eaa63dfc74_10 (5) 12 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
