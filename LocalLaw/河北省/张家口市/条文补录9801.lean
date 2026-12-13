import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十三条（节选）　实行政府指导价的住宅区物业服务收费，由市、县级人民政府价格主管部门会同住房和城乡建设主管部门制定等级基准价及其浮动幅度和相关物业服务收费标准，并向社会公布。
会同办理事项与权限核对
-/
def check_499e39475d2a_13 : Rule :=
  ⟨"实行政府指导价的住宅区物业服务收费，", "市、县级人民政府价格主管部门", some "住房和城乡建设主管部门", "制定等级基准价及其浮动幅度和相关物业服务收费标准，并向社会公布", false⟩
theorem rule_499e39475d2a_13 (e : Evidence) :
    review check_499e39475d2a_13 e = seen check_499e39475d2a_13 ↔
    e.scope check_499e39475d2a_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_499e39475d2a_13.principal = .yes ∧ e.competent check_499e39475d2a_13.principal check_499e39475d2a_13.act = .yes ∧
    partnerStatus check_499e39475d2a_13 e = .yes ∧ e.recorded check_499e39475d2a_13.act = .yes :=
  seen_iff check_499e39475d2a_13 e
example : tests check_499e39475d2a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十八条（节选）　前期物业服务合同生效之日至出售房屋交付之日当月所发生的物业服务费，由建设单位负担。
办理事项与权限核对
-/
def check_499e39475d2a_18 : Rule :=
  ⟨"前期物业服务合同生效之日至出售房屋交付之日当月所发生的物业服务费，", "建设单位", none, "负担", false⟩
theorem rule_499e39475d2a_18 (e : Evidence) :
    review check_499e39475d2a_18 e = seen check_499e39475d2a_18 ↔
    e.scope check_499e39475d2a_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_499e39475d2a_18.principal = .yes ∧ e.competent check_499e39475d2a_18.principal check_499e39475d2a_18.act = .yes ∧
    partnerStatus check_499e39475d2a_18 e = .yes ∧ e.recorded check_499e39475d2a_18.act = .yes :=
  seen_iff check_499e39475d2a_18 e
example : tests check_499e39475d2a_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
