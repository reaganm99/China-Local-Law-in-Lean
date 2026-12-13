import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十九条（节选）　省、设区的市人民政府有关主管部门可以发布生活垃圾分类指导目录。
机构身份与可选事项记录
-/
def check_10eb88f5813f_19 : Rule :=
  ⟨"省、设区的市人民政府有关主管部门", "发布生活垃圾分类指导目录", .permission⟩
theorem rule_10eb88f5813f_19 (e : Evidence) :
    review check_10eb88f5813f_19 e = finding check_10eb88f5813f_19.role true ↔ e.sameCase = true ∧
    e.identity check_10eb88f5813f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10eb88f5813f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10eb88f5813f_19.office check_10eb88f5813f_19.remit = .yes :=
  seen_iff check_10eb88f5813f_19 e
example : tests check_10eb88f5813f_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
