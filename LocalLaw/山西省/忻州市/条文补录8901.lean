import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十一条（节选）　违反本条例规定，销售不符合国家标准的电动车的，由市、县（市、区）人民政府市场监督管理部门责令停止销售，
责令停止事项核对
-/
def check_b9a31a5a3abc_41 : Rule :=
  ⟨"违反本条例规定，销售不符合国家标准的电动车的", "市、县（市、区）人民政府市场监督管理部门", "停止销售", .unspecified⟩
theorem rule_b9a31a5a3abc_41 (e : Evidence) :
    review check_b9a31a5a3abc_41 e = .matched ↔ confirmed check_b9a31a5a3abc_41 e :=
  matched_iff check_b9a31a5a3abc_41 e
example : tests check_b9a31a5a3abc_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
