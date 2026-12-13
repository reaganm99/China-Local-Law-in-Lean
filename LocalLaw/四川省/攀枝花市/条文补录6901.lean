import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十四条（节选）　未经观音岩引水工程运营管理单位同意，任何人不得进入设置安全隔离设施的区域。
明示同意或批准门槛核对
-/
def check_db7acd05272a_14 : Rule :=
  ⟨"未经观音岩引水工程运营管理单位同意，任何人不得", "观音岩引水工程运营管理单位", (some .consent), false, "进入设置安全隔离设施的区域"⟩
theorem rule_db7acd05272a_14 (e : Evidence) :
    review check_db7acd05272a_14 e = .triggered ↔ triggered check_db7acd05272a_14 e :=
  triggered_iff check_db7acd05272a_14 e
example : tests check_db7acd05272a_14 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
