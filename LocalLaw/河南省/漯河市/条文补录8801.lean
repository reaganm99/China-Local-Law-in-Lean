import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第十一条（节选）　河湖保护与管理规划应当融入国土空间规划，并与流域综合规划、区域综合规划、防洪规划相协调，
明示并列义务同案核对
-/
def check_dca7a61bd553_11 : Rule :=
  ⟨"河湖保护与管理规划应当", "融入国土空间规划", "与流域综合规划、区域综合规划、防洪规划相协调"⟩
theorem rule_dca7a61bd553_11 (e : Evidence) :
    review check_dca7a61bd553_11 e = .both ↔ e.scope = .yes ∧ e.record check_dca7a61bd553_11.first = .yes ∧
    e.record check_dca7a61bd553_11.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_dca7a61bd553_11 e
example : tests check_dca7a61bd553_11 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
