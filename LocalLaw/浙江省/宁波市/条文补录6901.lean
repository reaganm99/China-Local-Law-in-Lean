import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第十一条（节选）　本企业职工方协商代表在履行协商代表职责期间，未经本人同意，企业不得调整其工作岗位。
明示同意或批准门槛核对
-/
def check_724d51797d69_11 : Rule :=
  ⟨"本企业职工方协商代表在履行协商代表职责期间，未经本人同意，企业不得", "本人", (some .consent), false, "调整其工作岗位"⟩
theorem rule_724d51797d69_11 (e : Evidence) :
    review check_724d51797d69_11 e = .triggered ↔ triggered check_724d51797d69_11 e :=
  triggered_iff check_724d51797d69_11 e
example : tests check_724d51797d69_11 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
