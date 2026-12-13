import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第七十四条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例的有关规定。
直接适用与事项核对
-/
def check_51f6c3c38542_74 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例的有关规定", true⟩
theorem rule_51f6c3c38542_74 (e : Evidence) :
    review check_51f6c3c38542_74 e = expected check_51f6c3c38542_74 ↔ applies check_51f6c3c38542_74 e :=
  conclusion_iff check_51f6c3c38542_74 e
example : tests check_51f6c3c38542_74 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
