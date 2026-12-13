import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二十五条（节选）　未经主管机关批准，外国人不得参加本市公民举行的集会、游行、示威。
明示同意或批准门槛核对
-/
def check_4ea976024e74_25 : Rule :=
  ⟨"未经主管机关批准，外国人不得", "主管机关", (some .approval), false, "参加本市公民举行的集会、游行、示威"⟩
theorem rule_4ea976024e74_25 (e : Evidence) :
    review check_4ea976024e74_25 e = .triggered ↔ triggered check_4ea976024e74_25 e :=
  triggered_iff check_4ea976024e74_25 e
example : tests check_4ea976024e74_25 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第六条（节选）　绿化资金实行多渠道筹集，专款专用，不得擅自挪用。
擅自行为禁止核对
-/
def check_e4e2300e5ea0_6 : Rule :=
  ⟨"绿化资金实行多渠道筹集，专款专用，不得擅自", "", none, true, "挪用"⟩
theorem rule_e4e2300e5ea0_6 (e : Evidence) :
    review check_e4e2300e5ea0_6 e = .triggered ↔ triggered check_e4e2300e5ea0_6 e :=
  triggered_iff check_e4e2300e5ea0_6 e
example : tests check_e4e2300e5ea0_6 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
