import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第八条（节选）　每年的12月8日为寿州古城保护宣传日。
逐年活动日期核对
-/
def check_946d9b13395d_8 : Rule :=
  ⟨"每年的12月8日为寿州古城保护宣传日。", .day, 12, 8, 0⟩
theorem rule_946d9b13395d_8 (c : Calendar) (offset : Int) :
    within check_946d9b13395d_8 c offset = some true ↔
      ∃ a b, window check_946d9b13395d_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_946d9b13395d_8 c offset
example : tests check_946d9b13395d_8 (7) 8 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第十条（节选）　每年四月为爱国卫生月，集中开展爱国卫生活动。
逐年活动月份核对
-/
def check_0af7a851c4f7_10 : Rule :=
  ⟨"每年四月为爱国卫生月，集中开展爱国卫生活动。", .month, 4, 0, 0⟩
theorem rule_0af7a851c4f7_10 (c : Calendar) (offset : Int) :
    within check_0af7a851c4f7_10 c offset = some true ↔
      ∃ a b, window check_0af7a851c4f7_10 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_0af7a851c4f7_10 c offset
example : tests check_0af7a851c4f7_10 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
