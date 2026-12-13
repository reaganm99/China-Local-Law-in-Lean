import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第十九条（节选）　专职网格员的配备调整、考核评价、激励保障等具体办法，由网格化服务管理主管部门会同财政、民政等部门制定。
会同办理事项与权限核对
-/
def check_e11cdba5adc5_19 : Rule :=
  ⟨"专职网格员的配备调整、考核评价、激励保障等具体办法，", "网格化服务管理主管部门", some "财政、民政等部门", "制定", false⟩
theorem rule_e11cdba5adc5_19 (e : Evidence) :
    review check_e11cdba5adc5_19 e = seen check_e11cdba5adc5_19 ↔
    e.scope check_e11cdba5adc5_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e11cdba5adc5_19.principal = .yes ∧ e.competent check_e11cdba5adc5_19.principal check_e11cdba5adc5_19.act = .yes ∧
    partnerStatus check_e11cdba5adc5_19 e = .yes ∧ e.recorded check_e11cdba5adc5_19.act = .yes :=
  seen_iff check_e11cdba5adc5_19 e
example : tests check_e11cdba5adc5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
