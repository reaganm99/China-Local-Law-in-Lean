import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第十七条（节选）　公民应当自觉遵守下列公共交通行为规范：（一）驾驶机动车不随意变道，通过路口减速行驶，经过人行横道礼让行人；（二）驾驶非机动车遵照交通信号行驶，不违反规定载人载物，不逆向行驶，不超速行驶，不超越停车线，不占用斑马线；
列举前两项分别核对
-/
def check_da58e444018b_17 : Rule :=
  ⟨"公民应当自觉遵守下列公共交通行为规范", .must, "驾驶机动车不随意变道，通过路口减速行驶，经过人行横道礼让行人", "驾驶非机动车遵照交通信号行驶，不违反规定载人载物，不逆向行驶，不超速行驶，不超越停车线，不占用斑马线"⟩
theorem rule_da58e444018b_17 (e : Evidence) (i : Position) :
    review check_da58e444018b_17 e i = .fulfilled ↔
    e.applies check_da58e444018b_17 i (words check_da58e444018b_17 i) = .yes ∧
    e.fact check_da58e444018b_17 i (words check_da58e444018b_17 i) = .yes :=
  positive_iff check_da58e444018b_17 e i
example : tests check_da58e444018b_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
