import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第十二条（节选）　经批准的生态文明建设规划和实施方案，任何单位和个人不得擅自修改。
擅自行为禁止核对
-/
def check_d8d4949f1a9a_12 : Rule :=
  ⟨"经批准的生态文明建设规划和实施方案，任何单位和个人不得擅自", "", none, true, "修改"⟩
theorem rule_d8d4949f1a9a_12 (e : Evidence) :
    review check_d8d4949f1a9a_12 e = .triggered ↔ triggered check_d8d4949f1a9a_12 e :=
  triggered_iff check_d8d4949f1a9a_12 e
example : tests check_d8d4949f1a9a_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
