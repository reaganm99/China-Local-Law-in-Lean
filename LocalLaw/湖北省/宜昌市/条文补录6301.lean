import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四十九条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以按照规定程序就同一事项重新提出议案，
可选办理依据核对
-/
def check_661ebb005e7d_49 : Rule :=
  ⟨"交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，提案人可以", true, "按照规定程序", "就同一事项重新提出议案", .process, false⟩
theorem rule_661ebb005e7d_49 (e : Evidence) :
    review check_661ebb005e7d_49 e = .met ↔ observed check_661ebb005e7d_49 e :=
  met_iff check_661ebb005e7d_49 e
example : tests check_661ebb005e7d_49 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
