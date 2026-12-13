import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十八条（节选）　符合有关规定并经批准的地名为标准地名，标准地名不得擅自更改。
擅自行为禁止核对
-/
def check_30a7c90e68c7_18 : Rule :=
  ⟨"符合有关规定并经批准的地名为标准地名，标准地名不得擅自", "", none, true, "更改"⟩
theorem rule_30a7c90e68c7_18 (e : Evidence) :
    review check_30a7c90e68c7_18 e = .triggered ↔ triggered check_30a7c90e68c7_18 e :=
  triggered_iff check_30a7c90e68c7_18 e
example : tests check_30a7c90e68c7_18 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十四条（节选）　超过高速公路桥梁限载标准的车辆不得擅自通过高速公路桥梁，
擅自行为禁止核对
-/
def check_8f1a263e830b_14 : Rule :=
  ⟨"超过高速公路桥梁限载标准的车辆不得擅自", "", none, true, "通过高速公路桥梁"⟩
theorem rule_8f1a263e830b_14 (e : Evidence) :
    review check_8f1a263e830b_14 e = .triggered ↔ triggered check_8f1a263e830b_14 e :=
  triggered_iff check_8f1a263e830b_14 e
example : tests check_8f1a263e830b_14 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
