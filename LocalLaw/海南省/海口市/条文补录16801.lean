import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止和解释，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8857ef91bd5b_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止和解释", .direct, "本条例", false⟩
theorem rule_8857ef91bd5b_2 (e : Evidence) :
    review check_8857ef91bd5b_2 e = expected check_8857ef91bd5b_2 ↔ applies check_8857ef91bd5b_2 e :=
  conclusion_iff check_8857ef91bd5b_2 e
example : tests check_8857ef91bd5b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二条（节选）　本条例适用于本市主城区范围内合法建造房屋的安全管理。
独立分句的直接适用与事项核对
-/
def check_60382a2061a4_2 : Rule :=
  ⟨none, "本市主城区范围内合法建造房屋的安全管理", .direct, "本条例", false⟩
theorem rule_60382a2061a4_2 (e : Evidence) :
    review check_60382a2061a4_2 e = expected check_60382a2061a4_2 ↔ applies check_60382a2061a4_2 e :=
  conclusion_iff check_60382a2061a4_2 e
example : tests check_60382a2061a4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
