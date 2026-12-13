import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第五十条（节选）　违反本条例第五章规定，不按规划进行景区建设，或者造成景区生态环境、旅游资源破坏的，由规划、旅游主管部门或者其他有关部门责令停止违法行为，
责令停止事项核对
-/
def check_3511dabcf897_50 : Rule :=
  ⟨"违反本条例第五章规定，不按规划进行景区建设，或者造成景区生态环境、旅游资源破坏的", "规划、旅游主管部门或者其他有关部门", "停止违法行为", .unspecified⟩
theorem rule_3511dabcf897_50 (e : Evidence) :
    review check_3511dabcf897_50 e = .matched ↔ confirmed check_3511dabcf897_50 e :=
  matched_iff check_3511dabcf897_50 e
example : tests check_3511dabcf897_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
