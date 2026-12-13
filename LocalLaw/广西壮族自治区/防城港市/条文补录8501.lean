import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第二条（节选）　军犬、警犬、搜救犬以及动物园、科研机构、专业表演团体等单位饲养的特定用途犬只的管理不适用本规定。
排除适用与事项核对
-/
def check_e51e5c80cafb_2 : Rule :=
  ⟨none, "军犬、警犬、搜救犬以及动物园、科研机构、专业表演团体等单位饲养的特定用途犬只的管理", .exclude, "本规定", false⟩
theorem rule_e51e5c80cafb_2 (e : Evidence) :
    review check_e51e5c80cafb_2 e = expected check_e51e5c80cafb_2 ↔ applies check_e51e5c80cafb_2 e :=
  conclusion_iff check_e51e5c80cafb_2 e
example : tests check_e51e5c80cafb_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第二条（节选）　在本市管辖海域以及沿海陆域内从事影响海洋生态环境的活动及其监督管理，适用本规定。
直接适用与事项核对
-/
def check_0afc9aad1b2a_2 : Rule :=
  ⟨none, "在本市管辖海域以及沿海陆域内从事影响海洋生态环境的活动及其监督管理", .direct, "本规定", false⟩
theorem rule_0afc9aad1b2a_2 (e : Evidence) :
    review check_0afc9aad1b2a_2 e = expected check_0afc9aad1b2a_2 ↔ applies check_0afc9aad1b2a_2 e :=
  conclusion_iff check_0afc9aad1b2a_2 e
example : tests check_0afc9aad1b2a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
