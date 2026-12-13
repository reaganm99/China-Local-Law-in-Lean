import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二条（节选）　丹东市人民代表大会（以下简称市人民代表大会）和市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止、解释地方性法规以及开展地方立法相关工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_ceb1fe453721_2 : Rule :=
  ⟨none, "丹东市人民代表大会（以下简称市人民代表大会）和市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止、解释地方性法规以及开展地方立法相关工作", .direct, "本条例", false⟩
theorem rule_ceb1fe453721_2 (e : Evidence) :
    review check_ceb1fe453721_2 e = expected check_ceb1fe453721_2 ↔ applies check_ceb1fe453721_2 e :=
  conclusion_iff check_ceb1fe453721_2 e
example : tests check_ceb1fe453721_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
