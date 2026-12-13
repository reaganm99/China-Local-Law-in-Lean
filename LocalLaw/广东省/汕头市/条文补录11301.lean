import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十三条（节选）　为弘扬志愿服务精神，体现对青年志愿者的人文关怀，将每年3月5日设立为汕头市青年志愿者日。
逐年活动日期核对
-/
def check_5c67d4ab7ea2_33 : Rule :=
  ⟨"为弘扬志愿服务精神，体现对青年志愿者的人文关怀，将每年3月5日设立为汕头市青年志愿者日。", .day, 3, 5, 0⟩
theorem rule_5c67d4ab7ea2_33 (c : Calendar) (offset : Int) :
    within check_5c67d4ab7ea2_33 c offset = some true ↔
      ∃ a b, window check_5c67d4ab7ea2_33 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5c67d4ab7ea2_33 c offset
example : tests check_5c67d4ab7ea2_33 (4) 5 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
