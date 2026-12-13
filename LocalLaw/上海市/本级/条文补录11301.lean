import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第七条（节选）　每年8月8日为全民健身日。
逐年活动日期核对
-/
def check_35b03af98b37_7 : Rule :=
  ⟨"每年8月8日为全民健身日。", .day, 8, 8, 0⟩
theorem rule_35b03af98b37_7 (c : Calendar) (offset : Int) :
    within check_35b03af98b37_7 c offset = some true ↔
      ∃ a b, window check_35b03af98b37_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_35b03af98b37_7 c offset
example : tests check_35b03af98b37_7 (7) 8 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
