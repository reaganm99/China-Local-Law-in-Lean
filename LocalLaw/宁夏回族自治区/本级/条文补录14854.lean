import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十三条（节选）　鼓励单位和个人向见义勇为基金会、见义勇为人员进行捐赠或者捐助。
单项政策用词核对
-/
def check_d13b2347e786_33 : Rule :=
  ⟨"", "单位和个人向见义勇为基金会、见义勇为人员进行捐赠或者捐助", .encourage, none⟩
theorem rule_d13b2347e786_33 (e : Evidence) (t : Term) :
    review check_d13b2347e786_33 e t = .stated ↔
    e.applies check_d13b2347e786_33 = .yes ∧ e.matchesTopic check_d13b2347e786_33 = .yes ∧
    (t = check_d13b2347e786_33.main ∨ check_d13b2347e786_33.paired = some t) :=
  stated_iff check_d13b2347e786_33 e t
example : tests check_d13b2347e786_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
