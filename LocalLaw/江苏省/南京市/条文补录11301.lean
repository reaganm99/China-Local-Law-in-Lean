import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十一条（节选）　为倡导广泛开展志愿服务活动，设立每年3月5日为南京市志愿者日。
逐年活动日期核对
-/
def check_da3237635d9a_21 : Rule :=
  ⟨"为倡导广泛开展志愿服务活动，设立每年3月5日为南京市志愿者日。", .day, 3, 5, 0⟩
theorem rule_da3237635d9a_21 (c : Calendar) (offset : Int) :
    within check_da3237635d9a_21 c offset = some true ↔
      ∃ a b, window check_da3237635d9a_21 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_da3237635d9a_21 c offset
example : tests check_da3237635d9a_21 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第四十三条（节选）　全国科技活动周为每年五月的第三周。
逐年活动指定周核对
-/
def check_f49981c16bb1_43 : Rule :=
  ⟨"全国科技活动周为每年五月的第三周。", .nth, 5, 0, 3⟩
theorem rule_f49981c16bb1_43 (c : Calendar) (offset : Int) :
    within check_f49981c16bb1_43 c offset = some true ↔
      ∃ a b, window check_f49981c16bb1_43 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_f49981c16bb1_43 c offset
example : tests check_f49981c16bb1_43 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
