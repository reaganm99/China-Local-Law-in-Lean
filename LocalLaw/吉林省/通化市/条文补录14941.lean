import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十九条（节选）　常务委员会决定任命的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓。
明示公共机构与工作事项核对
-/
def check_f389d2a4726d_39 : Rule :=
  ⟨"常务委员会", "决定任命的国家工作人员，在依照法定程序产生后，公开进行宪法宣誓", .responsible⟩
theorem rule_f389d2a4726d_39 (e : Evidence) :
    review check_f389d2a4726d_39 e = finding check_f389d2a4726d_39.role true ↔ e.sameCase = true ∧
    e.identity check_f389d2a4726d_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f389d2a4726d_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f389d2a4726d_39.office check_f389d2a4726d_39.remit = .yes :=
  seen_iff check_f389d2a4726d_39 e
example : tests check_f389d2a4726d_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十九条（节选）　市、县（市）人民政府城乡规划主管部门依据控制性详细规划和城市设计，出具规划条件。
明示公共机构与工作事项核对
-/
def check_b6e1b55a61ba_19 : Rule :=
  ⟨"市、县（市）人民政府城乡规划主管部门", "依据控制性详细规划和城市设计，出具规划条件", .responsible⟩
theorem rule_b6e1b55a61ba_19 (e : Evidence) :
    review check_b6e1b55a61ba_19 e = finding check_b6e1b55a61ba_19.role true ↔ e.sameCase = true ∧
    e.identity check_b6e1b55a61ba_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6e1b55a61ba_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6e1b55a61ba_19.office check_b6e1b55a61ba_19.remit = .yes :=
  seen_iff check_b6e1b55a61ba_19 e
example : tests check_b6e1b55a61ba_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
