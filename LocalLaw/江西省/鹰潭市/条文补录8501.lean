import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第二条（节选）　江西阳际峰保护区的保护和管理等相关活动，适用本条例。
直接适用与事项核对
-/
def check_af16bb8c4a13_2 : Rule :=
  ⟨none, "江西阳际峰保护区的保护和管理等相关活动", .direct, "本条例", false⟩
theorem rule_af16bb8c4a13_2 (e : Evidence) :
    review check_af16bb8c4a13_2 e = expected check_af16bb8c4a13_2 ↔ applies check_af16bb8c4a13_2 e :=
  conclusion_iff check_af16bb8c4a13_2 e
example : tests check_af16bb8c4a13_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第二条（节选）　本规定适用于大上清宫遗址的保护、管理、利用等活动。
直接适用与事项核对
-/
def check_af2cd6381c2d_2 : Rule :=
  ⟨none, "大上清宫遗址的保护、管理、利用等活动", .direct, "本规定", false⟩
theorem rule_af2cd6381c2d_2 (e : Evidence) :
    review check_af2cd6381c2d_2 e = expected check_af2cd6381c2d_2 ↔ applies check_af2cd6381c2d_2 e :=
  conclusion_iff check_af2cd6381c2d_2 e
example : tests check_af2cd6381c2d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
