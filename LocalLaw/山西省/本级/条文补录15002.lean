import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第六十三条（节选）　违反本条例规定，在公路上擅自超限行驶的，由公路管理机构责令停止违法行为，
责令停止事项核对
-/
def check_42190a381f1e_63 : Rule :=
  ⟨"违反本条例规定，在公路上擅自超限行驶的", "公路管理机构", "停止违法行为", .unspecified⟩
theorem rule_42190a381f1e_63 (e : Evidence) :
    review check_42190a381f1e_63 e = .matched ↔ confirmed check_42190a381f1e_63 e :=
  matched_iff check_42190a381f1e_63 e
example : tests check_42190a381f1e_63 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
