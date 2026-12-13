import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十九条（节选）　市和县、区人民政府及其有关部门应当根据不同领域特点和风险等级实行分级分类监管，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，依法实行全覆盖重点监管，其他行业、领域实施“双随机、一公开”监管。
机构身份与应办事项记录
-/
def check_6de6d2071930_19 : Rule :=
  ⟨"市和县、区人民政府及其有关部门", "根据不同领域特点和风险等级实行分级分类监管，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，依法实行全覆盖重点监管，其他行业、领域实施“双随机、一公开”监管", .duty⟩
theorem rule_6de6d2071930_19 (e : Evidence) :
    review check_6de6d2071930_19 e = finding check_6de6d2071930_19.role true ↔ e.sameCase = true ∧
    e.identity check_6de6d2071930_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6de6d2071930_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6de6d2071930_19.office check_6de6d2071930_19.remit = .yes :=
  seen_iff check_6de6d2071930_19 e
example : tests check_6de6d2071930_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
