import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十二条（节选）　市、县级教育、人力资源和社会保障部门应当加强专门学校、专门班级师资队伍建设，在教职工职称评定和工资待遇等方面给予政策倾斜，并为专门学校、专门班级配备驻校或者联系学校的青少年事务社会工作者。
机构身份与应办事项记录
-/
def check_81ba530044de_32 : Rule :=
  ⟨"市、县级教育、人力资源和社会保障部门", "加强专门学校、专门班级师资队伍建设，在教职工职称评定和工资待遇等方面给予政策倾斜，并为专门学校、专门班级配备驻校或者联系学校的青少年事务社会工作者", .duty⟩
theorem rule_81ba530044de_32 (e : Evidence) :
    review check_81ba530044de_32 e = finding check_81ba530044de_32.role true ↔ e.sameCase = true ∧
    e.identity check_81ba530044de_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81ba530044de_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81ba530044de_32.office check_81ba530044de_32.remit = .yes :=
  seen_iff check_81ba530044de_32 e
example : tests check_81ba530044de_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
