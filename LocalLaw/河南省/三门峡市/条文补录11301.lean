import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第八条（节选）　每年3月第一周为全市新时代文明实践推动周。
逐年活动指定周核对
-/
def check_dfe6c882ef56_8 : Rule :=
  ⟨"每年3月第一周为全市新时代文明实践推动周。", .nth, 3, 0, 1⟩
theorem rule_dfe6c882ef56_8 (c : Calendar) (offset : Int) :
    within check_dfe6c882ef56_8 c offset = some true ↔
      ∃ a b, window check_dfe6c882ef56_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_dfe6c882ef56_8 c offset
example : tests check_dfe6c882ef56_8 (0) 7 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二十六条（节选）　每年11月22日为保护白天鹅宣传日。
逐年活动日期核对
-/
def check_2667b19caf67_26 : Rule :=
  ⟨"每年11月22日为保护白天鹅宣传日。", .day, 11, 22, 0⟩
theorem rule_2667b19caf67_26 (c : Calendar) (offset : Int) :
    within check_2667b19caf67_26 c offset = some true ↔
      ∃ a b, window check_2667b19caf67_26 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_2667b19caf67_26 c offset
example : tests check_2667b19caf67_26 (21) 22 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
