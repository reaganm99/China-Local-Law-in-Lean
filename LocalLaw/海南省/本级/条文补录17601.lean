import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十九条（节选）　工商行政管理、税务、物价和技术监督部门按照各自的职责，负责对工商企业、商品市场的监督管理，保护生产者、经营者和消费者的合法权益，维护正常的市场秩序，协助公安、司法机关查处犯罪活动。
同一办理主体的机构身份与职责记录
-/
def check_87004d71769d_19 : Rule :=
  ⟨"工商行政管理、税务、物价和技术监督部门", "对工商企业、商品市场的监督管理，保护生产者、经营者和消费者的合法权益，维护正常的市场秩序，协助公安、司法机关查处犯罪活动", .responsible⟩
theorem rule_87004d71769d_19 (e : Evidence) :
    review check_87004d71769d_19 e = finding check_87004d71769d_19.role true ↔ e.sameCase = true ∧
    e.identity check_87004d71769d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87004d71769d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87004d71769d_19.office check_87004d71769d_19.remit = .yes :=
  seen_iff check_87004d71769d_19 e
example : tests check_87004d71769d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
