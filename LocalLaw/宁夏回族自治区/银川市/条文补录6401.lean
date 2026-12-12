import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十三条（节选）　鼓励社会体育指导员为公众义务提供全民健身指导服务。
单项政策用词核对
-/
def check_4e84499d2e10_33 : Rule :=
  ⟨"", "社会体育指导员为公众义务提供全民健身指导服务", .encourage, none⟩
theorem rule_4e84499d2e10_33 (e : Evidence) (t : Term) :
    review check_4e84499d2e10_33 e t = .stated ↔
    e.applies check_4e84499d2e10_33 = .yes ∧ e.matchesTopic check_4e84499d2e10_33 = .yes ∧
    (t = check_4e84499d2e10_33.main ∨ check_4e84499d2e10_33.paired = some t) :=
  stated_iff check_4e84499d2e10_33 e t
example : tests check_4e84499d2e10_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第九条（节选）　鼓励其他建筑进行能源利用效率测评和标识。
单项政策用词核对
-/
def check_7a9044e63150_9 : Rule :=
  ⟨"", "其他建筑进行能源利用效率测评和标识", .encourage, none⟩
theorem rule_7a9044e63150_9 (e : Evidence) (t : Term) :
    review check_7a9044e63150_9 e t = .stated ↔
    e.applies check_7a9044e63150_9 = .yes ∧ e.matchesTopic check_7a9044e63150_9 = .yes ∧
    (t = check_7a9044e63150_9.main ∨ check_7a9044e63150_9.paired = some t) :=
  stated_iff check_7a9044e63150_9 e t
example : tests check_7a9044e63150_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十条（节选）　提倡和鼓励社会各界和广大公民积极参与各种志愿服务，为志愿服务活动提供必要的资助，为志愿服务创造便利条件。
两项政策用词核对
-/
def check_c05034812ede_10 : Rule :=
  ⟨"", "社会各界和广大公民积极参与各种志愿服务，为志愿服务活动提供必要的资助，为志愿服务创造便利条件", .promote, (some .encourage)⟩
theorem rule_c05034812ede_10 (e : Evidence) (t : Term) :
    review check_c05034812ede_10 e t = .stated ↔
    e.applies check_c05034812ede_10 = .yes ∧ e.matchesTopic check_c05034812ede_10 = .yes ∧
    (t = check_c05034812ede_10.main ∨ check_c05034812ede_10.paired = some t) :=
  stated_iff check_c05034812ede_10 e t
example : tests check_c05034812ede_10 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
