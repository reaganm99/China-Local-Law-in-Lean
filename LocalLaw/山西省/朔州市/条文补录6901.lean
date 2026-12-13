import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十条（节选）　经批准后的湿地公园总体规划，不得擅自修改，
擅自行为禁止核对
-/
def check_e0fcf0415bfe_10 : Rule :=
  ⟨"经批准后的湿地公园总体规划，不得擅自", "", none, true, "修改"⟩
theorem rule_e0fcf0415bfe_10 (e : Evidence) :
    review check_e0fcf0415bfe_10 e = .triggered ↔ triggered check_e0fcf0415bfe_10 e :=
  triggered_iff check_e0fcf0415bfe_10 e
example : tests check_e0fcf0415bfe_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
