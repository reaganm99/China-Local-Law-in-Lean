import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第六条（节选）　鼓励企事业单位、社会团体和个人以捐赠、资助、志愿服务等形式，参与历史文化名城的保护。
单项政策用词核对
-/
def check_1ee4ce11d046_6 : Rule :=
  ⟨"", "企事业单位、社会团体和个人以捐赠、资助、志愿服务等形式，参与历史文化名城的保护", .encourage, none⟩
theorem rule_1ee4ce11d046_6 (e : Evidence) (t : Term) :
    review check_1ee4ce11d046_6 e t = .stated ↔
    e.applies check_1ee4ce11d046_6 = .yes ∧ e.matchesTopic check_1ee4ce11d046_6 = .yes ∧
    (t = check_1ee4ce11d046_6.main ∨ check_1ee4ce11d046_6.paired = some t) :=
  stated_iff check_1ee4ce11d046_6 e t
example : tests check_1ee4ce11d046_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
