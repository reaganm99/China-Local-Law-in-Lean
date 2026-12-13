import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十六条（节选）　禁止在下列路段和区域设置道路停车泊位：（一）城市快速路和主干路的主道；（二）交叉路口、铁路道口、急弯路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
按共同前提逐项核对前两项归属
-/
def check_69a74300a38c_16 : Rule :=
  ⟨"禁止在下列路段和区域设置道路停车泊位", .member, "城市快速路和主干路的主道", "交叉路口、铁路道口、急弯路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段"⟩
theorem rule_69a74300a38c_16 (e : Evidence) (i : Position) :
    review check_69a74300a38c_16 e i = .listed ↔
    e.applies check_69a74300a38c_16 i (words check_69a74300a38c_16 i) = .yes ∧
    e.fact check_69a74300a38c_16 i (words check_69a74300a38c_16 i) = .yes :=
  positive_iff check_69a74300a38c_16 e i
example : tests check_69a74300a38c_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
