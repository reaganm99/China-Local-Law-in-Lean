import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第八条（节选）　鼓励企业事业单位、社会团体和个人参与历史文化街区和历史建筑的保护管理。
单项政策用词核对
-/
def check_cea88217bc4f_8 : Rule :=
  ⟨"", "企业事业单位、社会团体和个人参与历史文化街区和历史建筑的保护管理", .encourage, none⟩
theorem rule_cea88217bc4f_8 (e : Evidence) (t : Term) :
    review check_cea88217bc4f_8 e t = .stated ↔
    e.applies check_cea88217bc4f_8 = .yes ∧ e.matchesTopic check_cea88217bc4f_8 = .yes ∧
    (t = check_cea88217bc4f_8.main ∨ check_cea88217bc4f_8.paired = some t) :=
  stated_iff check_cea88217bc4f_8 e t
example : tests check_cea88217bc4f_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
