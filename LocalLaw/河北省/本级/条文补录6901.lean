import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十条（节选）　高火险期内，未经批准，任何单位和个人不得擅自进入高火险区。
明示同意或批准门槛核对
-/
def check_53829ec33b70_30 : Rule :=
  ⟨"高火险期内，未经批准，任何单位和个人不得擅自", "", (some .approval), true, "进入高火险区"⟩
theorem rule_53829ec33b70_30 (e : Evidence) :
    review check_53829ec33b70_30 e = .triggered ↔ triggered check_53829ec33b70_30 e :=
  triggered_iff check_53829ec33b70_30 e
example : tests check_53829ec33b70_30 =
    [.triggered, .notTriggered, .pending, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
