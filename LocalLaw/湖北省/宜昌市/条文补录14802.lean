import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第九条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当开展依法养犬、文明养犬、狂犬病防治等宣传教育。
机构身份与应办事项记录
-/
def check_6274aa828133_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", "开展依法养犬、文明养犬、狂犬病防治等宣传教育", .duty⟩
theorem rule_6274aa828133_9 (e : Evidence) :
    review check_6274aa828133_9 e = finding check_6274aa828133_9.role true ↔ e.sameCase = true ∧
    e.identity check_6274aa828133_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6274aa828133_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6274aa828133_9.office check_6274aa828133_9.remit = .yes :=
  seen_iff check_6274aa828133_9 e
example : tests check_6274aa828133_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
