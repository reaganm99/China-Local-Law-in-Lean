import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第九条（节选）　每年5月15日国际家庭日所在周为家庭教育宣传周。
逐年活动所在周核对
-/
def check_d0a85bb772f3_9 : Rule :=
  ⟨"每年5月15日国际家庭日所在周为家庭教育宣传周。", .week, 5, 15, 0⟩
theorem rule_d0a85bb772f3_9 (c : Calendar) (offset : Int) :
    within check_d0a85bb772f3_9 c offset = some true ↔
      ∃ a b, window check_d0a85bb772f3_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_d0a85bb772f3_9 c offset
example : tests check_d0a85bb772f3_9 (12) 19 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第九条（节选）　每年5月8日“世界红十字日”所在周为本省“红十字博爱周”。
逐年活动所在周核对
-/
def check_73c3d006b287_9 : Rule :=
  ⟨"每年5月8日“世界红十字日”所在周为本省“红十字博爱周”。", .week, 5, 8, 0⟩
theorem rule_73c3d006b287_9 (c : Calendar) (offset : Int) :
    within check_73c3d006b287_9 c offset = some true ↔
      ∃ a b, window check_73c3d006b287_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_73c3d006b287_9 c offset
example : tests check_73c3d006b287_9 (5) 12 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
