import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七条（节选）　乡镇人民政府、街道办事处负责有关社会救助的申请受理、调查审核、动态管理等工作。
机构身份与职责记录
-/
def check_719fa6e5c2d3_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "有关社会救助的申请受理、调查审核、动态管理等工作", .responsible⟩
theorem rule_719fa6e5c2d3_7 (e : Evidence) :
    review check_719fa6e5c2d3_7 e = finding check_719fa6e5c2d3_7.role true ↔ e.sameCase = true ∧
    e.identity check_719fa6e5c2d3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_719fa6e5c2d3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_719fa6e5c2d3_7.office check_719fa6e5c2d3_7.remit = .yes :=
  seen_iff check_719fa6e5c2d3_7 e
example : tests check_719fa6e5c2d3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
