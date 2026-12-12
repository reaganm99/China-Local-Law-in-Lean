import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十五条（节选）　鼓励商业性保险公司开展小米产业保险服务，引导规范种植户与小米加工销售主体依法开展互助合作保险。
单项政策用词核对
-/
def check_d2e50ce4c58f_25 : Rule :=
  ⟨"", "商业性保险公司开展小米产业保险服务，引导规范种植户与小米加工销售主体依法开展互助合作保险", .encourage, none⟩
theorem rule_d2e50ce4c58f_25 (e : Evidence) (t : Term) :
    review check_d2e50ce4c58f_25 e t = .stated ↔
    e.applies check_d2e50ce4c58f_25 = .yes ∧ e.matchesTopic check_d2e50ce4c58f_25 = .yes ∧
    (t = check_d2e50ce4c58f_25.main ∨ check_d2e50ce4c58f_25.paired = some t) :=
  stated_iff check_d2e50ce4c58f_25 e t
example : tests check_d2e50ce4c58f_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十九条（节选）　支持和鼓励开展美丽乡村、美丽庭院等评选活动，引导农牧民形成共建共享美丽人居环境的文明乡风。
两项政策用词核对
-/
def check_8447f03c27c9_39 : Rule :=
  ⟨"", "开展美丽乡村、美丽庭院等评选活动，引导农牧民形成共建共享美丽人居环境的文明乡风", .support, (some .encourage)⟩
theorem rule_8447f03c27c9_39 (e : Evidence) (t : Term) :
    review check_8447f03c27c9_39 e t = .stated ↔
    e.applies check_8447f03c27c9_39 = .yes ∧ e.matchesTopic check_8447f03c27c9_39 = .yes ∧
    (t = check_8447f03c27c9_39.main ∨ check_8447f03c27c9_39.paired = some t) :=
  stated_iff check_8447f03c27c9_39 e t
example : tests check_8447f03c27c9_39 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
