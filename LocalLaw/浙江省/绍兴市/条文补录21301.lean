import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第三十一条（节选）　本市行政区域内其他地方剧种、曲种的保护传承发展，参照适用本条例。
文内指定范围与参照适用
-/
def check_da67583dbcee_31 : Rule :=
  ⟨none, "本市行政区域内其他地方剧种、曲种的保护传承发展", .byReference, "本条例", false⟩
theorem rule_da67583dbcee_31 (e : Evidence) :
    review check_da67583dbcee_31 e = expected check_da67583dbcee_31 ↔ applies check_da67583dbcee_31 e :=
  conclusion_iff check_da67583dbcee_31 e
example : tests check_da67583dbcee_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
