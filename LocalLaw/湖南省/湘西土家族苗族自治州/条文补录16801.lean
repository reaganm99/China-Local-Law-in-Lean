import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第二条（节选）　本条例适用于湘西世界地质公园（以下简称世界地质公园）内地质遗迹、地貌景观及其他自然和文化遗产的保护、管理、利用等活动。
独立分句的直接适用与事项核对
-/
def check_da424802ed23_2 : Rule :=
  ⟨none, "湘西世界地质公园（以下简称世界地质公园）内地质遗迹、地貌景观及其他自然和文化遗产的保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_da424802ed23_2 (e : Evidence) :
    review check_da424802ed23_2 e = expected check_da424802ed23_2 ↔ applies check_da424802ed23_2 e :=
  conclusion_iff check_da424802ed23_2 e
example : tests check_da424802ed23_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第二条（节选）　湘西土家族苗族自治州（以下简称州）人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_01bc652ff294_2 : Rule :=
  ⟨none, "湘西土家族苗族自治州（以下简称州）人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动", .direct, "本条例", false⟩
theorem rule_01bc652ff294_2 (e : Evidence) :
    review check_01bc652ff294_2 e = expected check_01bc652ff294_2 ↔ applies check_01bc652ff294_2 e :=
  conclusion_iff check_01bc652ff294_2 e
example : tests check_01bc652ff294_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第二条（节选）　本条例适用于本行政区域内生物多样性的保护、利用和管理等活动。
独立分句的直接适用与事项核对
-/
def check_a95818d1caca_2 : Rule :=
  ⟨none, "本行政区域内生物多样性的保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_a95818d1caca_2 (e : Evidence) :
    review check_a95818d1caca_2 e = expected check_a95818d1caca_2 ↔ applies check_a95818d1caca_2 e :=
  conclusion_iff check_a95818d1caca_2 e
example : tests check_a95818d1caca_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
