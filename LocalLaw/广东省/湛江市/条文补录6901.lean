import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十二条（节选）　公园管理用房不得擅自改变使用性质，
擅自行为禁止核对
-/
def check_ef5102b19337_22 : Rule :=
  ⟨"公园管理用房不得擅自", "", none, true, "改变使用性质"⟩
theorem rule_ef5102b19337_22 (e : Evidence) :
    review check_ef5102b19337_22 e = .triggered ↔ triggered check_ef5102b19337_22 e :=
  triggered_iff check_ef5102b19337_22 e
example : tests check_ef5102b19337_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
