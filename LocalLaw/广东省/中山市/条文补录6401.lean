import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第十一条（节选）　鼓励社会力量以出资、捐赠等方式独立、联合举办职业学校、技工学校，或者为职业学校、技工学校学生提供实习、实训、就业等服务。
单项政策用词核对
-/
def check_cc1e4a14e134_11 : Rule :=
  ⟨"", "社会力量以出资、捐赠等方式独立、联合举办职业学校、技工学校，或者为职业学校、技工学校学生提供实习、实训、就业等服务", .encourage, none⟩
theorem rule_cc1e4a14e134_11 (e : Evidence) (t : Term) :
    review check_cc1e4a14e134_11 e t = .stated ↔
    e.applies check_cc1e4a14e134_11 = .yes ∧ e.matchesTopic check_cc1e4a14e134_11 = .yes ∧
    (t = check_cc1e4a14e134_11.main ∨ check_cc1e4a14e134_11.paired = some t) :=
  stated_iff check_cc1e4a14e134_11 e t
example : tests check_cc1e4a14e134_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
