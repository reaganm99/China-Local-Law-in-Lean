import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第八条（节选）　每年5月15日国际家庭日所在周为全省家庭教育宣传周。
逐年活动所在周核对
-/
def check_fe8beeab724c_8 : Rule :=
  ⟨"每年5月15日国际家庭日所在周为全省家庭教育宣传周。", .week, 5, 15, 0⟩
theorem rule_fe8beeab724c_8 (c : Calendar) (offset : Int) :
    within check_fe8beeab724c_8 c offset = some true ↔
      ∃ a b, window check_fe8beeab724c_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_fe8beeab724c_8 c offset
example : tests check_fe8beeab724c_8 (12) 19 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第六条（节选）　每年四月为本省爱国卫生月，集中开展爱国卫生活动。
逐年活动月份核对
-/
def check_2229c3ad0e74_6 : Rule :=
  ⟨"每年四月为本省爱国卫生月，集中开展爱国卫生活动。", .month, 4, 0, 0⟩
theorem rule_2229c3ad0e74_6 (c : Calendar) (offset : Int) :
    within check_2229c3ad0e74_6 c offset = some true ↔
      ∃ a b, window check_2229c3ad0e74_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_2229c3ad0e74_6 c offset
example : tests check_2229c3ad0e74_6 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三十七条（节选）　每年五月的第三周为全省科普宣传周。
逐年活动指定周核对
-/
def check_612dcd9a0340_37 : Rule :=
  ⟨"每年五月的第三周为全省科普宣传周。", .nth, 5, 0, 3⟩
theorem rule_612dcd9a0340_37 (c : Calendar) (offset : Int) :
    within check_612dcd9a0340_37 c offset = some true ↔
      ∃ a b, window check_612dcd9a0340_37 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_612dcd9a0340_37 c offset
example : tests check_612dcd9a0340_37 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
