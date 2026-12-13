import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第十四条（节选）　经确定的站点位置，任何单位和个人不得擅自变更。
擅自行为禁止核对
-/
def check_9eb9a0c108b6_14 : Rule :=
  ⟨"经确定的站点位置，任何单位和个人不得擅自", "", none, true, "变更"⟩
theorem rule_9eb9a0c108b6_14 (e : Evidence) :
    review check_9eb9a0c108b6_14 e = .triggered ↔ triggered check_9eb9a0c108b6_14 e :=
  triggered_iff check_9eb9a0c108b6_14 e
example : tests check_9eb9a0c108b6_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
