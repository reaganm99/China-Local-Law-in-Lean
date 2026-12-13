import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第十五条（节选）　违反本条例第七条规定，未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由市自然资源部门责令停止建设。
责令停止事项核对
-/
def check_238cbec332b4_15 : Rule :=
  ⟨"违反本条例第七条规定，未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的", "市自然资源部门", "停止建设", .unspecified⟩
theorem rule_238cbec332b4_15 (e : Evidence) :
    review check_238cbec332b4_15 e = .matched ↔ confirmed check_238cbec332b4_15 e :=
  matched_iff check_238cbec332b4_15 e
example : tests check_238cbec332b4_15 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
