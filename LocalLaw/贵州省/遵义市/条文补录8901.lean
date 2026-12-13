import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十三条（节选）　已建成的水库、水电站不符合生态流量管理要求的，由水行政主管部门会同其他有关部门责令限期整改；
责令限期改正事项核对
-/
def check_1c72648fcff6_23 : Rule :=
  ⟨"已建成的水库、水电站不符合生态流量管理要求的", "水行政主管部门会同其他有关部门", "整改", .deadline⟩
theorem rule_1c72648fcff6_23 (e : Evidence) :
    review check_1c72648fcff6_23 e = .matched ↔ confirmed check_1c72648fcff6_23 e :=
  matched_iff check_1c72648fcff6_23 e
example : tests check_1c72648fcff6_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
