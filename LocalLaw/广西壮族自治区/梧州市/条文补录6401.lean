import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十九条（节选）　鼓励运用市场机制，引导各类市场主体利用藤县狮舞资源开发文化创意产品。
单项政策用词核对
-/
def check_e83b47643908_19 : Rule :=
  ⟨"", "运用市场机制，引导各类市场主体利用藤县狮舞资源开发文化创意产品", .encourage, none⟩
theorem rule_e83b47643908_19 (e : Evidence) (t : Term) :
    review check_e83b47643908_19 e t = .stated ↔
    e.applies check_e83b47643908_19 = .yes ∧ e.matchesTopic check_e83b47643908_19 = .yes ∧
    (t = check_e83b47643908_19.main ∨ check_e83b47643908_19.paired = some t) :=
  stated_iff check_e83b47643908_19 e t
example : tests check_e83b47643908_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
