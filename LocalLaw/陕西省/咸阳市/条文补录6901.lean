import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第十条（节选）　在保护范围和建设控制地带内设置的全国重点文物保护单位保护标志和界碑，任何单位和个人不得擅自移动、拆除、损毁。
擅自行为禁止核对
-/
def check_09534db470f8_10 : Rule :=
  ⟨"在保护范围和建设控制地带内设置的全国重点文物保护单位保护标志和界碑，任何单位和个人不得擅自", "", none, true, "移动、拆除、损毁"⟩
theorem rule_09534db470f8_10 (e : Evidence) :
    review check_09534db470f8_10 e = .triggered ↔ triggered check_09534db470f8_10 e :=
  triggered_iff check_09534db470f8_10 e
example : tests check_09534db470f8_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
