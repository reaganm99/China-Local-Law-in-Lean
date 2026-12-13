import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第三十三条（节选）　违反本条例第十七条第一款规定，未经许可擅自设置临时大型户外广告的，由城市管理主管部门责令限期改正；
责令限期改正事项核对
-/
def check_8469af3207e6_33 : Rule :=
  ⟨"违反本条例第十七条第一款规定，未经许可擅自设置临时大型户外广告的", "城市管理主管部门", "改正", .deadline⟩
theorem rule_8469af3207e6_33 (e : Evidence) :
    review check_8469af3207e6_33 e = .matched ↔ confirmed check_8469af3207e6_33 e :=
  matched_iff check_8469af3207e6_33 e
example : tests check_8469af3207e6_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
