import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十一条（节选）　每年11月为“湖北省保护野生动物宣传月”。
逐年活动月份核对
-/
def check_5354f9d80627_11 : Rule :=
  ⟨"每年11月为“湖北省保护野生动物宣传月”。", .month, 11, 0, 0⟩
theorem rule_5354f9d80627_11 (c : Calendar) (offset : Int) :
    within check_5354f9d80627_11 c offset = some true ↔
      ∃ a b, window check_5354f9d80627_11 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5354f9d80627_11 c offset
example : tests check_5354f9d80627_11 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第七条（节选）　每年5月15日国际家庭日所在周为本省家庭教育宣传周，开展家庭教育相关宣传活动。
逐年活动所在周核对
-/
def check_ab603a8d45d2_7 : Rule :=
  ⟨"每年5月15日国际家庭日所在周为本省家庭教育宣传周，开展家庭教育相关宣传活动。", .week, 5, 15, 0⟩
theorem rule_ab603a8d45d2_7 (c : Calendar) (offset : Int) :
    within check_ab603a8d45d2_7 c offset = some true ↔
      ∃ a b, window check_ab603a8d45d2_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ab603a8d45d2_7 c offset
example : tests check_ab603a8d45d2_7 (12) 19 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第六条（节选）　每年5月8日“世界红十字日”所在的周为本省“红十字博爱周”，集中开展红十字博爱公益活动。
逐年活动所在周核对
-/
def check_0bf31ff8f023_6 : Rule :=
  ⟨"每年5月8日“世界红十字日”所在的周为本省“红十字博爱周”，集中开展红十字博爱公益活动。", .week, 5, 8, 0⟩
theorem rule_0bf31ff8f023_6 (c : Calendar) (offset : Int) :
    within check_0bf31ff8f023_6 c offset = some true ↔
      ∃ a b, window check_0bf31ff8f023_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_0bf31ff8f023_6 c offset
example : tests check_0bf31ff8f023_6 (5) 12 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

end LocalLaw.Supplement
