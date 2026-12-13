import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第二十七条（节选）　禁止擅自迁移树木。
擅自行为禁止核对
-/
def check_56ed3d6c96c9_27 : Rule :=
  ⟨"禁止擅自", "", none, true, "迁移树木"⟩
theorem rule_56ed3d6c96c9_27 (e : Evidence) :
    review check_56ed3d6c96c9_27 e = .triggered ↔ triggered check_56ed3d6c96c9_27 e :=
  triggered_iff check_56ed3d6c96c9_27 e
example : tests check_56ed3d6c96c9_27 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
