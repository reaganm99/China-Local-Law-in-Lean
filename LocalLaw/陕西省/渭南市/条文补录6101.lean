import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第十二条（节选）　韩城古城的保护对象主要包括：（一）各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物；（二）历史建筑，以及尚未公布为历史建筑但具有一定建成历史、能够反映历史风貌和地方特色的传统风貌建筑；
列举前两项归类核对
-/
def check_8710586137b1_12 : Rule :=
  ⟨"韩城古城的保护对象主要包括", .member, "各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物", "历史建筑，以及尚未公布为历史建筑但具有一定建成历史、能够反映历史风貌和地方特色的传统风貌建筑"⟩
theorem rule_8710586137b1_12 (e : Evidence) (i : Position) :
    review check_8710586137b1_12 e i = .listed ↔
    e.applies check_8710586137b1_12 i (words check_8710586137b1_12 i) = .yes ∧
    e.fact check_8710586137b1_12 i (words check_8710586137b1_12 i) = .yes :=
  positive_iff check_8710586137b1_12 e i
example : tests check_8710586137b1_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
