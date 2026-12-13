import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第八十条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例。
直接适用与事项核对
-/
def check_b49fe23c210b_80 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例", false⟩
theorem rule_b49fe23c210b_80 (e : Evidence) :
    review check_b49fe23c210b_80 e = expected check_b49fe23c210b_80 ↔ applies check_b49fe23c210b_80 e :=
  conclusion_iff check_b49fe23c210b_80 e
example : tests check_b49fe23c210b_80 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第二条（节选）　本市行政区域城市（含建制镇）规划区内城市绿化的规划、建设、保护和管理适用本条例。
直接适用与事项核对
-/
def check_e84057daca7b_2 : Rule :=
  ⟨none, "本市行政区域城市（含建制镇）规划区内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_e84057daca7b_2 (e : Evidence) :
    review check_e84057daca7b_2 e = expected check_e84057daca7b_2 ↔ applies check_e84057daca7b_2 e :=
  conclusion_iff check_e84057daca7b_2 e
example : tests check_e84057daca7b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
