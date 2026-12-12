import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第三十四条（节选）　养老机构应当按照规定公示收费项目和标准，
明示办理依据核对
-/
def check_55da72512b7b_34 : Rule :=
  ⟨"养老机构应当", false, "按照规定", "公示收费项目和标准", .rules, false⟩
theorem rule_55da72512b7b_34 (e : Evidence) :
    review check_55da72512b7b_34 e = .met ↔ observed check_55da72512b7b_34 e :=
  met_iff check_55da72512b7b_34 e
example : tests check_55da72512b7b_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第十八条（节选）　排放重点大气污染物的新建、扩建、改建项目，应当按照规定获得重点大气污染物排放总量控制指标，
明示办理依据核对
-/
def check_326ad5b7b7fa_18 : Rule :=
  ⟨"排放重点大气污染物的新建、扩建、改建项目，应当", false, "按照规定", "获得重点大气污染物排放总量控制指标", .rules, false⟩
theorem rule_326ad5b7b7fa_18 (e : Evidence) :
    review check_326ad5b7b7fa_18 e = .met ↔ observed check_326ad5b7b7fa_18 e :=
  met_iff check_326ad5b7b7fa_18 e
example : tests check_326ad5b7b7fa_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
