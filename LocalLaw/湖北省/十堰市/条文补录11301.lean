import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十条（节选）　每年的9月15日为武当山世界文化遗产保护日暨武当山古建筑群保护宣传日。
逐年活动日期核对
-/
def check_9e6c0abf6ecb_10 : Rule :=
  ⟨"每年的9月15日为武当山世界文化遗产保护日暨武当山古建筑群保护宣传日。", .day, 9, 15, 0⟩
theorem rule_9e6c0abf6ecb_10 (c : Calendar) (offset : Int) :
    within check_9e6c0abf6ecb_10 c offset = some true ↔
      ∃ a b, window check_9e6c0abf6ecb_10 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_9e6c0abf6ecb_10 c offset
example : tests check_9e6c0abf6ecb_10 (14) 15 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第七条（节选）　每年12月12日为十堰市生态文明日。
逐年活动日期核对
-/
def check_c55f873407d4_7 : Rule :=
  ⟨"每年12月12日为十堰市生态文明日。", .day, 12, 12, 0⟩
theorem rule_c55f873407d4_7 (c : Calendar) (offset : Int) :
    within check_c55f873407d4_7 c offset = some true ↔
      ∃ a b, window check_c55f873407d4_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_c55f873407d4_7 c offset
example : tests check_c55f873407d4_7 (11) 12 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
