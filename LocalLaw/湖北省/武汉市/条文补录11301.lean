import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第九条（节选）　每年三月为本市志愿服务主题活动月。
逐年活动月份核对
-/
def check_365b5dc7a592_9 : Rule :=
  ⟨"每年三月为本市志愿服务主题活动月。", .month, 3, 0, 0⟩
theorem rule_365b5dc7a592_9 (c : Calendar) (offset : Int) :
    within check_365b5dc7a592_9 c offset = some true ↔
      ∃ a b, window check_365b5dc7a592_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_365b5dc7a592_9 c offset
example : tests check_365b5dc7a592_9 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第八条（节选）　每年十一月第二周为本市全民终身学习活动周。
逐年活动指定周核对
-/
def check_f4d256f462ea_8 : Rule :=
  ⟨"每年十一月第二周为本市全民终身学习活动周。", .nth, 11, 0, 2⟩
theorem rule_f4d256f462ea_8 (c : Calendar) (offset : Int) :
    within check_f4d256f462ea_8 c offset = some true ↔
      ∃ a b, window check_f4d256f462ea_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_f4d256f462ea_8 c offset
example : tests check_f4d256f462ea_8 (7) 14 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
