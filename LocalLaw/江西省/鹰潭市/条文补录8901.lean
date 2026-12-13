import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十九条（节选）　承担文明行为促进工作职责的有关部门及其工作人员不履行或者不正确履行本条例规定职责的，由其上级主管部门、监察机关或者所在单位责令改正，
责令改正事项核对
-/
def check_5847a1d72e0f_29 : Rule :=
  ⟨"承担文明行为促进工作职责的有关部门及其工作人员不履行或者不正确履行本条例规定职责的", "其上级主管部门、监察机关或者所在单位", "改正", .unspecified⟩
theorem rule_5847a1d72e0f_29 (e : Evidence) :
    review check_5847a1d72e0f_29 e = .matched ↔ confirmed check_5847a1d72e0f_29 e :=
  matched_iff check_5847a1d72e0f_29 e
example : tests check_5847a1d72e0f_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
