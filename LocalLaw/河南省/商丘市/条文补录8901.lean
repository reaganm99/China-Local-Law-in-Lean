import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第十九条（节选）　违反本条例第八条第一款的规定，建设单位未将扬尘污染防治费用列入工程造价的，由住房城乡建设部门或者其他负有扬尘污染防治监督管理职责的部门责令限期改正；
责令限期改正事项核对
-/
def check_331a29eef70e_19 : Rule :=
  ⟨"违反本条例第八条第一款的规定，建设单位未将扬尘污染防治费用列入工程造价的", "住房城乡建设部门或者其他负有扬尘污染防治监督管理职责的部门", "改正", .deadline⟩
theorem rule_331a29eef70e_19 (e : Evidence) :
    review check_331a29eef70e_19 e = .matched ↔ confirmed check_331a29eef70e_19 e :=
  matched_iff check_331a29eef70e_19 e
example : tests check_331a29eef70e_19 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
