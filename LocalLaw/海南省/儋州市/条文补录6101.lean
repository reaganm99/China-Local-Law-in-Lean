import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第三条（节选）　包括：（一）书画、碑帖、器物、文献等可移动文物；（二）东坡书院、儋州故城、桄榔庵遗址、东坡井等不可移动文物；
列举前两项归类核对
-/
def check_8065ca860bdc_3 : Rule :=
  ⟨"包括", .member, "书画、碑帖、器物、文献等可移动文物", "东坡书院、儋州故城、桄榔庵遗址、东坡井等不可移动文物"⟩
theorem rule_8065ca860bdc_3 (e : Evidence) (i : Position) :
    review check_8065ca860bdc_3 e i = .listed ↔
    e.applies check_8065ca860bdc_3 i (words check_8065ca860bdc_3 i) = .yes ∧
    e.fact check_8065ca860bdc_3 i (words check_8065ca860bdc_3 i) = .yes :=
  positive_iff check_8065ca860bdc_3 e i
example : tests check_8065ca860bdc_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
