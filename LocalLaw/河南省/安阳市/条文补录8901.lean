import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第二十二条（节选）　违反本条例第十一条规定，擅自调整或者修改红旗渠保护规划的，由上级人民政府责令改正，
责令改正事项核对
-/
def check_b7491f1d1ecf_22 : Rule :=
  ⟨"违反本条例第十一条规定，擅自调整或者修改红旗渠保护规划的", "上级人民政府", "改正", .unspecified⟩
theorem rule_b7491f1d1ecf_22 (e : Evidence) :
    review check_b7491f1d1ecf_22 e = .matched ↔ confirmed check_b7491f1d1ecf_22 e :=
  matched_iff check_b7491f1d1ecf_22 e
example : tests check_b7491f1d1ecf_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
