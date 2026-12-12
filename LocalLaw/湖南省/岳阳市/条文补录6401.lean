import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第九条（节选）　鼓励慈善力量参与居家养老服务，规范和引导自然人、法人和其他组织以投资、捐赠、捐助、志愿服务等方式参与居家养老服务工作。
单项政策用词核对
-/
def check_aa3aadd37932_9 : Rule :=
  ⟨"", "慈善力量参与居家养老服务，规范和引导自然人、法人和其他组织以投资、捐赠、捐助、志愿服务等方式参与居家养老服务工作", .encourage, none⟩
theorem rule_aa3aadd37932_9 (e : Evidence) (t : Term) :
    review check_aa3aadd37932_9 e t = .stated ↔
    e.applies check_aa3aadd37932_9 = .yes ∧ e.matchesTopic check_aa3aadd37932_9 = .yes ∧
    (t = check_aa3aadd37932_9.main ∨ check_aa3aadd37932_9.paired = some t) :=
  stated_iff check_aa3aadd37932_9 e t
example : tests check_aa3aadd37932_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
