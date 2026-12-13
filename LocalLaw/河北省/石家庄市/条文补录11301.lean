import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第九条（节选）　每年9月29日为“石家庄市优化营商环境日”。
逐年活动日期核对
-/
def check_cc0a9c3d7703_9 : Rule :=
  ⟨"每年9月29日为“石家庄市优化营商环境日”。", .day, 9, 29, 0⟩
theorem rule_cc0a9c3d7703_9 (c : Calendar) (offset : Int) :
    within check_cc0a9c3d7703_9 c offset = some true ↔
      ∃ a b, window check_cc0a9c3d7703_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_cc0a9c3d7703_9 c offset
example : tests check_cc0a9c3d7703_9 (28) 29 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第九条（节选）　每年8月24日为“正定古城保护日”。
逐年活动日期核对
-/
def check_705e708effef_9 : Rule :=
  ⟨"每年8月24日为“正定古城保护日”。", .day, 8, 24, 0⟩
theorem rule_705e708effef_9 (c : Calendar) (offset : Int) :
    within check_705e708effef_9 c offset = some true ↔
      ∃ a b, window check_705e708effef_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_705e708effef_9 c offset
example : tests check_705e708effef_9 (23) 24 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
