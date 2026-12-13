import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十一条（节选）　市人民政府应当根据分类标准制定生活垃圾的具体分类目录，并向社会公布。
机构身份与应办事项记录
-/
def check_f7489d76a3d3_11 : Rule :=
  ⟨"市人民政府", "根据分类标准制定生活垃圾的具体分类目录，并向社会公布", .duty⟩
theorem rule_f7489d76a3d3_11 (e : Evidence) :
    review check_f7489d76a3d3_11 e = finding check_f7489d76a3d3_11.role true ↔ e.sameCase = true ∧
    e.identity check_f7489d76a3d3_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7489d76a3d3_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7489d76a3d3_11.office check_f7489d76a3d3_11.remit = .yes :=
  seen_iff check_f7489d76a3d3_11 e
example : tests check_f7489d76a3d3_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
