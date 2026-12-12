import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第四条（节选）　鼓励流域内村（居）民委员会制定村规民约，组织引导村（居）民参与右江流域水环境保护工作。
单项政策用词核对
-/
def check_61ffad8d2e7d_4 : Rule :=
  ⟨"", "流域内村（居）民委员会制定村规民约，组织引导村（居）民参与右江流域水环境保护工作", .encourage, none⟩
theorem rule_61ffad8d2e7d_4 (e : Evidence) (t : Term) :
    review check_61ffad8d2e7d_4 e t = .stated ↔
    e.applies check_61ffad8d2e7d_4 = .yes ∧ e.matchesTopic check_61ffad8d2e7d_4 = .yes ∧
    (t = check_61ffad8d2e7d_4.main ∨ check_61ffad8d2e7d_4.paired = some t) :=
  stated_iff check_61ffad8d2e7d_4 e t
example : tests check_61ffad8d2e7d_4 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
