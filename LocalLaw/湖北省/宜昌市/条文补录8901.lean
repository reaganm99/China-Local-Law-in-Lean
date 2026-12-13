import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第四十一条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市管理部门或者其他有关部门按照职责分工责令停止建设；
责令停止事项核对
-/
def check_6fdaed2cfb66_41 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "城市管理部门或者其他有关部门按照职责分工", "停止建设", .unspecified⟩
theorem rule_6fdaed2cfb66_41 (e : Evidence) :
    review check_6fdaed2cfb66_41 e = .matched ↔ confirmed check_6fdaed2cfb66_41 e :=
  matched_iff check_6fdaed2cfb66_41 e
example : tests check_6fdaed2cfb66_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
