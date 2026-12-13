import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十条（节选）　公民应当遵守下列公共环境卫生行为规范:（一）不随地吐痰、便溺；（二）文明如厕，维护公共厕所卫生清洁；
按引导语核对前两项义务
-/
def check_fadb820f5d6d_10 : Rule :=
  ⟨"公民应当遵守下列公共环境卫生行为规范", .must, "不随地吐痰、便溺", "文明如厕，维护公共厕所卫生清洁"⟩
theorem rule_fadb820f5d6d_10 (e : Evidence) (i : Position) :
    review check_fadb820f5d6d_10 e i = .fulfilled ↔
    e.applies check_fadb820f5d6d_10 i (words check_fadb820f5d6d_10 i) = .yes ∧
    e.fact check_fadb820f5d6d_10 i (words check_fadb820f5d6d_10 i) = .yes :=
  positive_iff check_fadb820f5d6d_10 e i
example : tests check_fadb820f5d6d_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
