import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第四十四条（节选）　学校及其工作人员违反本条例规定，不履行学生心理健康促进工作职责的，由学校的主管部门责令限期改正；
责令限期改正事项核对
-/
def check_fc0418839e1d_44 : Rule :=
  ⟨"学校及其工作人员违反本条例规定，不履行学生心理健康促进工作职责的", "学校的主管部门", "改正", .deadline⟩
theorem rule_fc0418839e1d_44 (e : Evidence) :
    review check_fc0418839e1d_44 e = .matched ↔ confirmed check_fc0418839e1d_44 e :=
  matched_iff check_fc0418839e1d_44 e
example : tests check_fc0418839e1d_44 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
