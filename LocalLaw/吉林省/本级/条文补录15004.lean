import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第五十八条（节选）　省人民政府鼓励科研机构、高等院校与种子企业协同合作，引导科研成果、科研人才等要素向种子企业流动，鼓励育种科研人员创新创业，加大种业人才培养力度。
明示公共机构与工作事项核对
-/
def check_77ac511e913e_58 : Rule :=
  ⟨"省人民政府", "鼓励科研机构、高等院校与种子企业协同合作，引导科研成果、科研人才等要素向种子企业流动，鼓励育种科研人员创新创业，加大种业人才培养力度", .responsible⟩
theorem rule_77ac511e913e_58 (e : Evidence) :
    review check_77ac511e913e_58 e = finding check_77ac511e913e_58.role true ↔ e.sameCase = true ∧
    e.identity check_77ac511e913e_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77ac511e913e_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77ac511e913e_58.office check_77ac511e913e_58.remit = .yes :=
  seen_iff check_77ac511e913e_58 e
example : tests check_77ac511e913e_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
