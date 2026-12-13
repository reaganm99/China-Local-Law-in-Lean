import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十条（节选）　鼓励校外托管机构根据学生人数按照人均室内面积不少于三平方米科学设置场地规模；
单项政策用词核对
-/
def check_058ec2872ee9_10 : Rule :=
  ⟨"", "校外托管机构根据学生人数按照人均室内面积不少于三平方米科学设置场地规模", .encourage, none⟩
theorem rule_058ec2872ee9_10 (e : Evidence) (t : Term) :
    review check_058ec2872ee9_10 e t = .stated ↔
    e.applies check_058ec2872ee9_10 = .yes ∧ e.matchesTopic check_058ec2872ee9_10 = .yes ∧
    (t = check_058ec2872ee9_10.main ∨ check_058ec2872ee9_10.paired = some t) :=
  stated_iff check_058ec2872ee9_10 e t
example : tests check_058ec2872ee9_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
