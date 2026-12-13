import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第十八条（节选）　经依法批准的保护规划，不得擅自修改；
擅自行为禁止核对
-/
def check_906544868dc1_18 : Rule :=
  ⟨"经依法批准的保护规划，不得擅自", "", none, true, "修改"⟩
theorem rule_906544868dc1_18 (e : Evidence) :
    review check_906544868dc1_18 e = .triggered ↔ triggered check_906544868dc1_18 e :=
  triggered_iff check_906544868dc1_18 e
example : tests check_906544868dc1_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
