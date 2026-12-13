import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十七条（节选）　游客擅自进入未开发、未开放区域的，由具有监管职责的部门责令停止违法行为，
责令停止事项核对
-/
def check_767f05af29a5_47 : Rule :=
  ⟨"游客擅自进入未开发、未开放区域的", "具有监管职责的部门", "停止违法行为", .unspecified⟩
theorem rule_767f05af29a5_47 (e : Evidence) :
    review check_767f05af29a5_47 e = .matched ↔ confirmed check_767f05af29a5_47 e :=
  matched_iff check_767f05af29a5_47 e
example : tests check_767f05af29a5_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
