import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第二十二条（节选）　每年6月30日为职工住房公积金存款的结息日，结息后利息转入本金。
逐年活动日期核对
-/
def check_ed219cc9e0fa_22 : Rule :=
  ⟨"每年6月30日为职工住房公积金存款的结息日，结息后利息转入本金。", .day, 6, 30, 0⟩
theorem rule_ed219cc9e0fa_22 (c : Calendar) (offset : Int) :
    within check_ed219cc9e0fa_22 c offset = some true ↔
      ∃ a b, window check_ed219cc9e0fa_22 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ed219cc9e0fa_22 c offset
example : tests check_ed219cc9e0fa_22 (29) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
