import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二十二条（节选）　任何单位和个人不得擅自占用城市绿化用地，
擅自行为禁止核对
-/
def check_4759872cec30_22 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "占用城市绿化用地"⟩
theorem rule_4759872cec30_22 (e : Evidence) :
    review check_4759872cec30_22 e = .triggered ↔ triggered check_4759872cec30_22 e :=
  triggered_iff check_4759872cec30_22 e
example : tests check_4759872cec30_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
