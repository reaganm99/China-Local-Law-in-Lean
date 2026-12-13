import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第六条（节选）　市、县人民政府及其有关部门应当组织开展历史文化遗产保护宣传教育活动，普及保护知识，增强全社会保护意识。
机构身份与应办事项记录
-/
def check_f835dac31e6c_6 : Rule :=
  ⟨"市、县人民政府及其有关部门", "组织开展历史文化遗产保护宣传教育活动，普及保护知识，增强全社会保护意识", .duty⟩
theorem rule_f835dac31e6c_6 (e : Evidence) :
    review check_f835dac31e6c_6 e = finding check_f835dac31e6c_6.role true ↔ e.sameCase = true ∧
    e.identity check_f835dac31e6c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f835dac31e6c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f835dac31e6c_6.office check_f835dac31e6c_6.remit = .yes :=
  seen_iff check_f835dac31e6c_6 e
example : tests check_f835dac31e6c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
