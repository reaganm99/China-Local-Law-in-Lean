import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第三十一条（节选）　公安部门负责市场治安、消防管理，督促市场开办者建立健全治安、消防管理制度。
明示公共机构与工作事项核对
-/
def check_ba7d9dd75abb_31 : Rule :=
  ⟨"公安部门", "负责市场治安、消防管理，督促市场开办者建立健全治安、消防管理制度", .responsible⟩
theorem rule_ba7d9dd75abb_31 (e : Evidence) :
    review check_ba7d9dd75abb_31 e = finding check_ba7d9dd75abb_31.role true ↔ e.sameCase = true ∧
    e.identity check_ba7d9dd75abb_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ba7d9dd75abb_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ba7d9dd75abb_31.office check_ba7d9dd75abb_31.remit = .yes :=
  seen_iff check_ba7d9dd75abb_31 e
example : tests check_ba7d9dd75abb_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四条（节选）　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，推动实现生活垃圾减量化、资源化、无害化。
明示公共机构与工作事项核对
-/
def check_4f9a76a581cd_4 : Rule :=
  ⟨"生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则，推动实现生活垃圾减量化、资源化、无害化", .responsible⟩
theorem rule_4f9a76a581cd_4 (e : Evidence) :
    review check_4f9a76a581cd_4 e = finding check_4f9a76a581cd_4.role true ↔ e.sameCase = true ∧
    e.identity check_4f9a76a581cd_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f9a76a581cd_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f9a76a581cd_4.office check_4f9a76a581cd_4.remit = .yes :=
  seen_iff check_4f9a76a581cd_4 e
example : tests check_4f9a76a581cd_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
