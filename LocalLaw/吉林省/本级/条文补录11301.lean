import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第六条（节选）　每年九月第三周为本省推广普通话和推行规范汉字宣传周。
逐年活动指定周核对
-/
def check_df63dd0f45c9_6 : Rule :=
  ⟨"每年九月第三周为本省推广普通话和推行规范汉字宣传周。", .nth, 9, 0, 3⟩
theorem rule_df63dd0f45c9_6 (c : Calendar) (offset : Int) :
    within check_df63dd0f45c9_6 c offset = some true ↔
      ∃ a b, window check_df63dd0f45c9_6 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_df63dd0f45c9_6 c offset
example : tests check_df63dd0f45c9_6 (14) 21 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
