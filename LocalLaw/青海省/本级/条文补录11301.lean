import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十条（节选）　每年六月为未成年人保护宣传月。
逐年活动月份核对
-/
def check_d6fcc620bbf9_10 : Rule :=
  ⟨"每年六月为未成年人保护宣传月。", .month, 6, 0, 0⟩
theorem rule_d6fcc620bbf9_10 (c : Calendar) (offset : Int) :
    within check_d6fcc620bbf9_10 c offset = some true ↔
      ∃ a b, window check_d6fcc620bbf9_10 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_d6fcc620bbf9_10 c offset
example : tests check_d6fcc620bbf9_10 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第九条（节选）　每年5月为全省社会科学普及月，集中开展社会科学普及活动。
逐年活动月份核对
-/
def check_5d4de8d3b67a_9 : Rule :=
  ⟨"每年5月为全省社会科学普及月，集中开展社会科学普及活动。", .month, 5, 0, 0⟩
theorem rule_5d4de8d3b67a_9 (c : Calendar) (offset : Int) :
    within check_5d4de8d3b67a_9 c offset = some true ↔
      ∃ a b, window check_5d4de8d3b67a_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5d4de8d3b67a_9 c offset
example : tests check_5d4de8d3b67a_9 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十九条（节选）　每年五月的第三周为全省科技活动周。
逐年活动指定周核对
-/
def check_1c0ae4883950_29 : Rule :=
  ⟨"每年五月的第三周为全省科技活动周。", .nth, 5, 0, 3⟩
theorem rule_1c0ae4883950_29 (c : Calendar) (offset : Int) :
    within check_1c0ae4883950_29 c offset = some true ↔
      ∃ a b, window check_1c0ae4883950_29 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_1c0ae4883950_29 c offset
example : tests check_1c0ae4883950_29 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第五条（节选）　每年四月第四周为爱鸟周，九月为野生动物保护宣传月。
逐年活动指定周核对
-/
def check_3080f840915f_5 : Rule :=
  ⟨"每年四月第四周为爱鸟周，九月为野生动物保护宣传月。", .nth, 4, 0, 4⟩
theorem rule_3080f840915f_5 (c : Calendar) (offset : Int) :
    within check_3080f840915f_5 c offset = some true ↔
      ∃ a b, window check_3080f840915f_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_3080f840915f_5 c offset
example : tests check_3080f840915f_5 (21) 28 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十五条（节选）　每年4月14日所在周为全省防震减灾宣传周。
逐年活动所在周核对
-/
def check_53400582515a_45 : Rule :=
  ⟨"每年4月14日所在周为全省防震减灾宣传周。", .week, 4, 14, 0⟩
theorem rule_53400582515a_45 (c : Calendar) (offset : Int) :
    within check_53400582515a_45 c offset = some true ↔
      ∃ a b, window check_53400582515a_45 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_53400582515a_45 c offset
example : tests check_53400582515a_45 (11) 18 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
