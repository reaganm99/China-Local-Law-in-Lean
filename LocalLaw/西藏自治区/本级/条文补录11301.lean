import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第十五条（节选）　每年5月的第三周为自治区残疾人事业宣传周。
逐年活动指定周核对
-/
def check_1dfd55235607_15 : Rule :=
  ⟨"每年5月的第三周为自治区残疾人事业宣传周。", .nth, 5, 0, 3⟩
theorem rule_1dfd55235607_15 (c : Calendar) (offset : Int) :
    within check_1dfd55235607_15 c offset = some true ↔
      ∃ a b, window check_1dfd55235607_15 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_1dfd55235607_15 c offset
example : tests check_1dfd55235607_15 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第八条（节选）　每年3月5日设为自治区志愿服务活动宣传日。
逐年活动日期核对
-/
def check_4981980315b6_8 : Rule :=
  ⟨"每年3月5日设为自治区志愿服务活动宣传日。", .day, 3, 5, 0⟩
theorem rule_4981980315b6_8 (c : Calendar) (offset : Int) :
    within check_4981980315b6_8 c offset = some true ↔
      ∃ a b, window check_4981980315b6_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_4981980315b6_8 c offset
example : tests check_4981980315b6_8 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
