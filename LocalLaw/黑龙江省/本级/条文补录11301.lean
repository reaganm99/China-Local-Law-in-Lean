import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第十条（节选）　每年11月1日所在周为黑龙江省企业家宣传周，弘扬企业家精神。
逐年活动所在周核对
-/
def check_d525f3e32ae3_10 : Rule :=
  ⟨"每年11月1日所在周为黑龙江省企业家宣传周，弘扬企业家精神。", .week, 11, 1, 0⟩
theorem rule_d525f3e32ae3_10 (c : Calendar) (offset : Int) :
    within check_d525f3e32ae3_10 c offset = some true ↔
      ∃ a b, window check_d525f3e32ae3_10 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_d525f3e32ae3_10 c offset
example : tests check_d525f3e32ae3_10 (-2) 5 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三十六条（节选）　每年的6月19日为全省公路养护宣传日。
逐年活动日期核对
-/
def check_9f51e910a6a9_36 : Rule :=
  ⟨"每年的6月19日为全省公路养护宣传日。", .day, 6, 19, 0⟩
theorem rule_9f51e910a6a9_36 (c : Calendar) (offset : Int) :
    within check_9f51e910a6a9_36 c offset = some true ↔
      ∃ a b, window check_9f51e910a6a9_36 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_9f51e910a6a9_36 c offset
example : tests check_9f51e910a6a9_36 (18) 19 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
