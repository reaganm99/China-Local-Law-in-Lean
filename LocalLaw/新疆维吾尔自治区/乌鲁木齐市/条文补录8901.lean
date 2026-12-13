import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十三条（节选）　违反本条例第四十三条规定的，由城市热力行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_b5316fb27c78_53 : Rule :=
  ⟨"违反本条例第四十三条规定的", "城市热力行政主管部门", "改正", .deadline⟩
theorem rule_b5316fb27c78_53 (e : Evidence) :
    review check_b5316fb27c78_53 e = .matched ↔ confirmed check_b5316fb27c78_53 e :=
  matched_iff check_b5316fb27c78_53 e
example : tests check_b5316fb27c78_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
