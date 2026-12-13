import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第六十一条（节选）　建设单位或者个人取得建设工程规划许可证，但未经放线擅自开工建设或者未经验线合格继续施工，不影响规划实施的，由城乡规划主管部门责令停止建设，
责令停止事项核对
-/
def check_1e8de67a4b4a_61 : Rule :=
  ⟨"建设单位或者个人取得建设工程规划许可证，但未经放线擅自开工建设或者未经验线合格继续施工，不影响规划实施的", "城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_1e8de67a4b4a_61 (e : Evidence) :
    review check_1e8de67a4b4a_61 e = .matched ↔ confirmed check_1e8de67a4b4a_61 e :=
  matched_iff check_1e8de67a4b4a_61 e
example : tests check_1e8de67a4b4a_61 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
