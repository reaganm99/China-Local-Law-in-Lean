import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第十八条（节选）　乘客应当文明乘车，遵守下列规定：（一）不得携带易燃、易爆、有毒等危害公共安全的物品乘车；（二）不得携带影响行车安全和车内卫生的物品乘车；
按共同前提逐项核对前两项归属
-/
def check_8dfa612722eb_18 : Rule :=
  ⟨"乘客应当文明乘车，遵守下列规定", .member, "不得携带易燃、易爆、有毒等危害公共安全的物品乘车", "不得携带影响行车安全和车内卫生的物品乘车"⟩
theorem rule_8dfa612722eb_18 (e : Evidence) (i : Position) :
    review check_8dfa612722eb_18 e i = .listed ↔
    e.applies check_8dfa612722eb_18 i (words check_8dfa612722eb_18 i) = .yes ∧
    e.fact check_8dfa612722eb_18 i (words check_8dfa612722eb_18 i) = .yes :=
  positive_iff check_8dfa612722eb_18 e i
example : tests check_8dfa612722eb_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
