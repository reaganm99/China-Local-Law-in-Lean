import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十二条（节选）　海岸带范围内船舶应当按照有关规定到指定的码头、泊位和区域停放，
明示办理依据核对
-/
def check_dde4cba85065_22 : Rule :=
  ⟨"海岸带范围内船舶应当", false, "按照有关规定", "到指定的码头、泊位和区域停放", .rules, false⟩
theorem rule_dde4cba85065_22 (e : Evidence) :
    review check_dde4cba85065_22 e = .met ↔ observed check_dde4cba85065_22 e :=
  met_iff check_dde4cba85065_22 e
example : tests check_dde4cba85065_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
