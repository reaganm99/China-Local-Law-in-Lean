import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第四十一条（节选）　违反本条例第十九条第一款第一项、第二项、第四项规定情形的，由城市管理执法部门责令改正，
责令改正事项核对
-/
def check_9dc1ad2a1490_41 : Rule :=
  ⟨"违反本条例第十九条第一款第一项、第二项、第四项规定情形的", "城市管理执法部门", "改正", .unspecified⟩
theorem rule_9dc1ad2a1490_41 (e : Evidence) :
    review check_9dc1ad2a1490_41 e = .matched ↔ confirmed check_9dc1ad2a1490_41 e :=
  matched_iff check_9dc1ad2a1490_41 e
example : tests check_9dc1ad2a1490_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
