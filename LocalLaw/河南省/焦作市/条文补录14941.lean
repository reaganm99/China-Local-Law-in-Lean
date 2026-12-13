import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三十五条（节选）　市城乡一体化示范区管理委员会根据市人民政府的授权，依照本条例做好养老服务相关工作。
明示公共机构与工作事项核对
-/
def check_fcbba564cc12_35 : Rule :=
  ⟨"市城乡一体化示范区管理委员会", "根据市人民政府的授权，依照本条例做好养老服务相关工作", .responsible⟩
theorem rule_fcbba564cc12_35 (e : Evidence) :
    review check_fcbba564cc12_35 e = finding check_fcbba564cc12_35.role true ↔ e.sameCase = true ∧
    e.identity check_fcbba564cc12_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcbba564cc12_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcbba564cc12_35.office check_fcbba564cc12_35.remit = .yes :=
  seen_iff check_fcbba564cc12_35 e
example : tests check_fcbba564cc12_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第四十一条（节选）　市城乡一体化示范区管理委员会按照市人民政府授权的管理范围，依照本条例做好辖区内大气污染防治工作。
明示公共机构与工作事项核对
-/
def check_0abe56a7124d_41 : Rule :=
  ⟨"市城乡一体化示范区管理委员会", "按照市人民政府授权的管理范围，依照本条例做好辖区内大气污染防治工作", .responsible⟩
theorem rule_0abe56a7124d_41 (e : Evidence) :
    review check_0abe56a7124d_41 e = finding check_0abe56a7124d_41.role true ↔ e.sameCase = true ∧
    e.identity check_0abe56a7124d_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abe56a7124d_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abe56a7124d_41.office check_0abe56a7124d_41.remit = .yes :=
  seen_iff check_0abe56a7124d_41 e
example : tests check_0abe56a7124d_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
