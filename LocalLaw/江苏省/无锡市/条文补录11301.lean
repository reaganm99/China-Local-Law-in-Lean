import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十二条（节选）　每年11月1日是全市见义勇为宣传日。
逐年活动日期核对
-/
def check_58f8394d5e5b_12 : Rule :=
  ⟨"每年11月1日是全市见义勇为宣传日。", .day, 11, 1, 0⟩
theorem rule_58f8394d5e5b_12 (c : Calendar) (offset : Int) :
    within check_58f8394d5e5b_12 c offset = some true ↔
      ∃ a b, window check_58f8394d5e5b_12 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_58f8394d5e5b_12 c offset
example : tests check_58f8394d5e5b_12 (0) 1 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
