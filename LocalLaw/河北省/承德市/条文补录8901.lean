import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十五条（节选）　违反本条例第十一条规定，城市市区环境卫生不符合标准的，由城市管理综合执法等有关行政主管部门或者有关乡镇人民政府、街道办事处责令限期改正，
责令限期改正事项核对
-/
def check_aab4eb1745e5_25 : Rule :=
  ⟨"违反本条例第十一条规定，城市市区环境卫生不符合标准的", "城市管理综合执法等有关行政主管部门或者有关乡镇人民政府、街道办事处", "改正", .deadline⟩
theorem rule_aab4eb1745e5_25 (e : Evidence) :
    review check_aab4eb1745e5_25 e = .matched ↔ confirmed check_aab4eb1745e5_25 e :=
  matched_iff check_aab4eb1745e5_25 e
example : tests check_aab4eb1745e5_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
