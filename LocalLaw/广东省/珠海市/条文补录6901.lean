import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第十六条（节选）　市场开办者不得擅自扩大市场场界，
擅自行为禁止核对
-/
def check_301cf70e3713_16 : Rule :=
  ⟨"市场开办者不得擅自", "", none, true, "扩大市场场界"⟩
theorem rule_301cf70e3713_16 (e : Evidence) :
    review check_301cf70e3713_16 e = .triggered ↔ triggered check_301cf70e3713_16 e :=
  triggered_iff check_301cf70e3713_16 e
example : tests check_301cf70e3713_16 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
