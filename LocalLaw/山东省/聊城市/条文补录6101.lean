import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十四条（节选）　特殊水体保护区内禁止以下行为：（一）新设、改设、扩大排污口；（二）新建、扩建对水体产生污染的建设项目或者改建建设项目增加排污量；
列举前两项禁止核对
-/
def check_c05b328b2e02_44 : Rule :=
  ⟨"特殊水体保护区内禁止以下行为", .ban, "新设、改设、扩大排污口", "新建、扩建对水体产生污染的建设项目或者改建建设项目增加排污量"⟩
theorem rule_c05b328b2e02_44 (e : Evidence) (i : Position) :
    review check_c05b328b2e02_44 e i = .prohibited ↔
    e.applies check_c05b328b2e02_44 i (words check_c05b328b2e02_44 i) = .yes ∧
    e.fact check_c05b328b2e02_44 i (words check_c05b328b2e02_44 i) = .yes :=
  positive_iff check_c05b328b2e02_44 e i
example : tests check_c05b328b2e02_44 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
