import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十二条（节选）　革命遗址和纪念设施的保护范围和建设控制地带一经划定，任何组织和个人不得擅自改变。
擅自行为禁止核对
-/
def check_5af94f86c7f5_22 : Rule :=
  ⟨"革命遗址和纪念设施的保护范围和建设控制地带一经划定，任何组织和个人不得擅自", "", none, true, "改变"⟩
theorem rule_5af94f86c7f5_22 (e : Evidence) :
    review check_5af94f86c7f5_22 e = .triggered ↔ triggered check_5af94f86c7f5_22 e :=
  triggered_iff check_5af94f86c7f5_22 e
example : tests check_5af94f86c7f5_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
