import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十九条（节选）　违反本条例第十条第二款规定，施工单位挪用列入工程概算的扬尘污染防治费用的，由负有扬尘污染防治监督管理职责的部门根据职责分工责令限期改正，
责令限期改正事项核对
-/
def check_c1a3000fc9b2_29 : Rule :=
  ⟨"违反本条例第十条第二款规定，施工单位挪用列入工程概算的扬尘污染防治费用的", "负有扬尘污染防治监督管理职责的部门根据职责分工", "改正", .deadline⟩
theorem rule_c1a3000fc9b2_29 (e : Evidence) :
    review check_c1a3000fc9b2_29 e = .matched ↔ confirmed check_c1a3000fc9b2_29 e :=
  matched_iff check_c1a3000fc9b2_29 e
example : tests check_c1a3000fc9b2_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
