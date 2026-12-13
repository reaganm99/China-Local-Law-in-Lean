import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第六条（节选）　每年5月27日为“安庆优化营商环境日”，着力打造一流“满宜办”营商环境品牌。
逐年活动日期核对
-/
def check_7cdc6358b6c6_6 : Rule :=
  ⟨"每年5月27日为“安庆优化营商环境日”，着力打造一流“满宜办”营商环境品牌。", .day, 5, 27, 0⟩
theorem rule_7cdc6358b6c6_6 (c : Calendar) (offset : Int) :
    within check_7cdc6358b6c6_6 c offset = some true ↔
      ∃ a b, window check_7cdc6358b6c6_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_7cdc6358b6c6_6 c offset
example : tests check_7cdc6358b6c6_6 (26) 27 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
