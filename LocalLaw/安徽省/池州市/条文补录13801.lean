import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第五十一条（节选）　居民委员会、村民委员会和业主委员会派员共同监督专项维修资金的使用，物业服务企业不得直接使用专项维修资金。
限定方式与禁止行为
-/
def check_d5f2004d02a6_51 : Rule :=
  ⟨"居民委员会、村民委员会和业主委员会派员共同监督专项维修资金的使用", "物业服务企业", "直接", "使用专项维修资金", .ban⟩
theorem rule_d5f2004d02a6_51 (e : Evidence) :
    review check_d5f2004d02a6_51 e = outcome check_d5f2004d02a6_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5f2004d02a6_51.context = .yes ∧ e.party check_d5f2004d02a6_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5f2004d02a6_51.action = .yes ∧ qualification check_d5f2004d02a6_51 e = .yes :=
  review_iff check_d5f2004d02a6_51 e
example : tests check_d5f2004d02a6_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十四条（节选）　市、县区人民政府应当发展社区嵌入式养老服务，根据实际情况嵌入不同规模、功能的养老服务设施和专业养老服务资源。
适用语境与履行义务
-/
def check_a25ae08e6792_14 : Rule :=
  ⟨"市、县区人民政府", "市、县区人民政府", "", "发展社区嵌入式养老服务，根据实际情况嵌入不同规模、功能的养老服务设施和专业养老服务资源", .duty⟩
theorem rule_a25ae08e6792_14 (e : Evidence) :
    review check_a25ae08e6792_14 e = outcome check_a25ae08e6792_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a25ae08e6792_14.context = .yes ∧ e.party check_a25ae08e6792_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a25ae08e6792_14.action = .yes ∧ qualification check_a25ae08e6792_14 e = .yes :=
  review_iff check_a25ae08e6792_14 e
example : tests check_a25ae08e6792_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
