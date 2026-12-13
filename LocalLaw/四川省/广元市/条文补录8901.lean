import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第三十条（节选）　违反本条例第二十一条第二款规定，损坏或者擅自移动海绵城市设施警示标识的，由城管执法部门或者其他有关主管部门责令限期改正，
责令限期改正事项核对
-/
def check_f0810309e45a_30 : Rule :=
  ⟨"违反本条例第二十一条第二款规定，损坏或者擅自移动海绵城市设施警示标识的", "城管执法部门或者其他有关主管部门", "改正", .deadline⟩
theorem rule_f0810309e45a_30 (e : Evidence) :
    review check_f0810309e45a_30 e = .matched ↔ confirmed check_f0810309e45a_30 e :=
  matched_iff check_f0810309e45a_30 e
example : tests check_f0810309e45a_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第三十一条（节选）　违反本条例第二十二条第一款规定，擅自挖掘、拆除、改动、占用或者损坏海绵城市设施的，由城管执法部门或者其他有关主管部门责令限期改正，
责令限期改正事项核对
-/
def check_f0810309e45a_31 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，擅自挖掘、拆除、改动、占用或者损坏海绵城市设施的", "城管执法部门或者其他有关主管部门", "改正", .deadline⟩
theorem rule_f0810309e45a_31 (e : Evidence) :
    review check_f0810309e45a_31 e = .matched ↔ confirmed check_f0810309e45a_31 e :=
  matched_iff check_f0810309e45a_31 e
example : tests check_f0810309e45a_31 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
