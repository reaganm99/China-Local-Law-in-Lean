import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第六十七条（节选）　自治州人民代表大会及其常务委员会作出有关地方性法规、自治条例和单行条例问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_5618bb46c001_67 : Rule :=
  ⟨none, "自治州人民代表大会及其常务委员会作出有关地方性法规、自治条例和单行条例问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_5618bb46c001_67 (e : Evidence) :
    review check_5618bb46c001_67 e = expected check_5618bb46c001_67 ↔ applies check_5618bb46c001_67 e :=
  conclusion_iff check_5618bb46c001_67 e
example : tests check_5618bb46c001_67 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第二条（节选）　本条例适用于北庭故城遗址的保护、管理和利用。
直接适用与事项核对
-/
def check_557ac8777303_2 : Rule :=
  ⟨none, "北庭故城遗址的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_557ac8777303_2 (e : Evidence) :
    review check_557ac8777303_2 e = expected check_557ac8777303_2 ↔ applies check_557ac8777303_2 e :=
  conclusion_iff check_557ac8777303_2 e
example : tests check_557ac8777303_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二条（节选）　天山天池风景名胜区的规划发展、保护利用和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_0ca042374963_2 : Rule :=
  ⟨none, "天山天池风景名胜区的规划发展、保护利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_0ca042374963_2 (e : Evidence) :
    review check_0ca042374963_2 e = expected check_0ca042374963_2 ↔ applies check_0ca042374963_2 e :=
  conclusion_iff check_0ca042374963_2 e
example : tests check_0ca042374963_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
