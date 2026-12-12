import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十九条（节选）　实施主体应当按照规定明确加装电梯的使用管理单位；
明示办理依据核对
-/
def check_d9457914818a_19 : Rule :=
  ⟨"实施主体应当", false, "按照规定", "明确加装电梯的使用管理单位", .rules, false⟩
theorem rule_d9457914818a_19 (e : Evidence) :
    review check_d9457914818a_19 e = .met ↔ observed check_d9457914818a_19 e :=
  met_iff check_d9457914818a_19 e
example : tests check_d9457914818a_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
