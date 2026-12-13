import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第二十六条（节选）　违反本条例第十条第二款规定，施工单位将扬尘污染防治费用挪作他用，导致扬尘污染防治措施落实不到位的，由住房城乡建设主管部门或者其他负有扬尘污染防治监督管理职责的部门责令限期改正；
责令限期改正事项核对
-/
def check_da13e6aa35ea_26 : Rule :=
  ⟨"违反本条例第十条第二款规定，施工单位将扬尘污染防治费用挪作他用，导致扬尘污染防治措施落实不到位的", "住房城乡建设主管部门或者其他负有扬尘污染防治监督管理职责的部门", "改正", .deadline⟩
theorem rule_da13e6aa35ea_26 (e : Evidence) :
    review check_da13e6aa35ea_26 e = .matched ↔ confirmed check_da13e6aa35ea_26 e :=
  matched_iff check_da13e6aa35ea_26 e
example : tests check_da13e6aa35ea_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
