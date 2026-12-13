import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第二十六条（节选）　违反本条例第十六条第一款规定，犬只出户未由成年人携带的，由城乡管理和综合执法部门责令改正，
责令改正事项核对
-/
def check_88a671645e71_26 : Rule :=
  ⟨"违反本条例第十六条第一款规定，犬只出户未由成年人携带的", "城乡管理和综合执法部门", "改正", .unspecified⟩
theorem rule_88a671645e71_26 (e : Evidence) :
    review check_88a671645e71_26 e = .matched ↔ confirmed check_88a671645e71_26 e :=
  matched_iff check_88a671645e71_26 e
example : tests check_88a671645e71_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
