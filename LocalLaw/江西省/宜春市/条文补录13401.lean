import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第七条（节选）　市人民政府确定的四方井水库管理机构负责四方井水库饮用水水源保护日常管理工作。
机构身份与职责记录
-/
def check_8c1344660cc4_7 : Rule :=
  ⟨"市人民政府确定的四方井水库管理机构", "四方井水库饮用水水源保护日常管理工作", .responsible⟩
theorem rule_8c1344660cc4_7 (e : Evidence) :
    review check_8c1344660cc4_7 e = finding check_8c1344660cc4_7.role true ↔ e.sameCase = true ∧
    e.identity check_8c1344660cc4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c1344660cc4_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c1344660cc4_7.office check_8c1344660cc4_7.remit = .yes :=
  seen_iff check_8c1344660cc4_7 e
example : tests check_8c1344660cc4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
