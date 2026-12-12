import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十条（节选）　提倡养犬人为饲养的犬只购买保险。
单项政策用词核对
-/
def check_6bfb76cfe082_30 : Rule :=
  ⟨"", "养犬人为饲养的犬只购买保险", .promote, none⟩
theorem rule_6bfb76cfe082_30 (e : Evidence) (t : Term) :
    review check_6bfb76cfe082_30 e t = .stated ↔
    e.applies check_6bfb76cfe082_30 = .yes ∧ e.matchesTopic check_6bfb76cfe082_30 = .yes ∧
    (t = check_6bfb76cfe082_30.main ∨ check_6bfb76cfe082_30.paired = some t) :=
  stated_iff check_6bfb76cfe082_30 e t
example : tests check_6bfb76cfe082_30 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第九条（节选）　提倡和鼓励村民委员会、居民委员会制定维护城市市容和环境卫生自律公约，创建整洁、优美、文明社区。
两项政策用词核对
-/
def check_85481e54e05b_9 : Rule :=
  ⟨"", "村民委员会、居民委员会制定维护城市市容和环境卫生自律公约，创建整洁、优美、文明社区", .promote, (some .encourage)⟩
theorem rule_85481e54e05b_9 (e : Evidence) (t : Term) :
    review check_85481e54e05b_9 e t = .stated ↔
    e.applies check_85481e54e05b_9 = .yes ∧ e.matchesTopic check_85481e54e05b_9 = .yes ∧
    (t = check_85481e54e05b_9.main ∨ check_85481e54e05b_9.paired = some t) :=
  stated_iff check_85481e54e05b_9 e t
example : tests check_85481e54e05b_9 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
