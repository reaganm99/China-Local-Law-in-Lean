import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十四条（节选）　市、县（区）人民政府应当组织相关部门对城镇和乡村居民利用自有住宅通过“网约房”等形式从事旅游经营活动依法进行规范管理。
机构身份与应办事项记录
-/
def check_6d8022041311_44 : Rule :=
  ⟨"市、县（区）人民政府", "组织相关部门对城镇和乡村居民利用自有住宅通过“网约房”等形式从事旅游经营活动依法进行规范管理", .duty⟩
theorem rule_6d8022041311_44 (e : Evidence) :
    review check_6d8022041311_44 e = finding check_6d8022041311_44.role true ↔ e.sameCase = true ∧
    e.identity check_6d8022041311_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6d8022041311_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6d8022041311_44.office check_6d8022041311_44.remit = .yes :=
  seen_iff check_6d8022041311_44 e
example : tests check_6d8022041311_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
