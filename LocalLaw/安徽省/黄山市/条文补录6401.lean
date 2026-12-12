import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第七条（节选）　鼓励单位和个人通过依法成立公益性组织、提供技术服务、捐赠、资助、投资等方式，参与屯溪老街历史文化街区保护工作。
单项政策用词核对
-/
def check_0a4f9a15755d_7 : Rule :=
  ⟨"", "单位和个人通过依法成立公益性组织、提供技术服务、捐赠、资助、投资等方式，参与屯溪老街历史文化街区保护工作", .encourage, none⟩
theorem rule_0a4f9a15755d_7 (e : Evidence) (t : Term) :
    review check_0a4f9a15755d_7 e t = .stated ↔
    e.applies check_0a4f9a15755d_7 = .yes ∧ e.matchesTopic check_0a4f9a15755d_7 = .yes ∧
    (t = check_0a4f9a15755d_7.main ∨ check_0a4f9a15755d_7.paired = some t) :=
  stated_iff check_0a4f9a15755d_7 e t
example : tests check_0a4f9a15755d_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
