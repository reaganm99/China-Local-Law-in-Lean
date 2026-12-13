import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十一条（节选）　加大对菏泽市市花牡丹的宣传，每年四月为牡丹宣传月。
逐年活动月份核对
-/
def check_9b63ffe859fa_31 : Rule :=
  ⟨"加大对菏泽市市花牡丹的宣传，每年四月为牡丹宣传月。", .month, 4, 0, 0⟩
theorem rule_9b63ffe859fa_31 (c : Calendar) (offset : Int) :
    within check_9b63ffe859fa_31 c offset = some true ↔
      ∃ a b, window check_9b63ffe859fa_31 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_9b63ffe859fa_31 c offset
example : tests check_9b63ffe859fa_31 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
