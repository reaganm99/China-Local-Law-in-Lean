import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十八条（节选）　在供热设施安全保护范围内，任何单位和个人不得实施下列行为：（一）违反供热专项规划修建建筑物、构筑物及其他设施；（二）堆放易燃易爆物品，或者倾倒、排放腐蚀性液体、气体；
按共同前提逐项核对前两项归属
-/
def check_787e04958ef7_18 : Rule :=
  ⟨"在供热设施安全保护范围内，任何单位和个人不得实施下列行为", .member, "违反供热专项规划修建建筑物、构筑物及其他设施", "堆放易燃易爆物品，或者倾倒、排放腐蚀性液体、气体"⟩
theorem rule_787e04958ef7_18 (e : Evidence) (i : Position) :
    review check_787e04958ef7_18 e i = .listed ↔
    e.applies check_787e04958ef7_18 i (words check_787e04958ef7_18 i) = .yes ∧
    e.fact check_787e04958ef7_18 i (words check_787e04958ef7_18 i) = .yes :=
  positive_iff check_787e04958ef7_18 e i
example : tests check_787e04958ef7_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
