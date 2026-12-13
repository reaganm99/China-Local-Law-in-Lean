import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十条（节选）　经批准的公园建设与保护专项规划不得擅自变更；
擅自行为禁止核对
-/
def check_d3134a3c0314_10 : Rule :=
  ⟨"经批准的公园建设与保护专项规划不得擅自", "", none, true, "变更"⟩
theorem rule_d3134a3c0314_10 (e : Evidence) :
    review check_d3134a3c0314_10 e = .triggered ↔ triggered check_d3134a3c0314_10 e :=
  triggered_iff check_d3134a3c0314_10 e
example : tests check_d3134a3c0314_10 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十二条（节选）　公园内不得擅自摆摊设点，
擅自行为禁止核对
-/
def check_d3134a3c0314_32 : Rule :=
  ⟨"公园内不得擅自", "", none, true, "摆摊设点"⟩
theorem rule_d3134a3c0314_32 (e : Evidence) :
    review check_d3134a3c0314_32 e = .triggered ↔ triggered check_d3134a3c0314_32 e :=
  triggered_iff check_d3134a3c0314_32 e
example : tests check_d3134a3c0314_32 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
