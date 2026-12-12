import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十一条（节选）　见义勇为专项资金来源包括：（一）政府财政拨款；（二）社会捐赠；
列举前两项归类核对
-/
def check_510a1c28f8af_21 : Rule :=
  ⟨"见义勇为专项资金来源包括", .member, "政府财政拨款", "社会捐赠"⟩
theorem rule_510a1c28f8af_21 (e : Evidence) (i : Position) :
    review check_510a1c28f8af_21 e i = .listed ↔
    e.applies check_510a1c28f8af_21 i (words check_510a1c28f8af_21 i) = .yes ∧
    e.fact check_510a1c28f8af_21 i (words check_510a1c28f8af_21 i) = .yes :=
  positive_iff check_510a1c28f8af_21 e i
example : tests check_510a1c28f8af_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
