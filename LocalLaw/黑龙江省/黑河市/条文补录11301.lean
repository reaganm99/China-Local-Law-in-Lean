import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第九条（节选）　每年八月第一周为本市反餐饮浪费宣传周。
逐年活动指定周核对
-/
def check_4bab1cb1801d_9 : Rule :=
  ⟨"每年八月第一周为本市反餐饮浪费宣传周。", .nth, 8, 0, 1⟩
theorem rule_4bab1cb1801d_9 (c : Calendar) (offset : Int) :
    within check_4bab1cb1801d_9 c offset = some true ↔
      ∃ a b, window check_4bab1cb1801d_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_4bab1cb1801d_9 c offset
example : tests check_4bab1cb1801d_9 (0) 7 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
