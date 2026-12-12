import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第五条（节选）　鼓励蜀南竹海风景名胜区内村（居）民委员会依照法定程序将风景名胜区保护纳入村规民约、居民公约，引导村（居）民依法保护和合理利用风景名胜资源。
单项政策用词核对
-/
def check_f07a1a038f03_5 : Rule :=
  ⟨"", "蜀南竹海风景名胜区内村（居）民委员会依照法定程序将风景名胜区保护纳入村规民约、居民公约，引导村（居）民依法保护和合理利用风景名胜资源", .encourage, none⟩
theorem rule_f07a1a038f03_5 (e : Evidence) (t : Term) :
    review check_f07a1a038f03_5 e t = .stated ↔
    e.applies check_f07a1a038f03_5 = .yes ∧ e.matchesTopic check_f07a1a038f03_5 = .yes ∧
    (t = check_f07a1a038f03_5.main ∨ check_f07a1a038f03_5.paired = some t) :=
  stated_iff check_f07a1a038f03_5 e t
example : tests check_f07a1a038f03_5 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
