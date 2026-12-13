import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十二条（节选）　鼓励单位和个人在开展市场交易、企业治理、行业管理、融资信贷、人才聘用等活动中，依法查询使用公共信用信息。
单项政策用词核对
-/
def check_5798ff94b3e4_22 : Rule :=
  ⟨"", "单位和个人在开展市场交易、企业治理、行业管理、融资信贷、人才聘用等活动中，依法查询使用公共信用信息", .encourage, none⟩
theorem rule_5798ff94b3e4_22 (e : Evidence) (t : Term) :
    review check_5798ff94b3e4_22 e t = .stated ↔
    e.applies check_5798ff94b3e4_22 = .yes ∧ e.matchesTopic check_5798ff94b3e4_22 = .yes ∧
    (t = check_5798ff94b3e4_22.main ∨ check_5798ff94b3e4_22.paired = some t) :=
  stated_iff check_5798ff94b3e4_22 e t
example : tests check_5798ff94b3e4_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
