import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第七条（节选）　鼓励支持公民、法人和其他组织参与乡村法治宣传、人民调解、平安建设等活动，共同推进法治乡村建设。
两项政策用词核对
-/
def check_cbceb2a9c5d9_7 : Rule :=
  ⟨"", "公民、法人和其他组织参与乡村法治宣传、人民调解、平安建设等活动，共同推进法治乡村建设", .encourage, (some .support)⟩
theorem rule_cbceb2a9c5d9_7 (e : Evidence) (t : Term) :
    review check_cbceb2a9c5d9_7 e t = .stated ↔
    e.applies check_cbceb2a9c5d9_7 = .yes ∧ e.matchesTopic check_cbceb2a9c5d9_7 = .yes ∧
    (t = check_cbceb2a9c5d9_7.main ∨ check_cbceb2a9c5d9_7.paired = some t) :=
  stated_iff check_cbceb2a9c5d9_7 e t
example : tests check_cbceb2a9c5d9_7 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
