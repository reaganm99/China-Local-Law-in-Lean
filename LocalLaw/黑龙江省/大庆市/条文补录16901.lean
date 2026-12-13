import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十四条（节选）　下列区域，禁止[施划]{.smallcaps}设置路内停车泊位：（一）快速路和主干路的主道；（二）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
按共同前提逐项核对前两项归属
-/
def check_ca3aba27e2bb_24 : Rule :=
  ⟨"下列区域，禁止[施划]{.smallcaps}设置路内停车泊位", .member, "快速路和主干路的主道", "交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段"⟩
theorem rule_ca3aba27e2bb_24 (e : Evidence) (i : Position) :
    review check_ca3aba27e2bb_24 e i = .listed ↔
    e.applies check_ca3aba27e2bb_24 i (words check_ca3aba27e2bb_24 i) = .yes ∧
    e.fact check_ca3aba27e2bb_24 i (words check_ca3aba27e2bb_24 i) = .yes :=
  positive_iff check_ca3aba27e2bb_24 e i
example : tests check_ca3aba27e2bb_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
