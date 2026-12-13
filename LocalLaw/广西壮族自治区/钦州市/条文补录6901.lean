import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十八条（节选）　历史文化街区内街道、巷子等的传统名称不得擅自变更。
擅自行为禁止核对
-/
def check_c2d1111a3d47_28 : Rule :=
  ⟨"历史文化街区内街道、巷子等的传统名称不得擅自", "", none, true, "变更"⟩
theorem rule_c2d1111a3d47_28 (e : Evidence) :
    review check_c2d1111a3d47_28 e = .triggered ↔ triggered check_c2d1111a3d47_28 e :=
  triggered_iff check_c2d1111a3d47_28 e
example : tests check_c2d1111a3d47_28 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
