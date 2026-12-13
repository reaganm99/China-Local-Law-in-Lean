import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五十一条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设；
责令停止事项核对
-/
def check_92bb440979f4_51 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府城乡规划主管部门", "停止建设", .unspecified⟩
theorem rule_92bb440979f4_51 (e : Evidence) :
    review check_92bb440979f4_51 e = .matched ↔ confirmed check_92bb440979f4_51 e :=
  matched_iff check_92bb440979f4_51 e
example : tests check_92bb440979f4_51 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
