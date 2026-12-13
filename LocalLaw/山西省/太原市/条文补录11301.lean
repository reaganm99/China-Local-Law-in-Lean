import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十条（节选）　每年十月第二周为本市全民终身学习活动周。
逐年活动指定周核对
-/
def check_13ee6d05dd8e_20 : Rule :=
  ⟨"每年十月第二周为本市全民终身学习活动周。", .nth, 10, 0, 2⟩
theorem rule_13ee6d05dd8e_20 (c : Calendar) (offset : Int) :
    within check_13ee6d05dd8e_20 c offset = some true ↔
      ∃ a b, window check_13ee6d05dd8e_20 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_13ee6d05dd8e_20 c offset
example : tests check_13ee6d05dd8e_20 (7) 14 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
