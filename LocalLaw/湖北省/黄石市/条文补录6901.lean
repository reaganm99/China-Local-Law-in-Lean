import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十五条（节选）　饮用水水源保护区、准保护区一经划定，不得擅自调整。
擅自行为禁止核对
-/
def check_915e26d67ffc_15 : Rule :=
  ⟨"饮用水水源保护区、准保护区一经划定，不得擅自", "", none, true, "调整"⟩
theorem rule_915e26d67ffc_15 (e : Evidence) :
    review check_915e26d67ffc_15 e = .triggered ↔ triggered check_915e26d67ffc_15 e :=
  triggered_iff check_915e26d67ffc_15 e
example : tests check_915e26d67ffc_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
