import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第十条（节选）　鼓励既有电梯参照前两款规定配备相关网络、装置、平台、设施、系统。
单项政策用词核对
-/
def check_3a127ea42977_10 : Rule :=
  ⟨"", "既有电梯参照前两款规定配备相关网络、装置、平台、设施、系统", .encourage, none⟩
theorem rule_3a127ea42977_10 (e : Evidence) (t : Term) :
    review check_3a127ea42977_10 e t = .stated ↔
    e.applies check_3a127ea42977_10 = .yes ∧ e.matchesTopic check_3a127ea42977_10 = .yes ∧
    (t = check_3a127ea42977_10.main ∨ check_3a127ea42977_10.paired = some t) :=
  stated_iff check_3a127ea42977_10 e t
example : tests check_3a127ea42977_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
