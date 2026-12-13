import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十三条（节选）　违反本条例规定，供水水质不符合规定标准的，由水行政主管部门责令改正，
责令改正事项核对
-/
def check_e7d249ff2f7c_73 : Rule :=
  ⟨"违反本条例规定，供水水质不符合规定标准的", "水行政主管部门", "改正", .unspecified⟩
theorem rule_e7d249ff2f7c_73 (e : Evidence) :
    review check_e7d249ff2f7c_73 e = .matched ↔ confirmed check_e7d249ff2f7c_73 e :=
  matched_iff check_e7d249ff2f7c_73 e
example : tests check_e7d249ff2f7c_73 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
