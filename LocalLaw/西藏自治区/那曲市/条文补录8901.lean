import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十六条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其所在单位或者上级主管部门责令改正，
责令改正事项核对
-/
def check_ab5c970de08e_36 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的", "其所在单位或者上级主管部门", "改正", .unspecified⟩
theorem rule_ab5c970de08e_36 (e : Evidence) :
    review check_ab5c970de08e_36 e = .matched ↔ confirmed check_ab5c970de08e_36 e :=
  matched_iff check_ab5c970de08e_36 e
example : tests check_ab5c970de08e_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
