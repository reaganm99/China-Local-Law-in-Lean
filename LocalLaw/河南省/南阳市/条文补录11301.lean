import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第七条（节选）　每年5月18日为南阳企业家节，营造全社会共同尊重、关爱企业家的社会氛围和关心、支持企业发展的鲜明导向，激发和弘扬南阳企业家精神，建设对党忠诚、开放创新、治企有方、兴企有为、专业专注、视野开阔、活力十足、奉献南阳的企业家队伍，彰显和发挥企业家作用。
逐年活动日期核对
-/
def check_17ce3eecf48b_7 : Rule :=
  ⟨"每年5月18日为南阳企业家节，营造全社会共同尊重、关爱企业家的社会氛围和关心、支持企业发展的鲜明导向，激发和弘扬南阳企业家精神，建设对党忠诚、开放创新、治企有方、兴企有为、专业专注、视野开阔、活力十足、奉献南阳的企业家队伍，彰显和发挥企业家作用。", .day, 5, 18, 0⟩
theorem rule_17ce3eecf48b_7 (c : Calendar) (offset : Int) :
    within check_17ce3eecf48b_7 c offset = some true ↔
      ∃ a b, window check_17ce3eecf48b_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_17ce3eecf48b_7 c offset
example : tests check_17ce3eecf48b_7 (17) 18 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
