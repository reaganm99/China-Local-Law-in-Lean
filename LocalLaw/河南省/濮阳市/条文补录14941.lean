import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第三十二条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管理委员会根据市人民政府的授权，依照本条例做好辖区内的文明行为促进工作。
明示公共机构与工作事项核对
-/
def check_1c24497c05ff_32 : Rule :=
  ⟨"濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管理委员会", "根据市人民政府的授权，依照本条例做好辖区内的文明行为促进工作", .responsible⟩
theorem rule_1c24497c05ff_32 (e : Evidence) :
    review check_1c24497c05ff_32 e = finding check_1c24497c05ff_32.role true ↔ e.sameCase = true ∧
    e.identity check_1c24497c05ff_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1c24497c05ff_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1c24497c05ff_32.office check_1c24497c05ff_32.remit = .yes :=
  seen_iff check_1c24497c05ff_32 e
example : tests check_1c24497c05ff_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
