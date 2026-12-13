import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_2dca31dee04a_61 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_2dca31dee04a_61 (e : Evidence) :
    review check_2dca31dee04a_61 e = expected check_2dca31dee04a_61 ↔ applies check_2dca31dee04a_61 e :=
  conclusion_iff check_2dca31dee04a_61 e
example : tests check_2dca31dee04a_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二条（节选）　本条例适用于对本市行政区域内市场主体的政务服务、公共服务和法治保障等工作。
直接适用与事项核对
-/
def check_72e00d8bb50e_2 : Rule :=
  ⟨none, "对本市行政区域内市场主体的政务服务、公共服务和法治保障等工作", .direct, "本条例", false⟩
theorem rule_72e00d8bb50e_2 (e : Evidence) :
    review check_72e00d8bb50e_2 e = expected check_72e00d8bb50e_2 ↔ applies check_72e00d8bb50e_2 e :=
  conclusion_iff check_72e00d8bb50e_2 e
example : tests check_72e00d8bb50e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
