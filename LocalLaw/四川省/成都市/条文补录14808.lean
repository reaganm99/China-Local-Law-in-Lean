import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七十二条（节选）　未取得建设工程规划许可证进行建设，尚可采取改正措施消除对规划实施的影响的，由城乡规划主管部门责令停止建设，
责令停止事项核对
-/
def check_e8fa2328d344_72 : Rule :=
  ⟨"未取得建设工程规划许可证进行建设，尚可采取改正措施消除对规划实施的影响的", "城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_e8fa2328d344_72 (e : Evidence) :
    review check_e8fa2328d344_72 e = .matched ↔ confirmed check_e8fa2328d344_72 e :=
  matched_iff check_e8fa2328d344_72 e
example : tests check_e8fa2328d344_72 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
