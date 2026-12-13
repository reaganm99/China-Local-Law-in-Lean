import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第六条（节选）　用水户不得擅自改变用水性质，
擅自行为禁止核对
-/
def check_53638b5fc022_6 : Rule :=
  ⟨"用水户不得擅自", "", none, true, "改变用水性质"⟩
theorem rule_53638b5fc022_6 (e : Evidence) :
    review check_53638b5fc022_6 e = .triggered ↔ triggered check_53638b5fc022_6 e :=
  triggered_iff check_53638b5fc022_6 e
example : tests check_53638b5fc022_6 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
