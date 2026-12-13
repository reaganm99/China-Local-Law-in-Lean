import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十九条（节选）　工业遗产保护单位保护责任人无正当理由拒不履行日常维护管理等保护责任的，由文物行政主管部门责令改正。
责令改正事项核对
-/
def check_6215f8bd69db_29 : Rule :=
  ⟨"工业遗产保护单位保护责任人无正当理由拒不履行日常维护管理等保护责任的", "文物行政主管部门", "改正", .unspecified⟩
theorem rule_6215f8bd69db_29 (e : Evidence) :
    review check_6215f8bd69db_29 e = .matched ↔ confirmed check_6215f8bd69db_29 e :=
  matched_iff check_6215f8bd69db_29 e
example : tests check_6215f8bd69db_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
