import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第三十二条（节选）　鼓励符合条件的村民委员会成员、居民委员会成员、社区党组织成员、党代表、人大代表、政协委员依法参选业主委员会成员。
单项政策用词核对
-/
def check_72c390d7a7aa_32 : Rule :=
  ⟨"", "符合条件的村民委员会成员、居民委员会成员、社区党组织成员、党代表、人大代表、政协委员依法参选业主委员会成员", .encourage, none⟩
theorem rule_72c390d7a7aa_32 (e : Evidence) (t : Term) :
    review check_72c390d7a7aa_32 e t = .stated ↔
    e.applies check_72c390d7a7aa_32 = .yes ∧ e.matchesTopic check_72c390d7a7aa_32 = .yes ∧
    (t = check_72c390d7a7aa_32.main ∨ check_72c390d7a7aa_32.paired = some t) :=
  stated_iff check_72c390d7a7aa_32 e t
example : tests check_72c390d7a7aa_32 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
