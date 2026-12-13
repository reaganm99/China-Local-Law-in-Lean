import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二条（节选）　商品小蚕生产、经营和管理等活动，适用本条例有关规定。
直接适用与事项核对
-/
def check_8917d8171631_2 : Rule :=
  ⟨none, "商品小蚕生产、经营和管理等活动", .direct, "本条例有关规定", true⟩
theorem rule_8917d8171631_2 (e : Evidence) :
    review check_8917d8171631_2 e = expected check_8917d8171631_2 ↔ applies check_8917d8171631_2 e :=
  conclusion_iff check_8917d8171631_2 e
example : tests check_8917d8171631_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
