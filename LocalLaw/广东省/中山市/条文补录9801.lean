import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十六条（节选）　新建住宅的供水设施经验收合格后，由建设单位移交供水企业管理维护。
办理事项与权限核对
-/
def check_16538e860a12_16 : Rule :=
  ⟨"新建住宅的供水设施经验收合格后，", "建设单位移交供水企业", none, "管理维护", false⟩
theorem rule_16538e860a12_16 (e : Evidence) :
    review check_16538e860a12_16 e = seen check_16538e860a12_16 ↔
    e.scope check_16538e860a12_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_16538e860a12_16.principal = .yes ∧ e.competent check_16538e860a12_16.principal check_16538e860a12_16.act = .yes ∧
    partnerStatus check_16538e860a12_16 e = .yes ∧ e.recorded check_16538e860a12_16.act = .yes :=
  seen_iff check_16538e860a12_16 e
example : tests check_16538e860a12_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第三十八条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_26b1e29f03cf_38 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_26b1e29f03cf_38 (e : Evidence) :
    review check_26b1e29f03cf_38 e = seen check_26b1e29f03cf_38 ↔
    e.scope check_26b1e29f03cf_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_26b1e29f03cf_38.principal = .yes ∧ e.competent check_26b1e29f03cf_38.principal check_26b1e29f03cf_38.act = .yes ∧
    partnerStatus check_26b1e29f03cf_38 e = .yes ∧ e.recorded check_26b1e29f03cf_38.act = .yes :=
  seen_iff check_26b1e29f03cf_38 e
example : tests check_26b1e29f03cf_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
