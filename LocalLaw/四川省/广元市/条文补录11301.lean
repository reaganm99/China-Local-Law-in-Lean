import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十五条（节选）　每年6月第二周为剑门蜀道宣传周，宣传剑门蜀道的历史文化。
逐年活动指定周核对
-/
def check_d683bfa29475_25 : Rule :=
  ⟨"每年6月第二周为剑门蜀道宣传周，宣传剑门蜀道的历史文化。", .nth, 6, 0, 2⟩
theorem rule_d683bfa29475_25 (c : Calendar) (offset : Int) :
    within check_d683bfa29475_25 c offset = some true ↔
      ∃ a b, window check_d683bfa29475_25 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_d683bfa29475_25 c offset
example : tests check_d683bfa29475_25 (7) 14 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第七条（节选）　每年3月为本市文明行为促进月，集中开展文明行为宣传、实践活动。
逐年活动月份核对
-/
def check_b4f5e94db980_7 : Rule :=
  ⟨"每年3月为本市文明行为促进月，集中开展文明行为宣传、实践活动。", .month, 3, 0, 0⟩
theorem rule_b4f5e94db980_7 (c : Calendar) (offset : Int) :
    within check_b4f5e94db980_7 c offset = some true ↔
      ∃ a b, window check_b4f5e94db980_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_b4f5e94db980_7 c offset
example : tests check_b4f5e94db980_7 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
