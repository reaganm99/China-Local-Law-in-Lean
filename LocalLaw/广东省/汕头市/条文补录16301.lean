import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第二十五条（节选）　电力行政主管部门对有下列窃电情形之一的，应当受理，并指派电力监督检查人员调查处理：（一）用户或群众举报的；（二）供电企业提请处理的；
按引导语核对前两项的归属
-/
def check_a2babab9d3f5_25 : Rule :=
  ⟨"电力行政主管部门对有下列窃电情形之一的，应当受理，并指派电力监督检查人员调查处理", .member, "用户或群众举报的", "供电企业提请处理的"⟩
theorem rule_a2babab9d3f5_25 (e : Evidence) (i : Position) :
    review check_a2babab9d3f5_25 e i = .listed ↔
    e.applies check_a2babab9d3f5_25 i (words check_a2babab9d3f5_25 i) = .yes ∧
    e.fact check_a2babab9d3f5_25 i (words check_a2babab9d3f5_25 i) = .yes :=
  positive_iff check_a2babab9d3f5_25 e i
example : tests check_a2babab9d3f5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
