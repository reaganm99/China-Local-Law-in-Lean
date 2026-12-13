import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第五条（节选）　5月4日为本市建市纪念日，每年五月为红色文化资源保护传承宣传月。
逐年活动月份核对
-/
def check_c71f2b232db9_5 : Rule :=
  ⟨"5月4日为本市建市纪念日，每年五月为红色文化资源保护传承宣传月。", .month, 5, 0, 0⟩
theorem rule_c71f2b232db9_5 (c : Calendar) (offset : Int) :
    within check_c71f2b232db9_5 c offset = some true ↔
      ∃ a b, window check_c71f2b232db9_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_c71f2b232db9_5 c offset
example : tests check_c71f2b232db9_5 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
