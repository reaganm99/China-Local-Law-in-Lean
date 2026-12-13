import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十七条（节选）　城市建设不得擅自调整内沟河水系，
擅自行为禁止核对
-/
def check_e0bd56d29013_17 : Rule :=
  ⟨"城市建设不得擅自", "", none, true, "调整内沟河水系"⟩
theorem rule_e0bd56d29013_17 (e : Evidence) :
    review check_e0bd56d29013_17 e = .triggered ↔ triggered check_e0bd56d29013_17 e :=
  triggered_iff check_e0bd56d29013_17 e
example : tests check_e0bd56d29013_17 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
