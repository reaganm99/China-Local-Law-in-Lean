import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十三条（节选）　每年六月为河湟文化保护活动月。
逐年活动月份核对
-/
def check_1d37096abfea_13 : Rule :=
  ⟨"每年六月为河湟文化保护活动月。", .month, 6, 0, 0⟩
theorem rule_1d37096abfea_13 (c : Calendar) (offset : Int) :
    within check_1d37096abfea_13 c offset = some true ↔
      ∃ a b, window check_1d37096abfea_13 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_1d37096abfea_13 c offset
example : tests check_1d37096abfea_13 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第八条（节选）　每年四月为爱国卫生月，集中开展爱国卫生活动。
逐年活动月份核对
-/
def check_872408d1a3ee_8 : Rule :=
  ⟨"每年四月为爱国卫生月，集中开展爱国卫生活动。", .month, 4, 0, 0⟩
theorem rule_872408d1a3ee_8 (c : Calendar) (offset : Int) :
    within check_872408d1a3ee_8 c offset = some true ↔
      ∃ a b, window check_872408d1a3ee_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_872408d1a3ee_8 c offset
example : tests check_872408d1a3ee_8 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
