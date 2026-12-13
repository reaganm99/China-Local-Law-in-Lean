import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第二十条（节选）　禁止擅自进入未开发、未开放区域进行游览活动，
擅自行为禁止核对
-/
def check_acbe2022b5f8_20 : Rule :=
  ⟨"禁止擅自", "", none, true, "进入未开发、未开放区域进行游览活动"⟩
theorem rule_acbe2022b5f8_20 (e : Evidence) :
    review check_acbe2022b5f8_20 e = .triggered ↔ triggered check_acbe2022b5f8_20 e :=
  triggered_iff check_acbe2022b5f8_20 e
example : tests check_acbe2022b5f8_20 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
