import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十九条（节选）　拥有合法土地使用权，但未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由市、县人民政府城乡规划主管部门责令停止建设；
责令停止事项核对
-/
def check_a3a759068a4b_59 : Rule :=
  ⟨"拥有合法土地使用权，但未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "市、县人民政府城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_a3a759068a4b_59 (e : Evidence) :
    review check_a3a759068a4b_59 e = .matched ↔ confirmed check_a3a759068a4b_59 e :=
  matched_iff check_a3a759068a4b_59 e
example : tests check_a3a759068a4b_59 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
