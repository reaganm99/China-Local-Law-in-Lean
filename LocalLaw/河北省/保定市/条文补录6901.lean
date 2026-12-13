import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十三条（节选）　城乡规划控制的中小学校、幼儿园教育设施用地不得擅自变更，
擅自行为禁止核对
-/
def check_8fee1b776d0f_13 : Rule :=
  ⟨"城乡规划控制的中小学校、幼儿园教育设施用地不得擅自", "", none, true, "变更"⟩
theorem rule_8fee1b776d0f_13 (e : Evidence) :
    review check_8fee1b776d0f_13 e = .triggered ↔ triggered check_8fee1b776d0f_13 e :=
  triggered_iff check_8fee1b776d0f_13 e
example : tests check_8fee1b776d0f_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
