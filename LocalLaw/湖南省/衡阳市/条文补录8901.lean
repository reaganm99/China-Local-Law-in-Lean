import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第三十一条（节选）　国家机关及国家工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正，
责令改正事项核对
-/
def check_5c08062ae83b_31 : Rule :=
  ⟨"国家机关及国家工作人员在文明行为促进工作中不履行或者不正确履行职责的", "其上级主管部门、监察机关或者所在单位", "改正", .unspecified⟩
theorem rule_5c08062ae83b_31 (e : Evidence) :
    review check_5c08062ae83b_31 e = .matched ↔ confirmed check_5c08062ae83b_31 e :=
  matched_iff check_5c08062ae83b_31 e
example : tests check_5c08062ae83b_31 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
