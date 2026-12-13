import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文节选
第十条（节选）　在饮用水水源一级、二级保护区有以下行为的，按照下列规定处理：（一）经营餐饮业的，由生态环境部门责令停业；拒不停业的，没收专门用于经营餐饮业的设施、工具等财物，可以并处二万元以上十万元以下的罚款。（二）从事网箱、拦网养殖的，由生态环境部门责令停止违法行为；拒不改正的，没收养殖设施、工具；在饮用水水源一级保护区内从事上述活动的，并处二万元以上十万元以下的罚款。
按共同前提逐项核对前两项归属
-/
def check_e5d9c831fa02_10 : Rule :=
  ⟨"在饮用水水源一级、二级保护区有以下行为的，按照下列规定处理", .member, "经营餐饮业的，由生态环境部门责令停业；拒不停业的，没收专门用于经营餐饮业的设施、工具等财物，可以并处二万元以上十万元以下的罚款", "从事网箱、拦网养殖的，由生态环境部门责令停止违法行为；拒不改正的，没收养殖设施、工具；在饮用水水源一级保护区内从事上述活动的，并处二万元以上十万元以下的罚款"⟩
theorem rule_e5d9c831fa02_10 (e : Evidence) (i : Position) :
    review check_e5d9c831fa02_10 e i = .listed ↔
    e.applies check_e5d9c831fa02_10 i (words check_e5d9c831fa02_10 i) = .yes ∧
    e.fact check_e5d9c831fa02_10 i (words check_e5d9c831fa02_10 i) = .yes :=
  positive_iff check_e5d9c831fa02_10 e i
example : tests check_e5d9c831fa02_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
