import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第二十四条（节选）　市、县（区）人民政府和有关部门应当建立健全文明行为表彰奖励、关爱帮扶制度。
机构身份与应办事项记录
-/
def check_c36ce0762149_24 : Rule :=
  ⟨"市、县（区）人民政府和有关部门", "建立健全文明行为表彰奖励、关爱帮扶制度", .duty⟩
theorem rule_c36ce0762149_24 (e : Evidence) :
    review check_c36ce0762149_24 e = finding check_c36ce0762149_24.role true ↔ e.sameCase = true ∧
    e.identity check_c36ce0762149_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c36ce0762149_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c36ce0762149_24.office check_c36ce0762149_24.remit = .yes :=
  seen_iff check_c36ce0762149_24 e
example : tests check_c36ce0762149_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四条（节选）　市城市管理主管部门可以根据经济社会发展水平、技术条件、生活垃圾特性和处理利用需要对垃圾分类标准进行修订，修订后经市人民政府批准后实施，并向社会公布。
机构身份与可选事项记录
-/
def check_31c67b253720_4 : Rule :=
  ⟨"市城市管理主管部门", "根据经济社会发展水平、技术条件、生活垃圾特性和处理利用需要对垃圾分类标准进行修订，修订后经市人民政府批准后实施，并向社会公布", .permission⟩
theorem rule_31c67b253720_4 (e : Evidence) :
    review check_31c67b253720_4 e = finding check_31c67b253720_4.role true ↔ e.sameCase = true ∧
    e.identity check_31c67b253720_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31c67b253720_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31c67b253720_4.office check_31c67b253720_4.remit = .yes :=
  seen_iff check_31c67b253720_4 e
example : tests check_31c67b253720_4 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
