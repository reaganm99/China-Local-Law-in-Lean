import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十条（节选）　市人民政府农牧主管部门会同生态环境主管部门、财政部门制定本市农药包装废弃物回收处置办法，保障农药包装废弃物回收处置工作的开展。
分句明示机构与承办事项
-/
def check_96e963d41a3b_20 : Rule :=
  ⟨"市人民政府农牧主管部门", "会同生态环境主管部门、财政部门制定本市农药包装废弃物回收处置办法，保障农药包装废弃物回收处置工作的开展", .responsible⟩
theorem rule_96e963d41a3b_20 (e : Evidence) :
    review check_96e963d41a3b_20 e = finding check_96e963d41a3b_20.role true ↔ e.sameCase = true ∧
    e.identity check_96e963d41a3b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_96e963d41a3b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_96e963d41a3b_20.office check_96e963d41a3b_20.remit = .yes :=
  seen_iff check_96e963d41a3b_20 e
example : tests check_96e963d41a3b_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第五条（节选）　城市管理综合执法部门负责遗弃犬、遗失犬、流浪犬的捕捉及送交等工作，依法查处因养犬人管束不善而损坏、影响市容环境卫生的行为。
分句明示机构与承办事项
-/
def check_dd0c30e2b8cb_5 : Rule :=
  ⟨"城市管理综合执法部门", "负责遗弃犬、遗失犬、流浪犬的捕捉及送交等工作，依法查处因养犬人管束不善而损坏、影响市容环境卫生的行为", .responsible⟩
theorem rule_dd0c30e2b8cb_5 (e : Evidence) :
    review check_dd0c30e2b8cb_5 e = finding check_dd0c30e2b8cb_5.role true ↔ e.sameCase = true ∧
    e.identity check_dd0c30e2b8cb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dd0c30e2b8cb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dd0c30e2b8cb_5.office check_dd0c30e2b8cb_5.remit = .yes :=
  seen_iff check_dd0c30e2b8cb_5 e
example : tests check_dd0c30e2b8cb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
