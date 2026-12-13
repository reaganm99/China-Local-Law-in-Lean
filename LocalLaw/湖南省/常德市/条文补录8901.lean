import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第三十五条（节选）　违反本条例规定，非法转让宅基地的，由县级以上人民政府农业农村部门或者受其委托的乡镇人民政府责令限期改正，
责令限期改正事项核对
-/
def check_b4cd5f3e43f3_35 : Rule :=
  ⟨"违反本条例规定，非法转让宅基地的", "县级以上人民政府农业农村部门或者受其委托的乡镇人民政府", "改正", .deadline⟩
theorem rule_b4cd5f3e43f3_35 (e : Evidence) :
    review check_b4cd5f3e43f3_35 e = .matched ↔ confirmed check_b4cd5f3e43f3_35 e :=
  matched_iff check_b4cd5f3e43f3_35 e
example : tests check_b4cd5f3e43f3_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
