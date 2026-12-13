import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第五条（节选）　每年1月27日为平遥推光漆器髹饰技艺宣传日。
逐年活动日期核对
-/
def check_bee3c3390662_5 : Rule :=
  ⟨"每年1月27日为平遥推光漆器髹饰技艺宣传日。", .day, 1, 27, 0⟩
theorem rule_bee3c3390662_5 (c : Calendar) (offset : Int) :
    within check_bee3c3390662_5 c offset = some true ↔
      ∃ a b, window check_bee3c3390662_5 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_bee3c3390662_5 c offset
example : tests check_bee3c3390662_5 (26) 27 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第八条（节选）　每年5月25日为左权县红色文化遗址保护宣传日。
逐年活动日期核对
-/
def check_833689853cc3_8 : Rule :=
  ⟨"每年5月25日为左权县红色文化遗址保护宣传日。", .day, 5, 25, 0⟩
theorem rule_833689853cc3_8 (c : Calendar) (offset : Int) :
    within check_833689853cc3_8 c offset = some true ↔
      ∃ a b, window check_833689853cc3_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_833689853cc3_8 c offset
example : tests check_833689853cc3_8 (24) 25 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
