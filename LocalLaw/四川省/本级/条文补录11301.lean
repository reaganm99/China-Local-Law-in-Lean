import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第十三条（节选）　每年九月为四川省民族团结进步宣传月，全省集中开展民族团结进步宣传教育活动。
逐年活动月份核对
-/
def check_3442ad3a94db_13 : Rule :=
  ⟨"每年九月为四川省民族团结进步宣传月，全省集中开展民族团结进步宣传教育活动。", .month, 9, 0, 0⟩
theorem rule_3442ad3a94db_13 (c : Calendar) (offset : Int) :
    within check_3442ad3a94db_13 c offset = some true ↔
      ∃ a b, window check_3442ad3a94db_13 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_3442ad3a94db_13 c offset
example : tests check_3442ad3a94db_13 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
