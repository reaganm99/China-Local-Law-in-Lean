import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十九条（节选）　限养区内养犬应当遵守下列规定:（一）个人养犬应当在住所内饲养，不得占用楼顶、楼道、架空层、绿地等物业共用部位；（二）单位养犬应当圈养或者拴养，不得携带大型犬、烈性犬外出遛犬，或者放任犬只离开本单位；
按共同前提逐项核对前两项归属
-/
def check_43cdc5e12ee2_29 : Rule :=
  ⟨"限养区内养犬应当遵守下列规定", .member, "个人养犬应当在住所内饲养，不得占用楼顶、楼道、架空层、绿地等物业共用部位", "单位养犬应当圈养或者拴养，不得携带大型犬、烈性犬外出遛犬，或者放任犬只离开本单位"⟩
theorem rule_43cdc5e12ee2_29 (e : Evidence) (i : Position) :
    review check_43cdc5e12ee2_29 e i = .listed ↔
    e.applies check_43cdc5e12ee2_29 i (words check_43cdc5e12ee2_29 i) = .yes ∧
    e.fact check_43cdc5e12ee2_29 i (words check_43cdc5e12ee2_29 i) = .yes :=
  positive_iff check_43cdc5e12ee2_29 e i
example : tests check_43cdc5e12ee2_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
