import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第八条（节选）　每年10月15日为“滁州优化营商环境日”。
逐年活动日期核对
-/
def check_3a4a2cfe2c46_8 : Rule :=
  ⟨"每年10月15日为“滁州优化营商环境日”。", .day, 10, 15, 0⟩
theorem rule_3a4a2cfe2c46_8 (c : Calendar) (offset : Int) :
    within check_3a4a2cfe2c46_8 c offset = some true ↔
      ∃ a b, window check_3a4a2cfe2c46_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_3a4a2cfe2c46_8 c offset
example : tests check_3a4a2cfe2c46_8 (14) 15 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
