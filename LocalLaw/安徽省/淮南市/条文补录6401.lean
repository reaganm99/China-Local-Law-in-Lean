import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第九条（节选）　鼓励和支持扬尘污染防治的新技术、新材料研发应用，推广先进适用的扬尘污染防治技术和装备。
两项政策用词核对
-/
def check_a2f3a4273e43_9 : Rule :=
  ⟨"", "扬尘污染防治的新技术、新材料研发应用，推广先进适用的扬尘污染防治技术和装备", .encourage, (some .support)⟩
theorem rule_a2f3a4273e43_9 (e : Evidence) (t : Term) :
    review check_a2f3a4273e43_9 e t = .stated ↔
    e.applies check_a2f3a4273e43_9 = .yes ∧ e.matchesTopic check_a2f3a4273e43_9 = .yes ∧
    (t = check_a2f3a4273e43_9.main ∨ check_a2f3a4273e43_9.paired = some t) :=
  stated_iff check_a2f3a4273e43_9 e t
example : tests check_a2f3a4273e43_9 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
