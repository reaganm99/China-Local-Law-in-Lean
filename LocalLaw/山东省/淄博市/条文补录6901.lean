import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四十三条（节选）　投入使用的节约用水设施，用水单位不得擅自停用。
擅自行为禁止核对
-/
def check_dc53312064fc_43 : Rule :=
  ⟨"投入使用的节约用水设施，用水单位不得擅自", "", none, true, "停用"⟩
theorem rule_dc53312064fc_43 (e : Evidence) :
    review check_dc53312064fc_43 e = .triggered ↔ triggered check_dc53312064fc_43 e :=
  triggered_iff check_dc53312064fc_43 e
example : tests check_dc53312064fc_43 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
