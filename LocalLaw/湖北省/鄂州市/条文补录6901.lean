import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第九条（节选）　湖泊保护规划不得擅自修改，
擅自行为禁止核对
-/
def check_2def3514f422_9 : Rule :=
  ⟨"湖泊保护规划不得擅自", "", none, true, "修改"⟩
theorem rule_2def3514f422_9 (e : Evidence) :
    review check_2def3514f422_9 e = .triggered ↔ triggered check_2def3514f422_9 e :=
  triggered_iff check_2def3514f422_9 e
example : tests check_2def3514f422_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
