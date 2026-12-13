import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第二十二条（节选）　市、县（市）人民政府应当组织建设智慧停车公共服务信息系统，定期开展停车普查，对停车设施实行动态管理，为公众提供停车信息服务。
机构身份与应办事项记录
-/
def check_30470bf9a6cb_22 : Rule :=
  ⟨"市、县（市）人民政府", "组织建设智慧停车公共服务信息系统，定期开展停车普查，对停车设施实行动态管理，为公众提供停车信息服务", .duty⟩
theorem rule_30470bf9a6cb_22 (e : Evidence) :
    review check_30470bf9a6cb_22 e = finding check_30470bf9a6cb_22.role true ↔ e.sameCase = true ∧
    e.identity check_30470bf9a6cb_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30470bf9a6cb_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30470bf9a6cb_22.office check_30470bf9a6cb_22.remit = .yes :=
  seen_iff check_30470bf9a6cb_22 e
example : tests check_30470bf9a6cb_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
