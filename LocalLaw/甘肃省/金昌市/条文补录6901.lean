import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十九条（节选）　不得擅自设置路缘接坡，
擅自行为禁止核对
-/
def check_70b5883bd33c_19 : Rule :=
  ⟨"不得擅自", "", none, true, "设置路缘接坡"⟩
theorem rule_70b5883bd33c_19 (e : Evidence) :
    review check_70b5883bd33c_19 e = .triggered ↔ triggered check_70b5883bd33c_19 e :=
  triggered_iff check_70b5883bd33c_19 e
example : tests check_70b5883bd33c_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
