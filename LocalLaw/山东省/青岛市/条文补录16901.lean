import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十七条（节选）　乘客有下列情形之一的，出租汽车驾驶员有权拒绝或者终止提供营运服务:（一）携带易燃、易爆、有毒危险品或者违禁品、宠物以及可能污损车辆的物品乘车的；（二）不告知目的地或者前往目的地所经道路无法行驶的；
按共同前提逐项核对前两项归属
-/
def check_ad6801cd932a_27 : Rule :=
  ⟨"乘客有下列情形之一的，出租汽车驾驶员有权拒绝或者终止提供营运服务", .member, "携带易燃、易爆、有毒危险品或者违禁品、宠物以及可能污损车辆的物品乘车的", "不告知目的地或者前往目的地所经道路无法行驶的"⟩
theorem rule_ad6801cd932a_27 (e : Evidence) (i : Position) :
    review check_ad6801cd932a_27 e i = .listed ↔
    e.applies check_ad6801cd932a_27 i (words check_ad6801cd932a_27 i) = .yes ∧
    e.fact check_ad6801cd932a_27 i (words check_ad6801cd932a_27 i) = .yes :=
  positive_iff check_ad6801cd932a_27 e i
example : tests check_ad6801cd932a_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
