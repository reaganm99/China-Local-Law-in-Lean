import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第二十四条（节选）　市、县（市、区）城乡建设行政主管部门及其他有关部门、乡（镇）人民政府、街道办事处及其工作人员违反本条例规定，不履行农村垃圾管理职责的，由本级人民政府、上级主管部门或者国家监察机关责令改正，
责令改正事项核对
-/
def check_78f27b9850b9_24 : Rule :=
  ⟨"市、县（市、区）城乡建设行政主管部门及其他有关部门、乡（镇）人民政府、街道办事处及其工作人员违反本条例规定，不履行农村垃圾管理职责的", "本级人民政府、上级主管部门或者国家监察机关", "改正", .unspecified⟩
theorem rule_78f27b9850b9_24 (e : Evidence) :
    review check_78f27b9850b9_24 e = .matched ↔ confirmed check_78f27b9850b9_24 e :=
  matched_iff check_78f27b9850b9_24 e
example : tests check_78f27b9850b9_24 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
