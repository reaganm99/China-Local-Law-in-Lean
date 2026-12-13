import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十四条（节选）　承担市政工程设施养护、维修的单位违反本条例的规定，未定期对市政工程设施进行养护、维修或者未按照规定的期限修复竣工，或者拒绝接受城市管理综合行政执法部门监督、检查的，由城市管理综合行政执法部门责令限期改正，
责令限期改正事项核对
-/
def check_18b1a9e58074_54 : Rule :=
  ⟨"承担市政工程设施养护、维修的单位违反本条例的规定，未定期对市政工程设施进行养护、维修或者未按照规定的期限修复竣工，或者拒绝接受城市管理综合行政执法部门监督、检查的", "城市管理综合行政执法部门", "改正", .deadline⟩
theorem rule_18b1a9e58074_54 (e : Evidence) :
    review check_18b1a9e58074_54 e = .matched ↔ confirmed check_18b1a9e58074_54 e :=
  matched_iff check_18b1a9e58074_54 e
example : tests check_18b1a9e58074_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
