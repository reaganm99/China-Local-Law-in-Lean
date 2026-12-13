import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二十九条（节选）　对护城河以及古城范围内的湖塘、湿地等，不得擅自改变其堤坡、宽窄、深浅、走向等自然状态，
擅自行为禁止核对
-/
def check_be6abbd573cf_29 : Rule :=
  ⟨"对护城河以及古城范围内的湖塘、湿地等，不得擅自", "", none, true, "改变其堤坡、宽窄、深浅、走向等自然状态"⟩
theorem rule_be6abbd573cf_29 (e : Evidence) :
    review check_be6abbd573cf_29 e = .triggered ↔ triggered check_be6abbd573cf_29 e :=
  triggered_iff check_be6abbd573cf_29 e
example : tests check_be6abbd573cf_29 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
