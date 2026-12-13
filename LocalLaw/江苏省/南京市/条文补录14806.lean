import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十八条（节选）　未取得建设工程规划许可证进行建设，未按照建设工程规划许可证确定的内容进行建设，或者利用失效的建设工程规划许可证进行建设的，由规划和自然资源行政主管部门责令停止建设，
责令停止事项核对
-/
def check_569a40208a01_58 : Rule :=
  ⟨"未取得建设工程规划许可证进行建设，未按照建设工程规划许可证确定的内容进行建设，或者利用失效的建设工程规划许可证进行建设的", "规划和自然资源行政主管部门", "停止建设", .unspecified⟩
theorem rule_569a40208a01_58 (e : Evidence) :
    review check_569a40208a01_58 e = .matched ↔ confirmed check_569a40208a01_58 e :=
  matched_iff check_569a40208a01_58 e
example : tests check_569a40208a01_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
