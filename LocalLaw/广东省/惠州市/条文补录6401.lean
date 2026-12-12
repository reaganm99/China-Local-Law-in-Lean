import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第八条（节选）　鼓励企业事业单位、社会团体和个人通过设立社会基金、捐赠、开展志愿者活动等形式参与历史文化名城的保护。
单项政策用词核对
-/
def check_635bac02ae35_8 : Rule :=
  ⟨"", "企业事业单位、社会团体和个人通过设立社会基金、捐赠、开展志愿者活动等形式参与历史文化名城的保护", .encourage, none⟩
theorem rule_635bac02ae35_8 (e : Evidence) (t : Term) :
    review check_635bac02ae35_8 e t = .stated ↔
    e.applies check_635bac02ae35_8 = .yes ∧ e.matchesTopic check_635bac02ae35_8 = .yes ∧
    (t = check_635bac02ae35_8.main ∨ check_635bac02ae35_8.paired = some t) :=
  stated_iff check_635bac02ae35_8 e t
example : tests check_635bac02ae35_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
