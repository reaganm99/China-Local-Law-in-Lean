import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第三条（节选）　市、县级人民政府应当加强对排水与污水处理工作的领导与管理，将排水与污水处理工作纳入国民经济和社会发展规划，保障排水与污水处理资金投入，协调、处理排水与污水处理活动重大事项。
机构身份与应办事项记录
-/
def check_f9432a4443f3_3 : Rule :=
  ⟨"市、县级人民政府", "加强对排水与污水处理工作的领导与管理，将排水与污水处理工作纳入国民经济和社会发展规划，保障排水与污水处理资金投入，协调、处理排水与污水处理活动重大事项", .duty⟩
theorem rule_f9432a4443f3_3 (e : Evidence) :
    review check_f9432a4443f3_3 e = finding check_f9432a4443f3_3.role true ↔ e.sameCase = true ∧
    e.identity check_f9432a4443f3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f9432a4443f3_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f9432a4443f3_3.office check_f9432a4443f3_3.remit = .yes :=
  seen_iff check_f9432a4443f3_3 e
example : tests check_f9432a4443f3_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
