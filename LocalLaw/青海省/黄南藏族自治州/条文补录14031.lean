import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第四条（节选）　鼓励省内外科研单位、专家学者在本行政区域开展草原生态科学研究；
单项政策用词核对
-/
def check_d4116681597b_4 : Rule :=
  ⟨"", "省内外科研单位、专家学者在本行政区域开展草原生态科学研究", .encourage, none⟩
theorem rule_d4116681597b_4 (e : Evidence) (t : Term) :
    review check_d4116681597b_4 e t = .stated ↔
    e.applies check_d4116681597b_4 = .yes ∧ e.matchesTopic check_d4116681597b_4 = .yes ∧
    (t = check_d4116681597b_4.main ∨ check_d4116681597b_4.paired = some t) :=
  stated_iff check_d4116681597b_4 e t
example : tests check_d4116681597b_4 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
