import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第三十一条（节选）　公民、法人和其他组织依法在国有和集体所有的林地上植树造林，营造的林木归其所有，并纳入采伐限额管理；
分句明示机构与承办事项
-/
def check_858cca8d8c7f_31 : Rule :=
  ⟨"公民、法人和其他组织", "依法在国有和集体所有的林地上植树造林，营造的林木归其所有，并纳入采伐限额管理", .responsible⟩
theorem rule_858cca8d8c7f_31 (e : Evidence) :
    review check_858cca8d8c7f_31 e = finding check_858cca8d8c7f_31.role true ↔ e.sameCase = true ∧
    e.identity check_858cca8d8c7f_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_858cca8d8c7f_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_858cca8d8c7f_31.office check_858cca8d8c7f_31.remit = .yes :=
  seen_iff check_858cca8d8c7f_31 e
example : tests check_858cca8d8c7f_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
