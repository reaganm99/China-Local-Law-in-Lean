import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十八条（节选）　市、县（市）、区人民政府、监察委员会、人民法院、人民检察院和人民政府有关部门、乡镇人民政府、街道办事处应当依托人大代表联络站开展协商沟通，常态化安排工作人员进站听取意见建议，为人大代表履职提供专业服务，反馈人大代表意见建议的办理等情况。
机构身份与应办事项记录
-/
def check_b7bcab7ca50f_18 : Rule :=
  ⟨"市、县（市）、区人民政府、监察委员会、人民法院、人民检察院和人民政府有关部门、乡镇人民政府、街道办事处", "依托人大代表联络站开展协商沟通，常态化安排工作人员进站听取意见建议，为人大代表履职提供专业服务，反馈人大代表意见建议的办理等情况", .duty⟩
theorem rule_b7bcab7ca50f_18 (e : Evidence) :
    review check_b7bcab7ca50f_18 e = finding check_b7bcab7ca50f_18.role true ↔ e.sameCase = true ∧
    e.identity check_b7bcab7ca50f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b7bcab7ca50f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b7bcab7ca50f_18.office check_b7bcab7ca50f_18.remit = .yes :=
  seen_iff check_b7bcab7ca50f_18 e
example : tests check_b7bcab7ca50f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
