import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十一条（节选）　依法划定的城市绿线不得擅自变更，
擅自行为禁止核对
-/
def check_bd5ad874cf01_11 : Rule :=
  ⟨"依法划定的城市绿线不得擅自", "", none, true, "变更"⟩
theorem rule_bd5ad874cf01_11 (e : Evidence) :
    review check_bd5ad874cf01_11 e = .triggered ↔ triggered check_bd5ad874cf01_11 e :=
  triggered_iff check_bd5ad874cf01_11 e
example : tests check_bd5ad874cf01_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
