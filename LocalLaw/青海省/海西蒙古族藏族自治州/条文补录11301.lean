import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第十三条（节选）　每年十二月为自治州移风易俗活动宣传月。
逐年活动月份核对
-/
def check_23e49bfa13ee_13 : Rule :=
  ⟨"每年十二月为自治州移风易俗活动宣传月。", .month, 12, 0, 0⟩
theorem rule_23e49bfa13ee_13 (c : Calendar) (offset : Int) :
    within check_23e49bfa13ee_13 c offset = some true ↔
      ∃ a b, window check_23e49bfa13ee_13 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_23e49bfa13ee_13 c offset
example : tests check_23e49bfa13ee_13 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
