import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第六十条（节选）　未作规定的，适用本条例。
直接适用与事项核对
-/
def check_0549520b35d8_60 : Rule :=
  ⟨none, "未作规定的", .direct, "本条例", false⟩
theorem rule_0549520b35d8_60 (e : Evidence) :
    review check_0549520b35d8_60 e = expected check_0549520b35d8_60 ↔ applies check_0549520b35d8_60 e :=
  conclusion_iff check_0549520b35d8_60 e
example : tests check_0549520b35d8_60 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
