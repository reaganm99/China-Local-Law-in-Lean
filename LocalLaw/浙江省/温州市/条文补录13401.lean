import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其有关部门应当按照新时代“两个健康”先行区建设工作需要，制定相关实施规范和具体办法，并定期评估政策执行情况和实施效果，及时清理不符合新时代“两个健康”先行区建设工作要求的政策措施。
机构身份与应办事项记录
-/
def check_9fe79acee7f5_45 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "按照新时代“两个健康”先行区建设工作需要，制定相关实施规范和具体办法，并定期评估政策执行情况和实施效果，及时清理不符合新时代“两个健康”先行区建设工作要求的政策措施", .duty⟩
theorem rule_9fe79acee7f5_45 (e : Evidence) :
    review check_9fe79acee7f5_45 e = finding check_9fe79acee7f5_45.role true ↔ e.sameCase = true ∧
    e.identity check_9fe79acee7f5_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fe79acee7f5_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fe79acee7f5_45.office check_9fe79acee7f5_45.remit = .yes :=
  seen_iff check_9fe79acee7f5_45 e
example : tests check_9fe79acee7f5_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第六条（节选）　民政部门主管本行政区域内居家养老服务工作，负责居家养老服务的指导、监督和管理。
机构身份与职责记录
-/
def check_bbae76bc49ab_6 : Rule :=
  ⟨"民政部门", "本行政区域内居家养老服务工作，负责居家养老服务的指导、监督和管理", .responsible⟩
theorem rule_bbae76bc49ab_6 (e : Evidence) :
    review check_bbae76bc49ab_6 e = finding check_bbae76bc49ab_6.role true ↔ e.sameCase = true ∧
    e.identity check_bbae76bc49ab_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbae76bc49ab_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbae76bc49ab_6.office check_bbae76bc49ab_6.remit = .yes :=
  seen_iff check_bbae76bc49ab_6 e
example : tests check_bbae76bc49ab_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
