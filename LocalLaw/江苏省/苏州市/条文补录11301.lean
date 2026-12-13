import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第九条（节选）　每年7月21日为苏州企业家日，共同营造亲商安商的社会氛围，激发和弘扬企业家精神，彰显和发挥企业家作用。
逐年活动日期核对
-/
def check_2395f509a9ed_9 : Rule :=
  ⟨"每年7月21日为苏州企业家日，共同营造亲商安商的社会氛围，激发和弘扬企业家精神，彰显和发挥企业家作用。", .day, 7, 21, 0⟩
theorem rule_2395f509a9ed_9 (c : Calendar) (offset : Int) :
    within check_2395f509a9ed_9 c offset = some true ↔
      ∃ a b, window check_2395f509a9ed_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_2395f509a9ed_9 c offset
example : tests check_2395f509a9ed_9 (20) 21 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第七条（节选）　每年8月8日为本市体育健身日。
逐年活动日期核对
-/
def check_36d476ebea05_7 : Rule :=
  ⟨"每年8月8日为本市体育健身日。", .day, 8, 8, 0⟩
theorem rule_36d476ebea05_7 (c : Calendar) (offset : Int) :
    within check_36d476ebea05_7 c offset = some true ↔
      ∃ a b, window check_36d476ebea05_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_36d476ebea05_7 c offset
example : tests check_36d476ebea05_7 (7) 8 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第六条（节选）　每年十月第三周为本市全民终身学习活动周。
逐年活动指定周核对
-/
def check_20e22f94e454_6 : Rule :=
  ⟨"每年十月第三周为本市全民终身学习活动周。", .nth, 10, 0, 3⟩
theorem rule_20e22f94e454_6 (c : Calendar) (offset : Int) :
    within check_20e22f94e454_6 c offset = some true ↔
      ∃ a b, window check_20e22f94e454_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_20e22f94e454_6 c offset
example : tests check_20e22f94e454_6 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
