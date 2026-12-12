import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十一条（节选）　鼓励其他经营性停车场减免残疾人停车服务费。
单项政策用词核对
-/
def check_4df25df5a7c3_21 : Rule :=
  ⟨"", "其他经营性停车场减免残疾人停车服务费", .encourage, none⟩
theorem rule_4df25df5a7c3_21 (e : Evidence) (t : Term) :
    review check_4df25df5a7c3_21 e t = .stated ↔
    e.applies check_4df25df5a7c3_21 = .yes ∧ e.matchesTopic check_4df25df5a7c3_21 = .yes ∧
    (t = check_4df25df5a7c3_21.main ∨ check_4df25df5a7c3_21.paired = some t) :=
  stated_iff check_4df25df5a7c3_21 e t
example : tests check_4df25df5a7c3_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第七条（节选）　鼓励物业服务企业加入物业管理行业协会。
单项政策用词核对
-/
def check_cbae8a51b995_7 : Rule :=
  ⟨"", "物业服务企业加入物业管理行业协会", .encourage, none⟩
theorem rule_cbae8a51b995_7 (e : Evidence) (t : Term) :
    review check_cbae8a51b995_7 e t = .stated ↔
    e.applies check_cbae8a51b995_7 = .yes ∧ e.matchesTopic check_cbae8a51b995_7 = .yes ∧
    (t = check_cbae8a51b995_7.main ∨ check_cbae8a51b995_7.paired = some t) :=
  stated_iff check_cbae8a51b995_7 e t
example : tests check_cbae8a51b995_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
