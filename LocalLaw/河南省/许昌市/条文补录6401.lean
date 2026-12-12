import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第七条（节选）　提倡和鼓励社区居民委员会组织居民制定维护市容和环境卫生的公约，动员居民参加市容和环境卫生治理工作。
两项政策用词核对
-/
def check_9835f3a0e0aa_7 : Rule :=
  ⟨"", "社区居民委员会组织居民制定维护市容和环境卫生的公约，动员居民参加市容和环境卫生治理工作", .promote, (some .encourage)⟩
theorem rule_9835f3a0e0aa_7 (e : Evidence) (t : Term) :
    review check_9835f3a0e0aa_7 e t = .stated ↔
    e.applies check_9835f3a0e0aa_7 = .yes ∧ e.matchesTopic check_9835f3a0e0aa_7 = .yes ∧
    (t = check_9835f3a0e0aa_7.main ∨ check_9835f3a0e0aa_7.paired = some t) :=
  stated_iff check_9835f3a0e0aa_7 e t
example : tests check_9835f3a0e0aa_7 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
