import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五条（节选）　鼓励单位和个人对侵害消费者合法权益的行为予以举报。
单项政策用词核对
-/
def check_5f56872ff003_5 : Rule :=
  ⟨"", "单位和个人对侵害消费者合法权益的行为予以举报", .encourage, none⟩
theorem rule_5f56872ff003_5 (e : Evidence) (t : Term) :
    review check_5f56872ff003_5 e t = .stated ↔
    e.applies check_5f56872ff003_5 = .yes ∧ e.matchesTopic check_5f56872ff003_5 = .yes ∧
    (t = check_5f56872ff003_5.main ∨ check_5f56872ff003_5.paired = some t) :=
  stated_iff check_5f56872ff003_5 e t
example : tests check_5f56872ff003_5 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
