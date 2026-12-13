import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第二十一条（节选）　场内经营者从事经营活动，不得有下列行为：（一）经营、使用、储存易燃易爆物品。（二）销售不符合质量安全标准的食用农产品。
按共同前提逐项核对前两项归属
-/
def check_066b49700ce5_21 : Rule :=
  ⟨"场内经营者从事经营活动，不得有下列行为", .member, "经营、使用、储存易燃易爆物品", "销售不符合质量安全标准的食用农产品"⟩
theorem rule_066b49700ce5_21 (e : Evidence) (i : Position) :
    review check_066b49700ce5_21 e i = .listed ↔
    e.applies check_066b49700ce5_21 i (words check_066b49700ce5_21 i) = .yes ∧
    e.fact check_066b49700ce5_21 i (words check_066b49700ce5_21 i) = .yes :=
  positive_iff check_066b49700ce5_21 e i
example : tests check_066b49700ce5_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
