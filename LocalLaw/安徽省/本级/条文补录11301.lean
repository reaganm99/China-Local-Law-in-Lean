import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第五条（节选）　每年9月5日“中华慈善日”所在周为“安徽慈善宣传周”。
逐年活动所在周核对
-/
def check_60c3ae8f77e9_5 : Rule :=
  ⟨"每年9月5日“中华慈善日”所在周为“安徽慈善宣传周”。", .week, 9, 5, 0⟩
theorem rule_60c3ae8f77e9_5 (c : Calendar) (offset : Int) :
    within check_60c3ae8f77e9_5 c offset = some true ↔
      ∃ a b, window check_60c3ae8f77e9_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_60c3ae8f77e9_5 c offset
example : tests check_60c3ae8f77e9_5 (2) 9 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第五条（节选）　每年11月6日为安徽湿地保护日。
逐年活动日期核对
-/
def check_cfc8f1578083_5 : Rule :=
  ⟨"每年11月6日为安徽湿地保护日。", .day, 11, 6, 0⟩
theorem rule_cfc8f1578083_5 (c : Calendar) (offset : Int) :
    within check_cfc8f1578083_5 c offset = some true ↔
      ∃ a b, window check_cfc8f1578083_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_cfc8f1578083_5 c offset
example : tests check_cfc8f1578083_5 (5) 6 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第八条（节选）　每年5月15日国际家庭日所在周为本省家庭教育宣传周。
逐年活动所在周核对
-/
def check_129b2d25c469_8 : Rule :=
  ⟨"每年5月15日国际家庭日所在周为本省家庭教育宣传周。", .week, 5, 15, 0⟩
theorem rule_129b2d25c469_8 (c : Calendar) (offset : Int) :
    within check_129b2d25c469_8 c offset = some true ↔
      ∃ a b, window check_129b2d25c469_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_129b2d25c469_8 c offset
example : tests check_129b2d25c469_8 (12) 19 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第九条（节选）　每年四月为爱国卫生月，集中开展爱国卫生活动。
逐年活动月份核对
-/
def check_e5f7a5454c9e_9 : Rule :=
  ⟨"每年四月为爱国卫生月，集中开展爱国卫生活动。", .month, 4, 0, 0⟩
theorem rule_e5f7a5454c9e_9 (c : Calendar) (offset : Int) :
    within check_e5f7a5454c9e_9 c offset = some true ↔
      ∃ a b, window check_e5f7a5454c9e_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_e5f7a5454c9e_9 c offset
example : tests check_e5f7a5454c9e_9 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
