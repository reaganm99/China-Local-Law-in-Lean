import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十八条（节选）　列入立法规划、年度立法计划的地方性法规草案，由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
办理事项与权限核对
-/
def check_35f278c2ae71_18 : Rule :=
  ⟨"列入立法规划、年度立法计划的地方性法规草案，", "市人民政府、专门委员会、常务委员会工作机构", none, "按照各自职责组织起草", false⟩
theorem rule_35f278c2ae71_18 (e : Evidence) :
    review check_35f278c2ae71_18 e = seen check_35f278c2ae71_18 ↔
    e.scope check_35f278c2ae71_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_35f278c2ae71_18.principal = .yes ∧ e.competent check_35f278c2ae71_18.principal check_35f278c2ae71_18.act = .yes ∧
    partnerStatus check_35f278c2ae71_18 e = .yes ∧ e.recorded check_35f278c2ae71_18.act = .yes :=
  seen_iff check_35f278c2ae71_18 e
example : tests check_35f278c2ae71_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第二十三条（节选）　城市绿化管理责任不清或者有争议的，由城市绿化主管部门按照有利于绿化保护和管理的原则明确绿化管理责任人。
办理事项与权限核对
-/
def check_262b98132db9_23 : Rule :=
  ⟨"城市绿化管理责任不清或者有争议的，", "城市绿化主管部门", none, "按照有利于绿化保护和管理的原则明确绿化管理责任人", false⟩
theorem rule_262b98132db9_23 (e : Evidence) :
    review check_262b98132db9_23 e = seen check_262b98132db9_23 ↔
    e.scope check_262b98132db9_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_262b98132db9_23.principal = .yes ∧ e.competent check_262b98132db9_23.principal check_262b98132db9_23.act = .yes ∧
    partnerStatus check_262b98132db9_23 e = .yes ∧ e.recorded check_262b98132db9_23.act = .yes :=
  seen_iff check_262b98132db9_23 e
example : tests check_262b98132db9_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
