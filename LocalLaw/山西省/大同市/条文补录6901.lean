import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十二条（节选）　恒山风景名胜区标志实行有偿使用，未经恒山风景名胜区管理机构授权，任何单位和个人不得使用。
明示同意或批准门槛核对
-/
def check_3c85cd6c83a1_32 : Rule :=
  ⟨"恒山风景名胜区标志实行有偿使用，未经恒山风景名胜区管理机构授权，任何单位和个人不得", "恒山风景名胜区管理机构", (some .authority), false, "使用"⟩
theorem rule_3c85cd6c83a1_32 (e : Evidence) :
    review check_3c85cd6c83a1_32 e = .triggered ↔ triggered check_3c85cd6c83a1_32 e :=
  triggered_iff check_3c85cd6c83a1_32 e
example : tests check_3c85cd6c83a1_32 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .notTriggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
