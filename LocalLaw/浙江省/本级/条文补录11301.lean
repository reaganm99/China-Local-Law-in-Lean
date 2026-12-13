import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第八条（节选）　每年3月5日为浙江省志愿者日。
逐年活动日期核对
-/
def check_9333a2f21fd9_8 : Rule :=
  ⟨"每年3月5日为浙江省志愿者日。", .day, 3, 5, 0⟩
theorem rule_9333a2f21fd9_8 (c : Calendar) (offset : Int) :
    within check_9333a2f21fd9_8 c offset = some true ↔
      ∃ a b, window check_9333a2f21fd9_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_9333a2f21fd9_8 c offset
example : tests check_9333a2f21fd9_8 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第七条（节选）　每年6月为全省未成年人保护宣传月。
逐年活动月份核对
-/
def check_ccccba7c81f0_7 : Rule :=
  ⟨"每年6月为全省未成年人保护宣传月。", .month, 6, 0, 0⟩
theorem rule_ccccba7c81f0_7 (c : Calendar) (offset : Int) :
    within check_ccccba7c81f0_7 c offset = some true ↔
      ∃ a b, window check_ccccba7c81f0_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ccccba7c81f0_7 c offset
example : tests check_ccccba7c81f0_7 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第五条（节选）　每年5月8日“世界红十字日”所在周为本省“红十字博爱周”。
逐年活动所在周核对
-/
def check_2f95ac4c9517_5 : Rule :=
  ⟨"每年5月8日“世界红十字日”所在周为本省“红十字博爱周”。", .week, 5, 8, 0⟩
theorem rule_2f95ac4c9517_5 (c : Calendar) (offset : Int) :
    within check_2f95ac4c9517_5 c offset = some true ↔
      ∃ a b, window check_2f95ac4c9517_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_2f95ac4c9517_5 c offset
example : tests check_2f95ac4c9517_5 (5) 12 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
