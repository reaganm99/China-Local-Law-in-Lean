import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第四十七条（节选）　地方性法规的修改、废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_01bc652ff294_47 : Rule :=
  ⟨none, "地方性法规的修改、废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_01bc652ff294_47 (e : Evidence) :
    review check_01bc652ff294_47 e = expected check_01bc652ff294_47 ↔ applies check_01bc652ff294_47 e :=
  conclusion_iff check_01bc652ff294_47 e
example : tests check_01bc652ff294_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
