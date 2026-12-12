import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第二十五条（节选）　鼓励农村村民住房建设采用新型建造技术和绿色建材，引导农村村民建设功能现代、结构安全、经济适用、与乡村环境相协调的宜居住房。
单项政策用词核对
-/
def check_ae117bee136b_25 : Rule :=
  ⟨"", "农村村民住房建设采用新型建造技术和绿色建材，引导农村村民建设功能现代、结构安全、经济适用、与乡村环境相协调的宜居住房", .encourage, none⟩
theorem rule_ae117bee136b_25 (e : Evidence) (t : Term) :
    review check_ae117bee136b_25 e t = .stated ↔
    e.applies check_ae117bee136b_25 = .yes ∧ e.matchesTopic check_ae117bee136b_25 = .yes ∧
    (t = check_ae117bee136b_25.main ∨ check_ae117bee136b_25.paired = some t) :=
  stated_iff check_ae117bee136b_25 e t
example : tests check_ae117bee136b_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
