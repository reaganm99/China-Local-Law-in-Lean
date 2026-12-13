import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第九条（节选）　每年3月第一周为本市新时代文明实践推动周，集中开展文明行为宣传、实践活动。
逐年活动指定周核对
-/
def check_ebc49b155cab_9 : Rule :=
  ⟨"每年3月第一周为本市新时代文明实践推动周，集中开展文明行为宣传、实践活动。", .nth, 3, 0, 1⟩
theorem rule_ebc49b155cab_9 (c : Calendar) (offset : Int) :
    within check_ebc49b155cab_9 c offset = some true ↔
      ∃ a b, window check_ebc49b155cab_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ebc49b155cab_9 c offset
example : tests check_ebc49b155cab_9 (0) 7 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
