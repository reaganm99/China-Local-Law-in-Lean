import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二条（节选）　本省行政区域内外来物种的引入、监测、防治及其监督管理等活动，适用本条例。
文内指定范围与直接适用
-/
def check_a23e6517915b_2 : Rule :=
  ⟨none, "本省行政区域内外来物种的引入、监测、防治及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_a23e6517915b_2 (e : Evidence) :
    review check_a23e6517915b_2 e = expected check_a23e6517915b_2 ↔ applies check_a23e6517915b_2 e :=
  conclusion_iff check_a23e6517915b_2 e
example : tests check_a23e6517915b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
