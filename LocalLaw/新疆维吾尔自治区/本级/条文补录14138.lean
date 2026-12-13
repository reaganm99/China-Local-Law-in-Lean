import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十条（节选）　人民检察院、人民法院应当按照各自职责，依法办理涉及未成年人的犯罪案件，
明示办理依据核对
-/
def check_6ebf0ceac28a_10 : Rule :=
  ⟨"人民检察院、人民法院应当", false, "按照各自职责", "依法办理涉及未成年人的犯罪案件", .division, false⟩
theorem rule_6ebf0ceac28a_10 (e : Evidence) :
    review check_6ebf0ceac28a_10 e = .met ↔ observed check_6ebf0ceac28a_10 e :=
  met_iff check_6ebf0ceac28a_10 e
example : tests check_6ebf0ceac28a_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
