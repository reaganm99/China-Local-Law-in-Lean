import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十七条（节选）　依法确定公布的历史建筑不得擅自调整、撤销。
擅自行为禁止核对
-/
def check_08d775fd3901_17 : Rule :=
  ⟨"依法确定公布的历史建筑不得擅自", "", none, true, "调整、撤销"⟩
theorem rule_08d775fd3901_17 (e : Evidence) :
    review check_08d775fd3901_17 e = .triggered ↔ triggered check_08d775fd3901_17 e :=
  triggered_iff check_08d775fd3901_17 e
example : tests check_08d775fd3901_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
