import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十九条（节选）　燃气经营企业应在燃气设施上设置明显的标志，任何单位和个人不得擅自涂改、覆盖和移动。
擅自行为禁止核对
-/
def check_101afdfa5aa6_29 : Rule :=
  ⟨"燃气经营企业应在燃气设施上设置明显的标志，任何单位和个人不得擅自", "", none, true, "涂改、覆盖和移动"⟩
theorem rule_101afdfa5aa6_29 (e : Evidence) :
    review check_101afdfa5aa6_29 e = .triggered ↔ triggered check_101afdfa5aa6_29 e :=
  triggered_iff check_101afdfa5aa6_29 e
example : tests check_101afdfa5aa6_29 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
