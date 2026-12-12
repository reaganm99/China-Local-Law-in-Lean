import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第五条（节选）　资金来源包括：（一）国家、省财政专项补助资金；（二）市、区财政预算安排的资金；
列举前两项归类核对
-/
def check_0a4f9a15755d_5 : Rule :=
  ⟨"资金来源包括", .member, "国家、省财政专项补助资金", "市、区财政预算安排的资金"⟩
theorem rule_0a4f9a15755d_5 (e : Evidence) (i : Position) :
    review check_0a4f9a15755d_5 e i = .listed ↔
    e.applies check_0a4f9a15755d_5 i (words check_0a4f9a15755d_5 i) = .yes ∧
    e.fact check_0a4f9a15755d_5 i (words check_0a4f9a15755d_5 i) = .yes :=
  positive_iff check_0a4f9a15755d_5 e i
example : tests check_0a4f9a15755d_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
