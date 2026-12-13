import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第七条（节选）　每年四月为本省爱国卫生活动月，重点解决爱国卫生中的突出问题。
逐年活动月份核对
-/
def check_e37cac71110d_7 : Rule :=
  ⟨"每年四月为本省爱国卫生活动月，重点解决爱国卫生中的突出问题。", .month, 4, 0, 0⟩
theorem rule_e37cac71110d_7 (c : Calendar) (offset : Int) :
    within check_e37cac71110d_7 c offset = some true ↔
      ∃ a b, window check_e37cac71110d_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_e37cac71110d_7 c offset
example : tests check_e37cac71110d_7 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第六条（节选）　每年五月第二周为社会科学普及主题活动周。
逐年活动指定周核对
-/
def check_2944a0f4e6bb_6 : Rule :=
  ⟨"每年五月第二周为社会科学普及主题活动周。", .nth, 5, 0, 2⟩
theorem rule_2944a0f4e6bb_6 (c : Calendar) (offset : Int) :
    within check_2944a0f4e6bb_6 c offset = some true ↔
      ∃ a b, window check_2944a0f4e6bb_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_2944a0f4e6bb_6 c offset
example : tests check_2944a0f4e6bb_6 (7) 14 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
