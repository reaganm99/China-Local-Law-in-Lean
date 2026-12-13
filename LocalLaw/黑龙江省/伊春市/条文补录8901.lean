import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第十七条（节选）　违反本条例规定，森林经营单位未尽到管护责任的，由红松保护行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_5c992a948841_17 : Rule :=
  ⟨"违反本条例规定，森林经营单位未尽到管护责任的", "红松保护行政主管部门", "改正", .deadline⟩
theorem rule_5c992a948841_17 (e : Evidence) :
    review check_5c992a948841_17 e = .matched ↔ confirmed check_5c992a948841_17 e :=
  matched_iff check_5c992a948841_17 e
example : tests check_5c992a948841_17 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
