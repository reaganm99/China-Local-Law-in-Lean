import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第九条（节选）　本市行政区域内网格的编码，由市网格化服务管理机构按照山东省统一的网格编码编制规定确定。
办理事项与权限核对
-/
def check_2e5a840703cc_9 : Rule :=
  ⟨"本市行政区域内网格的编码，", "市网格化服务管理机构", none, "按照山东省统一的网格编码编制规定确定", false⟩
theorem rule_2e5a840703cc_9 (e : Evidence) :
    review check_2e5a840703cc_9 e = seen check_2e5a840703cc_9 ↔
    e.scope check_2e5a840703cc_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2e5a840703cc_9.principal = .yes ∧ e.competent check_2e5a840703cc_9.principal check_2e5a840703cc_9.act = .yes ∧
    partnerStatus check_2e5a840703cc_9 e = .yes ∧ e.recorded check_2e5a840703cc_9.act = .yes :=
  seen_iff check_2e5a840703cc_9 e
example : tests check_2e5a840703cc_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
