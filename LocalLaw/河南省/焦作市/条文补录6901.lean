import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十二条（节选）　任何单位和个人不得擅自改变规划预留的中小学校、幼儿园建设用地用途，
擅自行为禁止核对
-/
def check_ac034c418a84_12 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "改变规划预留的中小学校、幼儿园建设用地用途"⟩
theorem rule_ac034c418a84_12 (e : Evidence) :
    review check_ac034c418a84_12 e = .triggered ↔ triggered check_ac034c418a84_12 e :=
  triggered_iff check_ac034c418a84_12 e
example : tests check_ac034c418a84_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
