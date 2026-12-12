import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第五条（节选）　建设工程施工应当符合下列扬尘污染防治要求：（一）施工工地围挡外围醒目位置设置公示栏，公示扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报电话、工期等信息；（二）城镇主要路段、一般路段的施工工地分别设置不低于二点五米、一点八米的硬质、连续密闭围挡或者围墙，管线敷设工程施工段的边界设置不低于一点五米的封闭式或者半封闭式围栏；
列举前两项分别核对
-/
def check_48f6f62d7d98_5 : Rule :=
  ⟨"建设工程施工应当符合下列扬尘污染防治要求", .must, "施工工地围挡外围醒目位置设置公示栏，公示扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报电话、工期等信息", "城镇主要路段、一般路段的施工工地分别设置不低于二点五米、一点八米的硬质、连续密闭围挡或者围墙，管线敷设工程施工段的边界设置不低于一点五米的封闭式或者半封闭式围栏"⟩
theorem rule_48f6f62d7d98_5 (e : Evidence) (i : Position) :
    review check_48f6f62d7d98_5 e i = .fulfilled ↔
    e.applies check_48f6f62d7d98_5 i (words check_48f6f62d7d98_5 i) = .yes ∧
    e.fact check_48f6f62d7d98_5 i (words check_48f6f62d7d98_5 i) = .yes :=
  positive_iff check_48f6f62d7d98_5 e i
example : tests check_48f6f62d7d98_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
