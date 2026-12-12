import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十四条（节选）　历史建筑保护经费的来源包括：（一）上级财政拨付的资金；（二）本级财政预算安排的资金；
列举前两项归类核对
-/
def check_1df13cb0f7ea_24 : Rule :=
  ⟨"历史建筑保护经费的来源包括", .member, "上级财政拨付的资金", "本级财政预算安排的资金"⟩
theorem rule_1df13cb0f7ea_24 (e : Evidence) (i : Position) :
    review check_1df13cb0f7ea_24 e i = .listed ↔
    e.applies check_1df13cb0f7ea_24 i (words check_1df13cb0f7ea_24 i) = .yes ∧
    e.fact check_1df13cb0f7ea_24 i (words check_1df13cb0f7ea_24 i) = .yes :=
  positive_iff check_1df13cb0f7ea_24 e i
example : tests check_1df13cb0f7ea_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
