import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十一条（节选）　鼓励相邻乡镇、村庄联合建设农村人居环境治理基础设施，节约利用投资和土地资源，实现区域统筹、共建共享。
单项政策用词核对
-/
def check_7695cffe7983_11 : Rule :=
  ⟨"", "相邻乡镇、村庄联合建设农村人居环境治理基础设施，节约利用投资和土地资源，实现区域统筹、共建共享", .encourage, none⟩
theorem rule_7695cffe7983_11 (e : Evidence) (t : Term) :
    review check_7695cffe7983_11 e t = .stated ↔
    e.applies check_7695cffe7983_11 = .yes ∧ e.matchesTopic check_7695cffe7983_11 = .yes ∧
    (t = check_7695cffe7983_11.main ∨ check_7695cffe7983_11.paired = some t) :=
  stated_iff check_7695cffe7983_11 e t
example : tests check_7695cffe7983_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第五条（节选）　提倡和鼓励居民委员会组织小区业主委员会或者居民制定维护城市市容和环境卫生自律的公约，创建整洁、优美、文明社区。
两项政策用词核对
-/
def check_c9df224107f8_5 : Rule :=
  ⟨"", "居民委员会组织小区业主委员会或者居民制定维护城市市容和环境卫生自律的公约，创建整洁、优美、文明社区", .promote, (some .encourage)⟩
theorem rule_c9df224107f8_5 (e : Evidence) (t : Term) :
    review check_c9df224107f8_5 e t = .stated ↔
    e.applies check_c9df224107f8_5 = .yes ∧ e.matchesTopic check_c9df224107f8_5 = .yes ∧
    (t = check_c9df224107f8_5.main ∨ check_c9df224107f8_5.paired = some t) :=
  stated_iff check_c9df224107f8_5 e t
example : tests check_c9df224107f8_5 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
