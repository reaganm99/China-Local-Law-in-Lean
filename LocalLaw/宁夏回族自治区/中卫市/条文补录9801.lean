import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第二十七条（节选）　停车场免费停车时间由发展改革部门依照听证等法定程序设定并公布。
办理事项与权限核对
-/
def check_be880f346a46_27 : Rule :=
  ⟨"停车场免费停车时间", "发展改革部门", none, "依照听证等法定程序设定并公布", false⟩
theorem rule_be880f346a46_27 (e : Evidence) :
    review check_be880f346a46_27 e = seen check_be880f346a46_27 ↔
    e.scope check_be880f346a46_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_be880f346a46_27.principal = .yes ∧ e.competent check_be880f346a46_27.principal check_be880f346a46_27.act = .yes ∧
    partnerStatus check_be880f346a46_27 e = .yes ∧ e.recorded check_be880f346a46_27.act = .yes :=
  seen_iff check_be880f346a46_27 e
example : tests check_be880f346a46_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
