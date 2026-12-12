import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十三条（节选）　鼓励原住居民依据保护规划要求在原址居住，改善生产生活条件，从事当地特色产业的生产经营等相关活动。
单项政策用词核对
-/
def check_691de0cbc7a1_23 : Rule :=
  ⟨"", "原住居民依据保护规划要求在原址居住，改善生产生活条件，从事当地特色产业的生产经营等相关活动", .encourage, none⟩
theorem rule_691de0cbc7a1_23 (e : Evidence) (t : Term) :
    review check_691de0cbc7a1_23 e t = .stated ↔
    e.applies check_691de0cbc7a1_23 = .yes ∧ e.matchesTopic check_691de0cbc7a1_23 = .yes ∧
    (t = check_691de0cbc7a1_23.main ∨ check_691de0cbc7a1_23.paired = some t) :=
  stated_iff check_691de0cbc7a1_23 e t
example : tests check_691de0cbc7a1_23 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第八条（节选）　提倡社区居民委员会、村民委员会、业主委员会制定维护市容环境卫生的管理公约，动员居民参与市容环境卫生治理工作,推行市容环境卫生自治管理。
单项政策用词核对
-/
def check_756c57fa6d76_8 : Rule :=
  ⟨"", "社区居民委员会、村民委员会、业主委员会制定维护市容环境卫生的管理公约，动员居民参与市容环境卫生治理工作,推行市容环境卫生自治管理", .promote, none⟩
theorem rule_756c57fa6d76_8 (e : Evidence) (t : Term) :
    review check_756c57fa6d76_8 e t = .stated ↔
    e.applies check_756c57fa6d76_8 = .yes ∧ e.matchesTopic check_756c57fa6d76_8 = .yes ∧
    (t = check_756c57fa6d76_8.main ∨ check_756c57fa6d76_8.paired = some t) :=
  stated_iff check_756c57fa6d76_8 e t
example : tests check_756c57fa6d76_8 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
