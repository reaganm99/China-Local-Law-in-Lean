import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第七条（节选）　每年三月为文明行为促进月。
逐年活动月份核对
-/
def check_41ac4967feaa_7 : Rule :=
  ⟨"每年三月为文明行为促进月。", .month, 3, 0, 0⟩
theorem rule_41ac4967feaa_7 (c : Calendar) (offset : Int) :
    within check_41ac4967feaa_7 c offset = some true ↔
      ∃ a b, window check_41ac4967feaa_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_41ac4967feaa_7 c offset
example : tests check_41ac4967feaa_7 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三十四条（节选）　每年3月1日为浦市历史文化名镇保护宣传日。
逐年活动日期核对
-/
def check_e88c8f675ce4_34 : Rule :=
  ⟨"每年3月1日为浦市历史文化名镇保护宣传日。", .day, 3, 1, 0⟩
theorem rule_e88c8f675ce4_34 (c : Calendar) (offset : Int) :
    within check_e88c8f675ce4_34 c offset = some true ↔
      ∃ a b, window check_e88c8f675ce4_34 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_e88c8f675ce4_34 c offset
example : tests check_e88c8f675ce4_34 (0) 1 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
