import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第九条（节选）　城市公园、广场专项规划非经法定程序审批，任何单位和个人不得擅自变更。
擅自行为禁止核对
-/
def check_fce4dcc2ca80_9 : Rule :=
  ⟨"城市公园、广场专项规划非经法定程序审批，任何单位和个人不得擅自", "", none, true, "变更"⟩
theorem rule_fce4dcc2ca80_9 (e : Evidence) :
    review check_fce4dcc2ca80_9 e = .triggered ↔ triggered check_fce4dcc2ca80_9 e :=
  triggered_iff check_fce4dcc2ca80_9 e
example : tests check_fce4dcc2ca80_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
