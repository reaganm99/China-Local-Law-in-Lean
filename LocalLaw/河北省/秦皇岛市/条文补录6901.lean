import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十六条（节选）　在线旅游经营者不得擅自屏蔽、删除旅游者对其产品和服务的不利评价，
擅自行为禁止核对
-/
def check_c815a808ddc9_16 : Rule :=
  ⟨"在线旅游经营者不得擅自", "", none, true, "屏蔽、删除旅游者对其产品和服务的不利评价"⟩
theorem rule_c815a808ddc9_16 (e : Evidence) :
    review check_c815a808ddc9_16 e = .triggered ↔ triggered check_c815a808ddc9_16 e :=
  triggered_iff check_c815a808ddc9_16 e
example : tests check_c815a808ddc9_16 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
