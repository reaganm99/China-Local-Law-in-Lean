import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第九条（节选）　每年九月第三周为全省社会科学普及周，集中开展贴近实际、贴近生活、贴近公众的社会科学普及活动。
逐年活动指定周核对
-/
def check_6dc7fcfb8e83_9 : Rule :=
  ⟨"每年九月第三周为全省社会科学普及周，集中开展贴近实际、贴近生活、贴近公众的社会科学普及活动。", .nth, 9, 0, 3⟩
theorem rule_6dc7fcfb8e83_9 (c : Calendar) (offset : Int) :
    within check_6dc7fcfb8e83_9 c offset = some true ↔
      ∃ a b, window check_6dc7fcfb8e83_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_6dc7fcfb8e83_9 c offset
example : tests check_6dc7fcfb8e83_9 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
