import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二条（节选）　公民、法人和其他组织在本市行政区域内从事技术交易和技术交易服务，适用本条例。
直接适用与事项核对
-/
def check_24e467591258_2 : Rule :=
  ⟨none, "公民、法人和其他组织在本市行政区域内从事技术交易和技术交易服务", .direct, "本条例", false⟩
theorem rule_24e467591258_2 (e : Evidence) :
    review check_24e467591258_2 e = expected check_24e467591258_2 ↔ applies check_24e467591258_2 e :=
  conclusion_iff check_24e467591258_2 e
example : tests check_24e467591258_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
