import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十九条（节选）　教育行政部门、劳动行政部门应当按照各自职责，根据职业教育发展需要，
明示办理依据核对
-/
def check_d4e08f31507b_19 : Rule :=
  ⟨"教育行政部门、劳动行政部门应当", false, "按照各自职责", "根据职业教育发展需要", .division, false⟩
theorem rule_d4e08f31507b_19 (e : Evidence) :
    review check_d4e08f31507b_19 e = .met ↔ observed check_d4e08f31507b_19 e :=
  met_iff check_d4e08f31507b_19 e
example : tests check_d4e08f31507b_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
