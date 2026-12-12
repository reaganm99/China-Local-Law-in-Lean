import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第九条（节选）　提倡居民委员会组织居民制定维护市容和环境卫生的公约，动员居民积极参加市容和环境卫生治理工作。
单项政策用词核对
-/
def check_e96b4b3ef705_9 : Rule :=
  ⟨"", "居民委员会组织居民制定维护市容和环境卫生的公约，动员居民积极参加市容和环境卫生治理工作", .promote, none⟩
theorem rule_e96b4b3ef705_9 (e : Evidence) (t : Term) :
    review check_e96b4b3ef705_9 e t = .stated ↔
    e.applies check_e96b4b3ef705_9 = .yes ∧ e.matchesTopic check_e96b4b3ef705_9 = .yes ∧
    (t = check_e96b4b3ef705_9.main ∨ check_e96b4b3ef705_9.paired = some t) :=
  stated_iff check_e96b4b3ef705_9 e t
example : tests check_e96b4b3ef705_9 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
