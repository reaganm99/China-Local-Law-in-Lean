import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第三条（节选）　每年11月1日为“玉林企业家日”，市、县（市、区）人民政府应当对优秀企业家进行荣誉激励，树立优秀企业家典型，弘扬企业家精神。
逐年活动日期核对
-/
def check_5098b20a3cfb_3 : Rule :=
  ⟨"每年11月1日为“玉林企业家日”，市、县（市、区）人民政府应当对优秀企业家进行荣誉激励，树立优秀企业家典型，弘扬企业家精神。", .day, 11, 1, 0⟩
theorem rule_5098b20a3cfb_3 (c : Calendar) (offset : Int) :
    within check_5098b20a3cfb_3 c offset = some true ↔
      ∃ a b, window check_5098b20a3cfb_3 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5098b20a3cfb_3 c offset
example : tests check_5098b20a3cfb_3 (0) 1 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
