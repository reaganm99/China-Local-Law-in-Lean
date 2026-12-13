import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十五条（节选）　除法律法规另有规定外，统万城遗址保护范围内禁止下列行为：（一）在文物及其保护设施上刻划、涂污、张贴、攀登、踩踏等；（二）排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全、破坏生态环境的行为；
按引导语核对前两项的归属
-/
def check_e57a31b82af3_15 : Rule :=
  ⟨"除法律法规另有规定外，统万城遗址保护范围内禁止下列行为", .member, "在文物及其保护设施上刻划、涂污、张贴、攀登、踩踏等", "排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全、破坏生态环境的行为"⟩
theorem rule_e57a31b82af3_15 (e : Evidence) (i : Position) :
    review check_e57a31b82af3_15 e i = .listed ↔
    e.applies check_e57a31b82af3_15 i (words check_e57a31b82af3_15 i) = .yes ∧
    e.fact check_e57a31b82af3_15 i (words check_e57a31b82af3_15 i) = .yes :=
  positive_iff check_e57a31b82af3_15 e i
example : tests check_e57a31b82af3_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
