import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三十一条（节选）　鼓励企业、社会组织和个人通过依法购买，或者在不变更产权的情况下收购、置换、租赁、托管等方法合理利用；
单项政策用词核对
-/
def check_58af7047817d_31 : Rule :=
  ⟨"", "企业、社会组织和个人通过依法购买，或者在不变更产权的情况下收购、置换、租赁、托管等方法合理利用", .encourage, none⟩
theorem rule_58af7047817d_31 (e : Evidence) (t : Term) :
    review check_58af7047817d_31 e t = .stated ↔
    e.applies check_58af7047817d_31 = .yes ∧ e.matchesTopic check_58af7047817d_31 = .yes ∧
    (t = check_58af7047817d_31.main ∨ check_58af7047817d_31.paired = some t) :=
  stated_iff check_58af7047817d_31 e t
example : tests check_58af7047817d_31 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
