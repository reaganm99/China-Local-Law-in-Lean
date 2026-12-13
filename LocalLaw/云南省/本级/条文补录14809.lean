import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十六条（节选）　违反本条例第二十八条第五项规定的，由管理专利工作的部门或者有关部门责令停止违法行为，
责令停止事项核对
-/
def check_8db0bf5a8a17_36 : Rule :=
  ⟨"违反本条例第二十八条第五项规定的", "管理专利工作的部门或者有关部门", "停止违法行为", .unspecified⟩
theorem rule_8db0bf5a8a17_36 (e : Evidence) :
    review check_8db0bf5a8a17_36 e = .matched ↔ confirmed check_8db0bf5a8a17_36 e :=
  matched_iff check_8db0bf5a8a17_36 e
example : tests check_8db0bf5a8a17_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
