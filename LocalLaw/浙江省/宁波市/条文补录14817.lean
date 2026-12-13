import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第二十九条（节选）　鼓励单位和个人在慈城古县城投资，发展旅游业及相关产业。
单项政策用词核对
-/
def check_8d7238f19493_29 : Rule :=
  ⟨"", "单位和个人在慈城古县城投资，发展旅游业及相关产业", .encourage, none⟩
theorem rule_8d7238f19493_29 (e : Evidence) (t : Term) :
    review check_8d7238f19493_29 e t = .stated ↔
    e.applies check_8d7238f19493_29 = .yes ∧ e.matchesTopic check_8d7238f19493_29 = .yes ∧
    (t = check_8d7238f19493_29.main ∨ check_8d7238f19493_29.paired = some t) :=
  stated_iff check_8d7238f19493_29 e t
example : tests check_8d7238f19493_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
