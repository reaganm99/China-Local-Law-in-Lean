import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第九条（节选）　每年8月为全民健身月。
逐年活动月份核对
-/
def check_8524f5f043c9_9 : Rule :=
  ⟨"每年8月为全民健身月。", .month, 8, 0, 0⟩
theorem rule_8524f5f043c9_9 (c : Calendar) (offset : Int) :
    within check_8524f5f043c9_9 c offset = some true ↔
      ∃ a b, window check_8524f5f043c9_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_8524f5f043c9_9 c offset
example : tests check_8524f5f043c9_9 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
