import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十七条（节选）　未经当事人同意，调解不得公开进行，
明示同意或批准门槛核对
-/
def check_396b79cd5006_37 : Rule :=
  ⟨"未经当事人同意，调解不得", "当事人", (some .consent), false, "公开进行"⟩
theorem rule_396b79cd5006_37 (e : Evidence) :
    review check_396b79cd5006_37 e = .triggered ↔ triggered check_396b79cd5006_37 e :=
  triggered_iff check_396b79cd5006_37 e
example : tests check_396b79cd5006_37 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
