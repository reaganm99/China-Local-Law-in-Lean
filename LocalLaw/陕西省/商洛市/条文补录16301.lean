import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十七条（节选）　禁止从事下列危及城市排水设施安全的行为：（一）盗窃、毁坏排水井盖、井篦、阀门、管道等排水设施；（二）擅自拆卸、移动和穿凿排水设施；
按引导语核对前两项禁止事项
-/
def check_25738959af5e_27 : Rule :=
  ⟨"禁止从事下列危及城市排水设施安全的行为", .ban, "盗窃、毁坏排水井盖、井篦、阀门、管道等排水设施", "擅自拆卸、移动和穿凿排水设施"⟩
theorem rule_25738959af5e_27 (e : Evidence) (i : Position) :
    review check_25738959af5e_27 e i = .prohibited ↔
    e.applies check_25738959af5e_27 i (words check_25738959af5e_27 i) = .yes ∧
    e.fact check_25738959af5e_27 i (words check_25738959af5e_27 i) = .yes :=
  positive_iff check_25738959af5e_27 e i
example : tests check_25738959af5e_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
