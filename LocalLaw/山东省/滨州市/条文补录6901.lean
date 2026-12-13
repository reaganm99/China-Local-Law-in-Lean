import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第八条（节选）　城市绿地系统规划不得擅自变更，
擅自行为禁止核对
-/
def check_2047fc9d98bc_8 : Rule :=
  ⟨"城市绿地系统规划不得擅自", "", none, true, "变更"⟩
theorem rule_2047fc9d98bc_8 (e : Evidence) :
    review check_2047fc9d98bc_8 e = .triggered ↔ triggered check_2047fc9d98bc_8 e :=
  triggered_iff check_2047fc9d98bc_8 e
example : tests check_2047fc9d98bc_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
