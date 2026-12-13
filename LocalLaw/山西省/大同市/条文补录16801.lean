import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第二条（节选）　市人民代表大会常务委员会(以下简称市人大常委会)讨论、决定本市行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等方面的重大事项适用本规定。
独立分句的直接适用与事项核对
-/
def check_3a216cf20964_2 : Rule :=
  ⟨none, "市人民代表大会常务委员会(以下简称市人大常委会)讨论、决定本市行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等方面的重大事项", .direct, "本规定", false⟩
theorem rule_3a216cf20964_2 (e : Evidence) :
    review check_3a216cf20964_2 e = expected check_3a216cf20964_2 ↔ applies check_3a216cf20964_2 e :=
  conclusion_iff check_3a216cf20964_2 e
example : tests check_3a216cf20964_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二条（节选）　本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_117594f21418_2 : Rule :=
  ⟨some "本市行政区域内", "的火灾预防、扑救和相关应急救援工作", .direct, "本条例", false⟩
theorem rule_117594f21418_2 (e : Evidence) :
    review check_117594f21418_2 e = expected check_117594f21418_2 ↔ applies check_117594f21418_2 e :=
  conclusion_iff check_117594f21418_2 e
example : tests check_117594f21418_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
