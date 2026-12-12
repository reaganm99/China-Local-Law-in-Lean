import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十四条（节选）　鼓励各区（市）设立锂电产业引导基金，建立与本地产业优势和资源禀赋相结合的立体化基金配置体系。
单项政策用词核对
-/
def check_b0b9e1d36b95_34 : Rule :=
  ⟨"", "各区（市）设立锂电产业引导基金，建立与本地产业优势和资源禀赋相结合的立体化基金配置体系", .encourage, none⟩
theorem rule_b0b9e1d36b95_34 (e : Evidence) (t : Term) :
    review check_b0b9e1d36b95_34 e t = .stated ↔
    e.applies check_b0b9e1d36b95_34 = .yes ∧ e.matchesTopic check_b0b9e1d36b95_34 = .yes ∧
    (t = check_b0b9e1d36b95_34.main ∨ check_b0b9e1d36b95_34.paired = some t) :=
  stated_iff check_b0b9e1d36b95_34 e t
example : tests check_b0b9e1d36b95_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
