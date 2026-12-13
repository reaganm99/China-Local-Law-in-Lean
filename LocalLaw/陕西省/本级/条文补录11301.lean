import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十一条（节选）　每年五月为本省红十字宣传月，结合本省特色开展红十字宣传活动。
逐年活动月份核对
-/
def check_16098ed68b90_11 : Rule :=
  ⟨"每年五月为本省红十字宣传月，结合本省特色开展红十字宣传活动。", .month, 5, 0, 0⟩
theorem rule_16098ed68b90_11 (c : Calendar) (offset : Int) :
    within check_16098ed68b90_11 c offset = some true ↔
      ∃ a b, window check_16098ed68b90_11 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_16098ed68b90_11 c offset
example : tests check_16098ed68b90_11 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十九条（节选）　每年5月12日所在周为全省防震减灾宣传活动周。
逐年活动所在周核对
-/
def check_0e4ea36d8450_49 : Rule :=
  ⟨"每年5月12日所在周为全省防震减灾宣传活动周。", .week, 5, 12, 0⟩
theorem rule_0e4ea36d8450_49 (c : Calendar) (offset : Int) :
    within check_0e4ea36d8450_49 c offset = some true ↔
      ∃ a b, window check_0e4ea36d8450_49 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_0e4ea36d8450_49 c offset
example : tests check_0e4ea36d8450_49 (9) 16 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
