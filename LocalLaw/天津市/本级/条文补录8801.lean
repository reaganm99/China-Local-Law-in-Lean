import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十四条（节选）　消防主管部门应当按月统计消防用水量并向供水企业提供，
明示并列义务同案核对
-/
def check_bbd99c4fbf77_34 : Rule :=
  ⟨"消防主管部门应当", "按月统计消防用水量", "向供水企业提供"⟩
theorem rule_bbd99c4fbf77_34 (e : Evidence) :
    review check_bbd99c4fbf77_34 e = .both ↔ e.scope = .yes ∧ e.record check_bbd99c4fbf77_34.first = .yes ∧
    e.record check_bbd99c4fbf77_34.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_bbd99c4fbf77_34 e
example : tests check_bbd99c4fbf77_34 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
