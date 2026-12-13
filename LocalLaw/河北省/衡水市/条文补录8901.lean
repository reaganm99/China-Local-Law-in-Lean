import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第六十二条（节选）　供电、供水、供热、供气等单位违反本条例第三十四条第二款规定，拒不承担维修养护责任的，由有关主管部门或者专业监管部门责令限期改正；
责令限期改正事项核对
-/
def check_56d1cfab6dd6_62 : Rule :=
  ⟨"供电、供水、供热、供气等单位违反本条例第三十四条第二款规定，拒不承担维修养护责任的", "有关主管部门或者专业监管部门", "改正", .deadline⟩
theorem rule_56d1cfab6dd6_62 (e : Evidence) :
    review check_56d1cfab6dd6_62 e = .matched ↔ confirmed check_56d1cfab6dd6_62 e :=
  matched_iff check_56d1cfab6dd6_62 e
example : tests check_56d1cfab6dd6_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
