import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第六条（节选）　每年5月15日国际家庭日所在周为全省家庭教育宣传周。
逐年活动所在周核对
-/
def check_a6192947366f_6 : Rule :=
  ⟨"每年5月15日国际家庭日所在周为全省家庭教育宣传周。", .week, 5, 15, 0⟩
theorem rule_a6192947366f_6 (c : Calendar) (offset : Int) :
    within check_a6192947366f_6 c offset = some true ↔
      ∃ a b, window check_a6192947366f_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_a6192947366f_6 c offset
example : tests check_a6192947366f_6 (12) 19 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十条（节选）　每年六月为全省未成年人保护宣传月。
逐年活动月份核对
-/
def check_db4030f7699c_10 : Rule :=
  ⟨"每年六月为全省未成年人保护宣传月。", .month, 6, 0, 0⟩
theorem rule_db4030f7699c_10 (c : Calendar) (offset : Int) :
    within check_db4030f7699c_10 c offset = some true ↔
      ∃ a b, window check_db4030f7699c_10 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_db4030f7699c_10 c offset
example : tests check_db4030f7699c_10 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第七条（节选）　每年4月的第四周为湿地保护宣传周。
逐年活动指定周核对
-/
def check_34bc449f8e32_7 : Rule :=
  ⟨"每年4月的第四周为湿地保护宣传周。", .nth, 4, 0, 4⟩
theorem rule_34bc449f8e32_7 (c : Calendar) (offset : Int) :
    within check_34bc449f8e32_7 c offset = some true ↔
      ∃ a b, window check_34bc449f8e32_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_34bc449f8e32_7 c offset
example : tests check_34bc449f8e32_7 (21) 28 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
