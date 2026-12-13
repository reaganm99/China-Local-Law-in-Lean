import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十一条（节选）　已建成并投入使用的建筑物的规划使用性质不得擅自变更；
擅自行为禁止核对
-/
def check_e171b07aa5df_61 : Rule :=
  ⟨"已建成并投入使用的建筑物的规划使用性质不得擅自", "", none, true, "变更"⟩
theorem rule_e171b07aa5df_61 (e : Evidence) :
    review check_e171b07aa5df_61 e = .triggered ↔ triggered check_e171b07aa5df_61 e :=
  triggered_iff check_e171b07aa5df_61 e
example : tests check_e171b07aa5df_61 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
