import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第五十七条（节选）　房屋空置的认定办法由市物业管理行政主管部门会同发展和改革部门制定。
会同办理事项与权限核对
-/
def check_9df7081475d8_57 : Rule :=
  ⟨"房屋空置的认定办法", "市物业管理行政主管部门", some "发展和改革部门", "制定", false⟩
theorem rule_9df7081475d8_57 (e : Evidence) :
    review check_9df7081475d8_57 e = seen check_9df7081475d8_57 ↔
    e.scope check_9df7081475d8_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9df7081475d8_57.principal = .yes ∧ e.competent check_9df7081475d8_57.principal check_9df7081475d8_57.act = .yes ∧
    partnerStatus check_9df7081475d8_57 e = .yes ∧ e.recorded check_9df7081475d8_57.act = .yes :=
  seen_iff check_9df7081475d8_57 e
example : tests check_9df7081475d8_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六十八条（节选）　业主专有部分之外或者入户计量仪器外接端口之前的管线及配套设施由相关专业经营单位负责维修养护。
办理事项与权限核对
-/
def check_9df7081475d8_68 : Rule :=
  ⟨"业主专有部分之外或者入户计量仪器外接端口之前的管线及配套设施", "相关专业经营单位", none, "负责维修养护", false⟩
theorem rule_9df7081475d8_68 (e : Evidence) :
    review check_9df7081475d8_68 e = seen check_9df7081475d8_68 ↔
    e.scope check_9df7081475d8_68.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9df7081475d8_68.principal = .yes ∧ e.competent check_9df7081475d8_68.principal check_9df7081475d8_68.act = .yes ∧
    partnerStatus check_9df7081475d8_68 e = .yes ∧ e.recorded check_9df7081475d8_68.act = .yes :=
  seen_iff check_9df7081475d8_68 e
example : tests check_9df7081475d8_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
