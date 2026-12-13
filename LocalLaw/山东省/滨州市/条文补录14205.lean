import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十二条（节选）　市、县（市、区）人民政府有关部门以及公用企事业单位应当按照国家统一的规定和标准，向公共数据主管部门实时全量归集原始数据，实现公共数据的共享交换和开放应用。
机构身份与应办事项记录
-/
def check_fa8180bf238a_22 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门以及公用企事业单位", "按照国家统一的规定和标准，向公共数据主管部门实时全量归集原始数据，实现公共数据的共享交换和开放应用", .duty⟩
theorem rule_fa8180bf238a_22 (e : Evidence) :
    review check_fa8180bf238a_22 e = finding check_fa8180bf238a_22.role true ↔ e.sameCase = true ∧
    e.identity check_fa8180bf238a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa8180bf238a_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa8180bf238a_22.office check_fa8180bf238a_22.remit = .yes :=
  seen_iff check_fa8180bf238a_22 e
example : tests check_fa8180bf238a_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第十六条（节选）　城区道路行政主管部门应当依法行使管理职能，加强城区道路综合管理，依照法定职权查处违反法律法规和本条例规定的行为。
机构身份与应办事项记录
-/
def check_ab4a4b09ee0a_16 : Rule :=
  ⟨"城区道路行政主管部门", "依法行使管理职能，加强城区道路综合管理，依照法定职权查处违反法律法规和本条例规定的行为", .duty⟩
theorem rule_ab4a4b09ee0a_16 (e : Evidence) :
    review check_ab4a4b09ee0a_16 e = finding check_ab4a4b09ee0a_16.role true ↔ e.sameCase = true ∧
    e.identity check_ab4a4b09ee0a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ab4a4b09ee0a_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ab4a4b09ee0a_16.office check_ab4a4b09ee0a_16.remit = .yes :=
  seen_iff check_ab4a4b09ee0a_16 e
example : tests check_ab4a4b09ee0a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
