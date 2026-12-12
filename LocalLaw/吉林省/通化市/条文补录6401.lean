import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十七条（节选）　支持高等院校、企业以及行业组织培养开发电子商务人才，加快城乡电子商务服务业发展。
单项政策用词核对
-/
def check_34d62b761880_17 : Rule :=
  ⟨"", "高等院校、企业以及行业组织培养开发电子商务人才，加快城乡电子商务服务业发展", .support, none⟩
theorem rule_34d62b761880_17 (e : Evidence) (t : Term) :
    review check_34d62b761880_17 e t = .stated ↔
    e.applies check_34d62b761880_17 = .yes ∧ e.matchesTopic check_34d62b761880_17 = .yes ∧
    (t = check_34d62b761880_17.main ∨ check_34d62b761880_17.paired = some t) :=
  stated_iff check_34d62b761880_17 e t
example : tests check_34d62b761880_17 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
