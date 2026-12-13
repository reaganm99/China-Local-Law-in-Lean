import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第九条（节选）　每年三月八日所在的周为维护妇女合法权益宣传周。
逐年活动所在周核对
-/
def check_efb3addc320f_9 : Rule :=
  ⟨"每年三月八日所在的周为维护妇女合法权益宣传周。", .week, 3, 8, 0⟩
theorem rule_efb3addc320f_9 (c : Calendar) (offset : Int) :
    within check_efb3addc320f_9 c offset = some true ↔
      ∃ a b, window check_efb3addc320f_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_efb3addc320f_9 c offset
example : tests check_efb3addc320f_9 (5) 12 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第九条（节选）　每年3月5日为本省志愿者日。
逐年活动日期核对
-/
def check_7e0768fe959d_9 : Rule :=
  ⟨"每年3月5日为本省志愿者日。", .day, 3, 5, 0⟩
theorem rule_7e0768fe959d_9 (c : Calendar) (offset : Int) :
    within check_7e0768fe959d_9 c offset = some true ↔
      ∃ a b, window check_7e0768fe959d_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_7e0768fe959d_9 c offset
example : tests check_7e0768fe959d_9 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
