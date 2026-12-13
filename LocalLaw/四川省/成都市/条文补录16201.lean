import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第八条（节选）　出口产品使用的计量单位依据合同约定。
分句明示机构与承办事项
-/
def check_0cf9e7f12707_8 : Rule :=
  ⟨"出口产品使用的计量单位", "依据合同约定", .responsible⟩
theorem rule_0cf9e7f12707_8 (e : Evidence) :
    review check_0cf9e7f12707_8 e = finding check_0cf9e7f12707_8.role true ↔ e.sameCase = true ∧
    e.identity check_0cf9e7f12707_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cf9e7f12707_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cf9e7f12707_8.office check_0cf9e7f12707_8.remit = .yes :=
  seen_iff check_0cf9e7f12707_8 e
example : tests check_0cf9e7f12707_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第五条（节选）　工商、质量技术监督、卫生、食品药品监督、商务、环保、渔业、林业等有关部门按照法律、法规规定，在各自职责范围内做好食用农产品质量安全的相关工作。
分句明示机构与承办事项
-/
def check_1c42001855f0_5 : Rule :=
  ⟨"工商、质量技术监督、卫生、食品药品监督、商务、环保、渔业、林业等有关部门", "按照法律、法规规定，在各自职责范围内做好食用农产品质量安全的相关工作", .responsible⟩
theorem rule_1c42001855f0_5 (e : Evidence) :
    review check_1c42001855f0_5 e = finding check_1c42001855f0_5.role true ↔ e.sameCase = true ∧
    e.identity check_1c42001855f0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c42001855f0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c42001855f0_5.office check_1c42001855f0_5.remit = .yes :=
  seen_iff check_1c42001855f0_5 e
example : tests check_1c42001855f0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
