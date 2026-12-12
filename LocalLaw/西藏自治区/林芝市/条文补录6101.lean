import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十二条（节选）　代表团团长的主要职责是：（一）召集并主持代表团全体会议；（二）组织本代表团审议会议议案和有关报告；
列举前两项归类核对
-/
def check_bbf407120c28_12 : Rule :=
  ⟨"代表团团长的主要职责是", .member, "召集并主持代表团全体会议", "组织本代表团审议会议议案和有关报告"⟩
theorem rule_bbf407120c28_12 (e : Evidence) (i : Position) :
    review check_bbf407120c28_12 e i = .listed ↔
    e.applies check_bbf407120c28_12 i (words check_bbf407120c28_12 i) = .yes ∧
    e.fact check_bbf407120c28_12 i (words check_bbf407120c28_12 i) = .yes :=
  positive_iff check_bbf407120c28_12 e i
example : tests check_bbf407120c28_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
