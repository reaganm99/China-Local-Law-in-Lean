import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第二十五条（节选）　违反本规定，情节严重，对文物造成重大损失的，由文物行政管理部门责令停止破坏行为，
责令停止事项核对
-/
def check_57bc783eebab_25 : Rule :=
  ⟨"违反本规定，情节严重，对文物造成重大损失的", "文物行政管理部门", "停止破坏行为", .unspecified⟩
theorem rule_57bc783eebab_25 (e : Evidence) :
    review check_57bc783eebab_25 e = .matched ↔ confirmed check_57bc783eebab_25 e :=
  matched_iff check_57bc783eebab_25 e
example : tests check_57bc783eebab_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
