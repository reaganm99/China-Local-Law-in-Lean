import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第七条（节选）　已建成公园和规划预留的公园用地，实行城市绿线控制管理，不得擅自改变其用途。
擅自行为禁止核对
-/
def check_e033b96895f6_7 : Rule :=
  ⟨"已建成公园和规划预留的公园用地，实行城市绿线控制管理，不得擅自", "", none, true, "改变其用途"⟩
theorem rule_e033b96895f6_7 (e : Evidence) :
    review check_e033b96895f6_7 e = .triggered ↔ triggered check_e033b96895f6_7 e :=
  triggered_iff check_e033b96895f6_7 e
example : tests check_e033b96895f6_7 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
