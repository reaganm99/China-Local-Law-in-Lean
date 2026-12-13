import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第十二条（节选）　每年的7月15日为绍兴古城保护日。
逐年活动日期核对
-/
def check_d94837381a7b_12 : Rule :=
  ⟨"每年的7月15日为绍兴古城保护日。", .day, 7, 15, 0⟩
theorem rule_d94837381a7b_12 (c : Calendar) (offset : Int) :
    within check_d94837381a7b_12 c offset = some true ↔
      ∃ a b, window check_d94837381a7b_12 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_d94837381a7b_12 c offset
example : tests check_d94837381a7b_12 (14) 15 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十二条（节选）　每年9月25日所在周为绍兴人才周。
逐年活动所在周核对
-/
def check_cfb2d66d102a_12 : Rule :=
  ⟨"每年9月25日所在周为绍兴人才周。", .week, 9, 25, 0⟩
theorem rule_cfb2d66d102a_12 (c : Calendar) (offset : Int) :
    within check_cfb2d66d102a_12 c offset = some true ↔
      ∃ a b, window check_cfb2d66d102a_12 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_cfb2d66d102a_12 c offset
example : tests check_cfb2d66d102a_12 (22) 29 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
