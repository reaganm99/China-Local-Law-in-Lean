import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十六条（节选）　鼓励其他生产经营单位投保安全生产责任保险。
单项政策用词核对
-/
def check_485532ed9ccc_26 : Rule :=
  ⟨"", "其他生产经营单位投保安全生产责任保险", .encourage, none⟩
theorem rule_485532ed9ccc_26 (e : Evidence) (t : Term) :
    review check_485532ed9ccc_26 e t = .stated ↔
    e.applies check_485532ed9ccc_26 = .yes ∧ e.matchesTopic check_485532ed9ccc_26 = .yes ∧
    (t = check_485532ed9ccc_26.main ∨ check_485532ed9ccc_26.paired = some t) :=
  stated_iff check_485532ed9ccc_26 e t
example : tests check_485532ed9ccc_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第二十九条（节选）　鼓励单位、个人开展中华优秀传统文化、红色文化、社会主义先进文化传播和科普活动。
单项政策用词核对
-/
def check_79ab1049284c_29 : Rule :=
  ⟨"", "单位、个人开展中华优秀传统文化、红色文化、社会主义先进文化传播和科普活动", .encourage, none⟩
theorem rule_79ab1049284c_29 (e : Evidence) (t : Term) :
    review check_79ab1049284c_29 e t = .stated ↔
    e.applies check_79ab1049284c_29 = .yes ∧ e.matchesTopic check_79ab1049284c_29 = .yes ∧
    (t = check_79ab1049284c_29.main ∨ check_79ab1049284c_29.paired = some t) :=
  stated_iff check_79ab1049284c_29 e t
example : tests check_79ab1049284c_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
