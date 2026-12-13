import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第十七条（节选）　每年6月30日为住房公积金存款的结息日，结息后利息转入本金。
逐年活动日期核对
-/
def check_6ea5e7686920_17 : Rule :=
  ⟨"每年6月30日为住房公积金存款的结息日，结息后利息转入本金。", .day, 6, 30, 0⟩
theorem rule_6ea5e7686920_17 (c : Calendar) (offset : Int) :
    within check_6ea5e7686920_17 c offset = some true ↔
      ∃ a b, window check_6ea5e7686920_17 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_6ea5e7686920_17 c offset
example : tests check_6ea5e7686920_17 (29) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十九条（节选）　每年3月5日为沈阳市志愿者日。
逐年活动日期核对
-/
def check_f4a13763b3db_29 : Rule :=
  ⟨"每年3月5日为沈阳市志愿者日。", .day, 3, 5, 0⟩
theorem rule_f4a13763b3db_29 (c : Calendar) (offset : Int) :
    within check_f4a13763b3db_29 c offset = some true ↔
      ∃ a b, window check_f4a13763b3db_29 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_f4a13763b3db_29 c offset
example : tests check_f4a13763b3db_29 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第九条（节选）　每年六月为本市无偿献血宣传月。
逐年活动月份核对
-/
def check_ba83d0091929_9 : Rule :=
  ⟨"每年六月为本市无偿献血宣传月。", .month, 6, 0, 0⟩
theorem rule_ba83d0091929_9 (c : Calendar) (offset : Int) :
    within check_ba83d0091929_9 c offset = some true ↔
      ∃ a b, window check_ba83d0091929_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ba83d0091929_9 c offset
example : tests check_ba83d0091929_9 (0) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
