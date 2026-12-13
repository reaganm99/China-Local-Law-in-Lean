import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当加快社会信用体系建设，推进各类信用信息平台对接，为市场监管、社会管理和公共服务提供支撑。
机构身份与应办事项记录
-/
def check_9749cb09df81_51 : Rule :=
  ⟨"市、县（市、区）人民政府", "加快社会信用体系建设，推进各类信用信息平台对接，为市场监管、社会管理和公共服务提供支撑", .duty⟩
theorem rule_9749cb09df81_51 (e : Evidence) :
    review check_9749cb09df81_51 e = finding check_9749cb09df81_51.role true ↔ e.sameCase = true ∧
    e.identity check_9749cb09df81_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9749cb09df81_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9749cb09df81_51.office check_9749cb09df81_51.remit = .yes :=
  seen_iff check_9749cb09df81_51 e
example : tests check_9749cb09df81_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当培育信息消费市场，丰富信息消费内容，规范信息交易行为，促进信息消费。
机构身份与应办事项记录
-/
def check_9749cb09df81_57 : Rule :=
  ⟨"市、县（市、区）人民政府", "培育信息消费市场，丰富信息消费内容，规范信息交易行为，促进信息消费", .duty⟩
theorem rule_9749cb09df81_57 (e : Evidence) :
    review check_9749cb09df81_57 e = finding check_9749cb09df81_57.role true ↔ e.sameCase = true ∧
    e.identity check_9749cb09df81_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9749cb09df81_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9749cb09df81_57.office check_9749cb09df81_57.remit = .yes :=
  seen_iff check_9749cb09df81_57 e
example : tests check_9749cb09df81_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
