import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第二十一条（节选）　市、区人民政府有关部门违反本条例规定，擅自将职责范围内的行政事务委托或者交由街道办事处承担的，由同级人民政府责令改正，
责令改正事项核对
-/
def check_c6903295ebfb_21 : Rule :=
  ⟨"市、区人民政府有关部门违反本条例规定，擅自将职责范围内的行政事务委托或者交由街道办事处承担的", "同级人民政府", "改正", .unspecified⟩
theorem rule_c6903295ebfb_21 (e : Evidence) :
    review check_c6903295ebfb_21 e = .matched ↔ confirmed check_c6903295ebfb_21 e :=
  matched_iff check_c6903295ebfb_21 e
example : tests check_c6903295ebfb_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
