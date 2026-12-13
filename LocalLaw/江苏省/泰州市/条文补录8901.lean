import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四十三条（节选）　违反本条例第二十三条规定，公共体育场地设施管理维护单位未履行职责的，由体育主管部门责令限期改正；
责令限期改正事项核对
-/
def check_213cdfb1590b_43 : Rule :=
  ⟨"违反本条例第二十三条规定，公共体育场地设施管理维护单位未履行职责的", "体育主管部门", "改正", .deadline⟩
theorem rule_213cdfb1590b_43 (e : Evidence) :
    review check_213cdfb1590b_43 e = .matched ↔ confirmed check_213cdfb1590b_43 e :=
  matched_iff check_213cdfb1590b_43 e
example : tests check_213cdfb1590b_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
