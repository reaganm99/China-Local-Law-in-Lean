import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第五十条（节选）　放款机构未将购房贷款存入监管账户的，由银监或者住房公积金管理部门责令限期改正，
责令限期改正事项核对
-/
def check_988c0010ec3c_50 : Rule :=
  ⟨"放款机构未将购房贷款存入监管账户的", "银监或者住房公积金管理部门", "改正", .deadline⟩
theorem rule_988c0010ec3c_50 (e : Evidence) :
    review check_988c0010ec3c_50 e = .matched ↔ confirmed check_988c0010ec3c_50 e :=
  matched_iff check_988c0010ec3c_50 e
example : tests check_988c0010ec3c_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
