import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第八条（节选）　鼓励企业事业单位、基层群众性自治组织、社会团体、志愿者以及市民参与绿心保护。
单项政策用词核对
-/
def check_d878293bde03_8 : Rule :=
  ⟨"", "企业事业单位、基层群众性自治组织、社会团体、志愿者以及市民参与绿心保护", .encourage, none⟩
theorem rule_d878293bde03_8 (e : Evidence) (t : Term) :
    review check_d878293bde03_8 e t = .stated ↔
    e.applies check_d878293bde03_8 = .yes ∧ e.matchesTopic check_d878293bde03_8 = .yes ∧
    (t = check_d878293bde03_8.main ∨ check_d878293bde03_8.paired = some t) :=
  stated_iff check_d878293bde03_8 e t
example : tests check_d878293bde03_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
