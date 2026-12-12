import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第九条（节选）　鼓励公民帮助有需要的人及时安全通过人行横道；
单项政策用词核对
-/
def check_ee2f43aacf4d_9 : Rule :=
  ⟨"", "公民帮助有需要的人及时安全通过人行横道", .encourage, none⟩
theorem rule_ee2f43aacf4d_9 (e : Evidence) (t : Term) :
    review check_ee2f43aacf4d_9 e t = .stated ↔
    e.applies check_ee2f43aacf4d_9 = .yes ∧ e.matchesTopic check_ee2f43aacf4d_9 = .yes ∧
    (t = check_ee2f43aacf4d_9.main ∨ check_ee2f43aacf4d_9.paired = some t) :=
  stated_iff check_ee2f43aacf4d_9 e t
example : tests check_ee2f43aacf4d_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
