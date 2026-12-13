import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十一条（节选）　经批准的天然林保护规划、总体设计和实施方案，任何单位和个人不得擅自变更，
擅自行为禁止核对
-/
def check_0b15e21c1158_11 : Rule :=
  ⟨"经批准的天然林保护规划、总体设计和实施方案，任何单位和个人不得擅自", "", none, true, "变更"⟩
theorem rule_0b15e21c1158_11 (e : Evidence) :
    review check_0b15e21c1158_11 e = .triggered ↔ triggered check_0b15e21c1158_11 e :=
  triggered_iff check_0b15e21c1158_11 e
example : tests check_0b15e21c1158_11 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
