import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第八条（节选）　提倡和鼓励社区居民委员会组织居民制定维护市容和环境卫生公约，引导居民自觉参加城市市容和环境卫生治理工作，创建整洁、优美、宜居、文明社区。
两项政策用词核对
-/
def check_b10c271d7b12_8 : Rule :=
  ⟨"", "社区居民委员会组织居民制定维护市容和环境卫生公约，引导居民自觉参加城市市容和环境卫生治理工作，创建整洁、优美、宜居、文明社区", .promote, (some .encourage)⟩
theorem rule_b10c271d7b12_8 (e : Evidence) (t : Term) :
    review check_b10c271d7b12_8 e t = .stated ↔
    e.applies check_b10c271d7b12_8 = .yes ∧ e.matchesTopic check_b10c271d7b12_8 = .yes ∧
    (t = check_b10c271d7b12_8.main ∨ check_b10c271d7b12_8.paired = some t) :=
  stated_iff check_b10c271d7b12_8 e t
example : tests check_b10c271d7b12_8 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
