import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十二条（节选）　镇（乡）人民政府、街道办事处负责组织、协调本辖区内的防控和拆除违法建设工作。
机构身份与职责记录
-/
def check_1e8de67a4b4a_52 : Rule :=
  ⟨"镇（乡）人民政府、街道办事处", "组织、协调本辖区内的防控和拆除违法建设工作", .responsible⟩
theorem rule_1e8de67a4b4a_52 (e : Evidence) :
    review check_1e8de67a4b4a_52 e = finding check_1e8de67a4b4a_52.role true ↔ e.sameCase = true ∧
    e.identity check_1e8de67a4b4a_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e8de67a4b4a_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e8de67a4b4a_52.office check_1e8de67a4b4a_52.remit = .yes :=
  seen_iff check_1e8de67a4b4a_52 e
example : tests check_1e8de67a4b4a_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
