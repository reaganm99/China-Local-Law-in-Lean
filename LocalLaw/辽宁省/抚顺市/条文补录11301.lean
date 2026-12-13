import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第四条（节选）　每年9月第三周为抚顺市公交出行宣传周，市、县（区）人民政府集中开展对公共交通和绿色出行的宣传，鼓励和引导公众优先选择公共交通出行。
逐年活动指定周核对
-/
def check_3b5b6e0a5ba0_4 : Rule :=
  ⟨"每年9月第三周为抚顺市公交出行宣传周，市、县（区）人民政府集中开展对公共交通和绿色出行的宣传，鼓励和引导公众优先选择公共交通出行。", .nth, 9, 0, 3⟩
theorem rule_3b5b6e0a5ba0_4 (c : Calendar) (offset : Int) :
    within check_3b5b6e0a5ba0_4 c offset = some true ↔
      ∃ a b, window check_3b5b6e0a5ba0_4 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_3b5b6e0a5ba0_4 c offset
example : tests check_3b5b6e0a5ba0_4 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
