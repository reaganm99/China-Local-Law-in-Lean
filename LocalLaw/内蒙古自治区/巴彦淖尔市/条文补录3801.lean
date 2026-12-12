import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十一条（节选）　市、旗县区人民政府水行政主管部门和黄河流域管理机构核定取水单位的取水量，应当符合用水定额的要求。
符合要求核对
-/
def check_48e279dddc45_31 : Rule := ⟨"市、旗县区人民政府水行政主管部门和黄河流域管理机构核定取水单位的取水量，", none, .matchRule, "用水定额的要求",
    "用水定额的要求", [], none⟩
theorem rule_48e279dddc45_31 (e : Evidence) :
    review check_48e279dddc45_31 e = .unmet ↔ gap check_48e279dddc45_31 e :=
  gap_iff check_48e279dddc45_31 e
example : tests check_48e279dddc45_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四十条（节选）　流域内河湖、沟渠的水质应当符合水功能区划和水环境功能区划的要求。
符合要求核对
-/
def check_48e279dddc45_40 : Rule := ⟨"流域内河湖、沟渠的水质", none, .matchRule, "水功能区划和水环境功能区划的要求",
    "水功能区划和水环境功能区划的要求", [], none⟩
theorem rule_48e279dddc45_40 (e : Evidence) :
    review check_48e279dddc45_40 e = .unmet ↔ gap check_48e279dddc45_40 e :=
  gap_iff check_48e279dddc45_40 e
example : tests check_48e279dddc45_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
