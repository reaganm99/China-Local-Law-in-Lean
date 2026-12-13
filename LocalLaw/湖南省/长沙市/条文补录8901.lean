import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十六条（节选）　违反本条例第十条第二款规定的，由民政部门责令限期改正；
责令限期改正事项核对
-/
def check_34afc8529bbb_26 : Rule :=
  ⟨"违反本条例第十条第二款规定的", "民政部门", "改正", .deadline⟩
theorem rule_34afc8529bbb_26 (e : Evidence) :
    review check_34afc8529bbb_26 e = .matched ↔ confirmed check_34afc8529bbb_26 e :=
  matched_iff check_34afc8529bbb_26 e
example : tests check_34afc8529bbb_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
