import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第九条（节选）　经批准的现代山地特色高效农业发展规划不得擅自变更。
擅自行为禁止核对
-/
def check_6e353f3c5383_9 : Rule :=
  ⟨"经批准的现代山地特色高效农业发展规划不得擅自", "", none, true, "变更"⟩
theorem rule_6e353f3c5383_9 (e : Evidence) :
    review check_6e353f3c5383_9 e = .triggered ↔ triggered check_6e353f3c5383_9 e :=
  triggered_iff check_6e353f3c5383_9 e
example : tests check_6e353f3c5383_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
