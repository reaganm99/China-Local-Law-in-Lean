import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第十条（节选）　公民应当遵守下列文明行为：（一）文明经商，诚信经营，文明服务，履行约定和法定义务，确保商品和服务质量，保障消费者合法权益；（二）自觉遵守社区、村庄公共管理规定；
列举前两项分别核对
-/
def check_52b1ad72c27d_10 : Rule :=
  ⟨"公民应当遵守下列文明行为", .must, "文明经商，诚信经营，文明服务，履行约定和法定义务，确保商品和服务质量，保障消费者合法权益", "自觉遵守社区、村庄公共管理规定"⟩
theorem rule_52b1ad72c27d_10 (e : Evidence) (i : Position) :
    review check_52b1ad72c27d_10 e i = .fulfilled ↔
    e.applies check_52b1ad72c27d_10 i (words check_52b1ad72c27d_10 i) = .yes ∧
    e.fact check_52b1ad72c27d_10 i (words check_52b1ad72c27d_10 i) = .yes :=
  positive_iff check_52b1ad72c27d_10 e i
example : tests check_52b1ad72c27d_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
