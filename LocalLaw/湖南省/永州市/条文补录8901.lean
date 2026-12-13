import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
原文节选
第九条（节选）　县级人民政府及其有关行政主管部门、乡（镇）人民政府和街道办事处对森林防火区火源管理不落实主体责任，执法不严的，由相应主管机关责令改正；
责令改正事项核对
-/
def check_0fd0789217bb_9 : Rule :=
  ⟨"县级人民政府及其有关行政主管部门、乡（镇）人民政府和街道办事处对森林防火区火源管理不落实主体责任，执法不严的", "相应主管机关", "改正", .unspecified⟩
theorem rule_0fd0789217bb_9 (e : Evidence) :
    review check_0fd0789217bb_9 e = .matched ↔ confirmed check_0fd0789217bb_9 e :=
  matched_iff check_0fd0789217bb_9 e
example : tests check_0fd0789217bb_9 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
