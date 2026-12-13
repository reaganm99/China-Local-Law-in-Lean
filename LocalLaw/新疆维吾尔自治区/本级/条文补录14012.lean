import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十一条（节选）　每年5月为自治区民族团结教育月。
逐年活动月份核对
-/
def check_8a20a2d4bd7c_51 : Rule :=
  ⟨"每年5月为自治区民族团结教育月。", .month, 5, 0, 0⟩
theorem rule_8a20a2d4bd7c_51 (c : Calendar) (offset : Int) :
    within check_8a20a2d4bd7c_51 c offset = some true ↔
      ∃ a b, window check_8a20a2d4bd7c_51 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_8a20a2d4bd7c_51 c offset
example : tests check_8a20a2d4bd7c_51 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第八条（节选）　每年7月为自治区预防溺水宣传月。
逐年活动月份核对
-/
def check_298db472d5aa_8 : Rule :=
  ⟨"每年7月为自治区预防溺水宣传月。", .month, 7, 0, 0⟩
theorem rule_298db472d5aa_8 (c : Calendar) (offset : Int) :
    within check_298db472d5aa_8 c offset = some true ↔
      ∃ a b, window check_298db472d5aa_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_298db472d5aa_8 c offset
example : tests check_298db472d5aa_8 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
