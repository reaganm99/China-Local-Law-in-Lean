import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十八条（节选）　禁止在下列路段和区域设置道路临时停车泊位：（一）城市快速路和主干路的主道；（二）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
按共同前提逐项核对前两项归属
-/
def check_ce0b4a0c23b1_28 : Rule :=
  ⟨"禁止在下列路段和区域设置道路临时停车泊位", .member, "城市快速路和主干路的主道", "交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段"⟩
theorem rule_ce0b4a0c23b1_28 (e : Evidence) (i : Position) :
    review check_ce0b4a0c23b1_28 e i = .listed ↔
    e.applies check_ce0b4a0c23b1_28 i (words check_ce0b4a0c23b1_28 i) = .yes ∧
    e.fact check_ce0b4a0c23b1_28 i (words check_ce0b4a0c23b1_28 i) = .yes :=
  positive_iff check_ce0b4a0c23b1_28 e i
example : tests check_ce0b4a0c23b1_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
