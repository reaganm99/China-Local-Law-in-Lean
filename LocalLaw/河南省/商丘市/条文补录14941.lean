import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第三十条（节选）　市城乡一体化示范区管理委员会根据市人民政府的授权，依照本条例做好辖区内居民住宅区消防安全管理工作。
明示公共机构与工作事项核对
-/
def check_a8c97fc4fc55_30 : Rule :=
  ⟨"市城乡一体化示范区管理委员会", "根据市人民政府的授权，依照本条例做好辖区内居民住宅区消防安全管理工作", .responsible⟩
theorem rule_a8c97fc4fc55_30 (e : Evidence) :
    review check_a8c97fc4fc55_30 e = finding check_a8c97fc4fc55_30.role true ↔ e.sameCase = true ∧
    e.identity check_a8c97fc4fc55_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8c97fc4fc55_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8c97fc4fc55_30.office check_a8c97fc4fc55_30.remit = .yes :=
  seen_iff check_a8c97fc4fc55_30 e
example : tests check_a8c97fc4fc55_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
