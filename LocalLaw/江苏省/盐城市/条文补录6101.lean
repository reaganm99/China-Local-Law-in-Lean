import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三条（节选）　主要包括：（一）重要事件遗址；（二）重要机构旧址；
列举前两项归类核对
-/
def check_5af94f86c7f5_3 : Rule :=
  ⟨"主要包括", .member, "重要事件遗址", "重要机构旧址"⟩
theorem rule_5af94f86c7f5_3 (e : Evidence) (i : Position) :
    review check_5af94f86c7f5_3 e i = .listed ↔
    e.applies check_5af94f86c7f5_3 i (words check_5af94f86c7f5_3 i) = .yes ∧
    e.fact check_5af94f86c7f5_3 i (words check_5af94f86c7f5_3 i) = .yes :=
  positive_iff check_5af94f86c7f5_3 e i
example : tests check_5af94f86c7f5_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
