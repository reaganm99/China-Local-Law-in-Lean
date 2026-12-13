import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十九条（节选）　禁止擅自改建、扩建、迁移、拆除不可移动红色资源。
擅自行为禁止核对
-/
def check_2f393b72f51d_19 : Rule :=
  ⟨"禁止擅自", "", none, true, "改建、扩建、迁移、拆除不可移动红色资源"⟩
theorem rule_2f393b72f51d_19 (e : Evidence) :
    review check_2f393b72f51d_19 e = .triggered ↔ triggered check_2f393b72f51d_19 e :=
  triggered_iff check_2f393b72f51d_19 e
example : tests check_2f393b72f51d_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
