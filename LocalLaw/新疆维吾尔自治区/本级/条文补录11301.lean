import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十九条（节选）　每年五月为自治区民族团结进步教育月，以月促年，推进民族团结宣传教育常态化、长效化。
逐年活动月份核对
-/
def check_4959a571f2ad_39 : Rule :=
  ⟨"每年五月为自治区民族团结进步教育月，以月促年，推进民族团结宣传教育常态化、长效化。", .month, 5, 0, 0⟩
theorem rule_4959a571f2ad_39 (c : Calendar) (offset : Int) :
    within check_4959a571f2ad_39 c offset = some true ↔
      ∃ a b, window check_4959a571f2ad_39 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_4959a571f2ad_39 c offset
example : tests check_4959a571f2ad_39 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
