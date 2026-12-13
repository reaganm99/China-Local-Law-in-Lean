import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十五条（节选）　禁止在城镇河道管理范围从事以下活动：（一）非法采砂、采石、采矿；（二）倾倒废弃物、危险化学品和垃圾；
按共同前提逐项核对前两项归属
-/
def check_925c3ed63582_35 : Rule :=
  ⟨"禁止在城镇河道管理范围从事以下活动", .member, "非法采砂、采石、采矿", "倾倒废弃物、危险化学品和垃圾"⟩
theorem rule_925c3ed63582_35 (e : Evidence) (i : Position) :
    review check_925c3ed63582_35 e i = .listed ↔
    e.applies check_925c3ed63582_35 i (words check_925c3ed63582_35 i) = .yes ∧
    e.fact check_925c3ed63582_35 i (words check_925c3ed63582_35 i) = .yes :=
  positive_iff check_925c3ed63582_35 e i
example : tests check_925c3ed63582_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
