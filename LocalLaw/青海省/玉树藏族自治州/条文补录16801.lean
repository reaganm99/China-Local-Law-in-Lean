import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二条（节选）　本州行政区域内的藏医药医疗、预防、康复、保健、产业、教育、科研、文化、对外交流与合作等活动及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1ac4fad5f85f_2 : Rule :=
  ⟨some "本州行政区域内", "的藏医药医疗、预防、康复、保健、产业、教育、科研、文化、对外交流与合作等活动及其监督管理", .direct, "本条例", false⟩
theorem rule_1ac4fad5f85f_2 (e : Evidence) :
    review check_1ac4fad5f85f_2 e = expected check_1ac4fad5f85f_2 ↔ applies check_1ac4fad5f85f_2 e :=
  conclusion_iff check_1ac4fad5f85f_2 e
example : tests check_1ac4fad5f85f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第二条（节选）　在本州行政区域内从事野生动物保护及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c31caf11170d_2 : Rule :=
  ⟨some "在本州行政区域内", "从事野生动物保护及相关活动", .direct, "本条例", false⟩
theorem rule_c31caf11170d_2 (e : Evidence) :
    review check_c31caf11170d_2 e = expected check_c31caf11170d_2 ↔ applies check_c31caf11170d_2 e :=
  conclusion_iff check_c31caf11170d_2 e
example : tests check_c31caf11170d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
