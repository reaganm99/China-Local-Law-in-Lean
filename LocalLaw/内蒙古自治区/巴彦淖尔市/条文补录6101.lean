import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第八条（节选）　负责管理阴山岩画的机构，其主要职责是：（一）贯彻落实有关法律法规和政策；（二）提出阴山岩画保护利用的科学建议；
列举前两项归类核对
-/
def check_fdd9be111385_8 : Rule :=
  ⟨"负责管理阴山岩画的机构，其主要职责是", .member, "贯彻落实有关法律法规和政策", "提出阴山岩画保护利用的科学建议"⟩
theorem rule_fdd9be111385_8 (e : Evidence) (i : Position) :
    review check_fdd9be111385_8 e i = .listed ↔
    e.applies check_fdd9be111385_8 i (words check_fdd9be111385_8 i) = .yes ∧
    e.fact check_fdd9be111385_8 i (words check_fdd9be111385_8 i) = .yes :=
  positive_iff check_fdd9be111385_8 e i
example : tests check_fdd9be111385_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
