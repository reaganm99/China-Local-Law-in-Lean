import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十二条（节选）　任何单位和个人不得擅自占用城市绿地，
擅自行为禁止核对
-/
def check_096385870b5a_12 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "占用城市绿地"⟩
theorem rule_096385870b5a_12 (e : Evidence) :
    review check_096385870b5a_12 e = .triggered ↔ triggered check_096385870b5a_12 e :=
  triggered_iff check_096385870b5a_12 e
example : tests check_096385870b5a_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
