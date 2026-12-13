import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二条（节选）　本条例适用于本市行政区域内的各类企业、个体经济组织以及民办非企业单位（以下统称用人单位）和与之形成劳动关系的劳动者；
独立分句的直接适用与事项核对
-/
def check_14d503fd401a_2 : Rule :=
  ⟨some "本市行政区域内", "的各类企业、个体经济组织以及民办非企业单位（以下统称用人单位）和与之形成劳动关系的劳动者", .direct, "本条例", false⟩
theorem rule_14d503fd401a_2 (e : Evidence) :
    review check_14d503fd401a_2 e = expected check_14d503fd401a_2 ↔ applies check_14d503fd401a_2 e :=
  conclusion_iff check_14d503fd401a_2 e
example : tests check_14d503fd401a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
