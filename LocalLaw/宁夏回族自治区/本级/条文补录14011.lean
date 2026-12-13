import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第六条（节选）　每年六月的第一周为自治区生态环境教育宣传周。
逐年活动指定周核对
-/
def check_7edd445f21b1_6 : Rule :=
  ⟨"每年六月的第一周为自治区生态环境教育宣传周。", .nth, 6, 0, 1⟩
theorem rule_7edd445f21b1_6 (c : Calendar) (offset : Int) :
    within check_7edd445f21b1_6 c offset = some true ↔
      ∃ a b, window check_7edd445f21b1_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_7edd445f21b1_6 c offset
example : tests check_7edd445f21b1_6 (0) 7 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第六条（节选）　每年5月12日所在周为全区防灾减灾宣传活动周。
逐年活动所在周核对
-/
def check_32d46db29ecb_6 : Rule :=
  ⟨"每年5月12日所在周为全区防灾减灾宣传活动周。", .week, 5, 12, 0⟩
theorem rule_32d46db29ecb_6 (c : Calendar) (offset : Int) :
    within check_32d46db29ecb_6 c offset = some true ↔
      ∃ a b, window check_32d46db29ecb_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_32d46db29ecb_6 c offset
example : tests check_32d46db29ecb_6 (9) 16 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
