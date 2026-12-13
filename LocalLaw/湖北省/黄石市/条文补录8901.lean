import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十四条（节选）　工业遗产保护责任人无正当理由拒不依法履行日常维护管理义务，由文物行政主管部门责令改正，
责令改正事项核对
-/
def check_50efdab57984_34 : Rule :=
  ⟨"工业遗产保护责任人无正当理由拒不依法履行日常维护管理义务", "文物行政主管部门", "改正", .unspecified⟩
theorem rule_50efdab57984_34 (e : Evidence) :
    review check_50efdab57984_34 e = .matched ↔ confirmed check_50efdab57984_34 e :=
  matched_iff check_50efdab57984_34 e
example : tests check_50efdab57984_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
