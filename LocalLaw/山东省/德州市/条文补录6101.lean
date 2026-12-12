import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第八条（节选）　引黄干渠的管理范围按照有关法律、法规的规定确定，具体包括：（一）已完成不动产登记的，以登记的土地使用权权属范围为准；（二）未完成不动产登记的，以市人民政府划定并公布的范围为准。
列举前两项归类核对
-/
def check_84f50167c1c4_8 : Rule :=
  ⟨"引黄干渠的管理范围按照有关法律、法规的规定确定，具体包括", .member, "已完成不动产登记的，以登记的土地使用权权属范围为准", "未完成不动产登记的，以市人民政府划定并公布的范围为准"⟩
theorem rule_84f50167c1c4_8 (e : Evidence) (i : Position) :
    review check_84f50167c1c4_8 e i = .listed ↔
    e.applies check_84f50167c1c4_8 i (words check_84f50167c1c4_8 i) = .yes ∧
    e.fact check_84f50167c1c4_8 i (words check_84f50167c1c4_8 i) = .yes :=
  positive_iff check_84f50167c1c4_8 e i
example : tests check_84f50167c1c4_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
