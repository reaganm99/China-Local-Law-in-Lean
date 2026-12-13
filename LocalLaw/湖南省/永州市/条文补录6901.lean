import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第九条（节选）　不得擅自改变农贸市场内建筑物（构筑物）的用途，
擅自行为禁止核对
-/
def check_24c5a6cae68f_9 : Rule :=
  ⟨"不得擅自", "", none, true, "改变农贸市场内建筑物（构筑物）的用途"⟩
theorem rule_24c5a6cae68f_9 (e : Evidence) :
    review check_24c5a6cae68f_9 e = .triggered ↔ triggered check_24c5a6cae68f_9 e :=
  triggered_iff check_24c5a6cae68f_9 e
example : tests check_24c5a6cae68f_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
