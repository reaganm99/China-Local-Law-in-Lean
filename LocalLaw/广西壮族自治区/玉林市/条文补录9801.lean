import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第十八条（节选）　城市绿化养护管理责任不清或者有争议的，由城市绿化行政主管部门按照有利于绿化保护和管理的原则明确绿化养护管理责任人。
办理事项与权限核对
-/
def check_0b0dd09056fd_18 : Rule :=
  ⟨"城市绿化养护管理责任不清或者有争议的，", "城市绿化行政主管部门", none, "按照有利于绿化保护和管理的原则明确绿化养护管理责任人", false⟩
theorem rule_0b0dd09056fd_18 (e : Evidence) :
    review check_0b0dd09056fd_18 e = seen check_0b0dd09056fd_18 ↔
    e.scope check_0b0dd09056fd_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0b0dd09056fd_18.principal = .yes ∧ e.competent check_0b0dd09056fd_18.principal check_0b0dd09056fd_18.act = .yes ∧
    partnerStatus check_0b0dd09056fd_18 e = .yes ∧ e.recorded check_0b0dd09056fd_18.act = .yes :=
  seen_iff check_0b0dd09056fd_18 e
example : tests check_0b0dd09056fd_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十七条（节选）　市人民政府报请备案的规章，由常务委员会法制工作机构进行审查，提出意见。
办理事项与权限核对
-/
def check_ff8c0b74d175_67 : Rule :=
  ⟨"市人民政府报请备案的规章，", "常务委员会法制工作机构", none, "进行审查，提出意见", false⟩
theorem rule_ff8c0b74d175_67 (e : Evidence) :
    review check_ff8c0b74d175_67 e = seen check_ff8c0b74d175_67 ↔
    e.scope check_ff8c0b74d175_67.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff8c0b74d175_67.principal = .yes ∧ e.competent check_ff8c0b74d175_67.principal check_ff8c0b74d175_67.act = .yes ∧
    partnerStatus check_ff8c0b74d175_67 e = .yes ∧ e.recorded check_ff8c0b74d175_67.act = .yes :=
  seen_iff check_ff8c0b74d175_67 e
example : tests check_ff8c0b74d175_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
