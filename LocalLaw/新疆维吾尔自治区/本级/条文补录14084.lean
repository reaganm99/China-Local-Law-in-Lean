import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十七条（节选）　任何单位和个人不得擅自向社会发布地质灾害预报；
擅自行为禁止核对
-/
def check_0f91cdb3f4e2_17 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "向社会发布地质灾害预报"⟩
theorem rule_0f91cdb3f4e2_17 (e : Evidence) :
    review check_0f91cdb3f4e2_17 e = .triggered ↔ triggered check_0f91cdb3f4e2_17 e :=
  triggered_iff check_0f91cdb3f4e2_17 e
example : tests check_0f91cdb3f4e2_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
