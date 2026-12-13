import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第四十一条（节选）　违反本条例规定，保护单位无正当理由不履行保护义务的，由同级文化主管部门责令限期改正；
责令限期改正事项核对
-/
def check_1a8d9de1585a_41 : Rule :=
  ⟨"违反本条例规定，保护单位无正当理由不履行保护义务的", "同级文化主管部门", "改正", .deadline⟩
theorem rule_1a8d9de1585a_41 (e : Evidence) :
    review check_1a8d9de1585a_41 e = .matched ↔ confirmed check_1a8d9de1585a_41 e :=
  matched_iff check_1a8d9de1585a_41 e
example : tests check_1a8d9de1585a_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
