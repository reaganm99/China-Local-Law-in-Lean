import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第六十四条（节选）　油料、食用植物油的安全保障工作参照适用本条例。
文内指定范围与参照适用
-/
def check_184b7bdb6999_64 : Rule :=
  ⟨none, "油料、食用植物油的安全保障工作", .byReference, "本条例", false⟩
theorem rule_184b7bdb6999_64 (e : Evidence) :
    review check_184b7bdb6999_64 e = expected check_184b7bdb6999_64 ↔ applies check_184b7bdb6999_64 e :=
  conclusion_iff check_184b7bdb6999_64 e
example : tests check_184b7bdb6999_64 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
