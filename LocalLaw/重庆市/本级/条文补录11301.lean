import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第八条（节选）　每年3月5日为本市志愿者日。
逐年活动日期核对
-/
def check_b0e86174e2ee_8 : Rule :=
  ⟨"每年3月5日为本市志愿者日。", .day, 3, 5, 0⟩
theorem rule_b0e86174e2ee_8 (c : Calendar) (offset : Int) :
    within check_b0e86174e2ee_8 c offset = some true ↔
      ∃ a b, window check_b0e86174e2ee_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_b0e86174e2ee_8 c offset
example : tests check_b0e86174e2ee_8 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第六条（节选）　每年9月5日“中华慈善日”所在周为“重庆慈善周”，相关部门、单位和慈善组织应当集中开展慈善宣传，推动慈善活动深入机关、企事业单位、城乡社区和家庭。
逐年活动所在周核对
-/
def check_ebebb7db639a_6 : Rule :=
  ⟨"每年9月5日“中华慈善日”所在周为“重庆慈善周”，相关部门、单位和慈善组织应当集中开展慈善宣传，推动慈善活动深入机关、企事业单位、城乡社区和家庭。", .week, 9, 5, 0⟩
theorem rule_ebebb7db639a_6 (c : Calendar) (offset : Int) :
    within check_ebebb7db639a_6 c offset = some true ↔
      ∃ a b, window check_ebebb7db639a_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_ebebb7db639a_6 c offset
example : tests check_ebebb7db639a_6 (2) 9 =
    [some false, some true, some true, some false, none, some true, none, none] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第八条（节选）　每年三月为本市文明行为促进月，集中开展文明行为宣传、实践活动。
逐年活动月份核对
-/
def check_5d1e7e210deb_8 : Rule :=
  ⟨"每年三月为本市文明行为促进月，集中开展文明行为宣传、实践活动。", .month, 3, 0, 0⟩
theorem rule_5d1e7e210deb_8 (c : Calendar) (offset : Int) :
    within check_5d1e7e210deb_8 c offset = some true ↔
      ∃ a b, window check_5d1e7e210deb_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5d1e7e210deb_8 c offset
example : tests check_5d1e7e210deb_8 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十三条（节选）　每年六月的第三周为本市献血宣传周。
逐年活动指定周核对
-/
def check_fb96d22bf72a_13 : Rule :=
  ⟨"每年六月的第三周为本市献血宣传周。", .nth, 6, 0, 3⟩
theorem rule_fb96d22bf72a_13 (c : Calendar) (offset : Int) :
    within check_fb96d22bf72a_13 c offset = some true ↔
      ∃ a b, window check_fb96d22bf72a_13 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_fb96d22bf72a_13 c offset
example : tests check_fb96d22bf72a_13 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
