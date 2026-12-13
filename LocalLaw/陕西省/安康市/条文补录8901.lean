import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第九十二条（节选）　专业经营单位拒不承担维修、养护和管理等责任的，由相关主管部门或者专业监管部门责令限期改正；
责令限期改正事项核对
-/
def check_653562bb8a03_92 : Rule :=
  ⟨"专业经营单位拒不承担维修、养护和管理等责任的", "相关主管部门或者专业监管部门", "改正", .deadline⟩
theorem rule_653562bb8a03_92 (e : Evidence) :
    review check_653562bb8a03_92 e = .matched ↔ confirmed check_653562bb8a03_92 e :=
  matched_iff check_653562bb8a03_92 e
example : tests check_653562bb8a03_92 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
