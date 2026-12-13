import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二十四条（节选）　城市公共交通经营者不得擅自转让经营权，
擅自行为禁止核对
-/
def check_85417078c8b3_24 : Rule :=
  ⟨"城市公共交通经营者不得擅自", "", none, true, "转让经营权"⟩
theorem rule_85417078c8b3_24 (e : Evidence) :
    review check_85417078c8b3_24 e = .triggered ↔ triggered check_85417078c8b3_24 e :=
  triggered_iff check_85417078c8b3_24 e
example : tests check_85417078c8b3_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
