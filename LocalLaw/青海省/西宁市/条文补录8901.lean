import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十七条（节选）　市政设施管理维护机构或者养护维修单位违反本条例规定，未定期对城市道路进行养护、维修或者未按照规定的期限修复竣工，并拒绝接受市政设施行政主管部门监督、检查的，由市、县（区）市政设施行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_972e51a6eb71_47 : Rule :=
  ⟨"市政设施管理维护机构或者养护维修单位违反本条例规定，未定期对城市道路进行养护、维修或者未按照规定的期限修复竣工，并拒绝接受市政设施行政主管部门监督、检查的", "市、县（区）市政设施行政主管部门", "改正", .deadline⟩
theorem rule_972e51a6eb71_47 (e : Evidence) :
    review check_972e51a6eb71_47 e = .matched ↔ confirmed check_972e51a6eb71_47 e :=
  matched_iff check_972e51a6eb71_47 e
example : tests check_972e51a6eb71_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
