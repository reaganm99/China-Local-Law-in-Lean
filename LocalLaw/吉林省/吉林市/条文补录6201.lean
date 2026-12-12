import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十五条（节选）　市政设施及依附设施的所有权人或者其委托的管理人，应当定期对有关设施进行巡查、养护，
履行时间限定核对
-/
def check_0ecadfda04d0_15 : Rule :=
  ⟨"市政设施及依附设施的所有权人或者其委托的管理人，应当", "对有关设施进行巡查、养护", .periodic, none⟩
theorem rule_0ecadfda04d0_15 (e : Evidence) :
    review check_0ecadfda04d0_15 e = .met ↔ fulfilled check_0ecadfda04d0_15 e :=
  met_iff check_0ecadfda04d0_15 e
example : tests check_0ecadfda04d0_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十四条（节选）　爱卫会及其成员单位对举报事项应当及时处理，
履行时间限定核对
-/
def check_331f7a43daa4_34 : Rule :=
  ⟨"爱卫会及其成员单位对举报事项应当", "处理", .timely, none⟩
theorem rule_331f7a43daa4_34 (e : Evidence) :
    review check_331f7a43daa4_34 e = .met ↔ fulfilled check_331f7a43daa4_34 e :=
  met_iff check_331f7a43daa4_34 e
example : tests check_331f7a43daa4_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
