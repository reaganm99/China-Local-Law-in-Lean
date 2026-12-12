import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第六条（节选）　左江花山岩画文化景观保护管理机构的主要职责是：（一）贯彻执行有关法律、法规和政策；（二）组织实施左江花山岩画文化景观保护管理总体规划；
列举前两项归类核对
-/
def check_99fabc6ed951_6 : Rule :=
  ⟨"左江花山岩画文化景观保护管理机构的主要职责是", .member, "贯彻执行有关法律、法规和政策", "组织实施左江花山岩画文化景观保护管理总体规划"⟩
theorem rule_99fabc6ed951_6 (e : Evidence) (i : Position) :
    review check_99fabc6ed951_6 e i = .listed ↔
    e.applies check_99fabc6ed951_6 i (words check_99fabc6ed951_6 i) = .yes ∧
    e.fact check_99fabc6ed951_6 i (words check_99fabc6ed951_6 i) = .yes :=
  positive_iff check_99fabc6ed951_6 e i
example : tests check_99fabc6ed951_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
