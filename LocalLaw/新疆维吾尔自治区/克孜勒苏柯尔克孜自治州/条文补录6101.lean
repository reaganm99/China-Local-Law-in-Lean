import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第九条（节选）　代表团团长主要职责：（一）召集并主持代表团全体会议；（二）组织本代表团审议会议议案和有关报告；
列举前两项归类核对
-/
def check_073362df1073_9 : Rule :=
  ⟨"代表团团长主要职责", .member, "召集并主持代表团全体会议", "组织本代表团审议会议议案和有关报告"⟩
theorem rule_073362df1073_9 (e : Evidence) (i : Position) :
    review check_073362df1073_9 e i = .listed ↔
    e.applies check_073362df1073_9 i (words check_073362df1073_9 i) = .yes ∧
    e.fact check_073362df1073_9 i (words check_073362df1073_9 i) = .yes :=
  positive_iff check_073362df1073_9 e i
example : tests check_073362df1073_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
