import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十四条（节选）　市人民政府可以根据实际情况以共有产权（自住）等方式向符合条件的申请家庭配售社会保障性住房，申请条件和分配程序、具体实施的时间等由市人民政府另行规定。
机构身份与可选事项记录
-/
def check_8714938a5e45_24 : Rule :=
  ⟨"市人民政府", "根据实际情况以共有产权（自住）等方式向符合条件的申请家庭配售社会保障性住房，申请条件和分配程序、具体实施的时间等由市人民政府另行规定", .permission⟩
theorem rule_8714938a5e45_24 (e : Evidence) :
    review check_8714938a5e45_24 e = finding check_8714938a5e45_24.role true ↔ e.sameCase = true ∧
    e.identity check_8714938a5e45_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8714938a5e45_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8714938a5e45_24.office check_8714938a5e45_24.remit = .yes :=
  seen_iff check_8714938a5e45_24 e
example : tests check_8714938a5e45_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
