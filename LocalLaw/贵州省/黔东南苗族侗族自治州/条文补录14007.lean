import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十五条（节选）　违反本条例第四十三条第二款规定，擅自在㵲阳河新设、改设或者扩大排污口的，由县级以上人民政府生态环境主管部门责令限期拆除，
责令限期改正事项核对
-/
def check_5a1b3fc336a1_55 : Rule :=
  ⟨"违反本条例第四十三条第二款规定，擅自在㵲阳河新设、改设或者扩大排污口的", "县级以上人民政府生态环境主管部门", "拆除", .deadline⟩
theorem rule_5a1b3fc336a1_55 (e : Evidence) :
    review check_5a1b3fc336a1_55 e = .matched ↔ confirmed check_5a1b3fc336a1_55 e :=
  matched_iff check_5a1b3fc336a1_55 e
example : tests check_5a1b3fc336a1_55 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
