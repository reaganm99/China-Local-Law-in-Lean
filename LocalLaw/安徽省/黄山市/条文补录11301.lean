import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第八条（节选）　每年的11月21日为徽州古城保护宣传日。
逐年活动日期核对
-/
def check_e00c3f7fa86a_8 : Rule :=
  ⟨"每年的11月21日为徽州古城保护宣传日。", .day, 11, 21, 0⟩
theorem rule_e00c3f7fa86a_8 (c : Calendar) (offset : Int) :
    within check_e00c3f7fa86a_8 c offset = some true ↔
      ∃ a b, window check_e00c3f7fa86a_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_e00c3f7fa86a_8 c offset
example : tests check_e00c3f7fa86a_8 (20) 21 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第七条（节选）　每年六月第二周为非物质文化遗产宣传周。
逐年活动指定周核对
-/
def check_d51081f77de1_7 : Rule :=
  ⟨"每年六月第二周为非物质文化遗产宣传周。", .nth, 6, 0, 2⟩
theorem rule_d51081f77de1_7 (c : Calendar) (offset : Int) :
    within check_d51081f77de1_7 c offset = some true ↔
      ∃ a b, window check_d51081f77de1_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_d51081f77de1_7 c offset
example : tests check_d51081f77de1_7 (7) 14 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十七条（节选）　每年6月9日国际档案日所在的周为徽州文书档案保护宣传周。
逐年活动所在周核对
-/
def check_29a86f92f04e_17 : Rule :=
  ⟨"每年6月9日国际档案日所在的周为徽州文书档案保护宣传周。", .week, 6, 9, 0⟩
theorem rule_29a86f92f04e_17 (c : Calendar) (offset : Int) :
    within check_29a86f92f04e_17 c offset = some true ↔
      ∃ a b, window check_29a86f92f04e_17 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_29a86f92f04e_17 c offset
example : tests check_29a86f92f04e_17 (6) 13 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
