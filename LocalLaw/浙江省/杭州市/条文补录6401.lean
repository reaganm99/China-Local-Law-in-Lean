import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十条（节选）　鼓励农村公路沿线单位和个人参与农村公路建设和养护工作。
单项政策用词核对
-/
def check_70255d153d62_10 : Rule :=
  ⟨"", "农村公路沿线单位和个人参与农村公路建设和养护工作", .encourage, none⟩
theorem rule_70255d153d62_10 (e : Evidence) (t : Term) :
    review check_70255d153d62_10 e t = .stated ↔
    e.applies check_70255d153d62_10 = .yes ∧ e.matchesTopic check_70255d153d62_10 = .yes ∧
    (t = check_70255d153d62_10.main ∨ check_70255d153d62_10.paired = some t) :=
  stated_iff check_70255d153d62_10 e t
example : tests check_70255d153d62_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十二条（节选）　鼓励聘用传统工匠、采用传统技艺开展历史建筑的修缮、维护、改善。
单项政策用词核对
-/
def check_f480ea87c881_32 : Rule :=
  ⟨"", "聘用传统工匠、采用传统技艺开展历史建筑的修缮、维护、改善", .encourage, none⟩
theorem rule_f480ea87c881_32 (e : Evidence) (t : Term) :
    review check_f480ea87c881_32 e t = .stated ↔
    e.applies check_f480ea87c881_32 = .yes ∧ e.matchesTopic check_f480ea87c881_32 = .yes ∧
    (t = check_f480ea87c881_32.main ∨ check_f480ea87c881_32.paired = some t) :=
  stated_iff check_f480ea87c881_32 e t
example : tests check_f480ea87c881_32 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第二十四条（节选）　鼓励建筑垃圾运输单位使用新能源汽车（船舶）。
单项政策用词核对
-/
def check_e93747391600_24 : Rule :=
  ⟨"", "建筑垃圾运输单位使用新能源汽车（船舶）", .encourage, none⟩
theorem rule_e93747391600_24 (e : Evidence) (t : Term) :
    review check_e93747391600_24 e t = .stated ↔
    e.applies check_e93747391600_24 = .yes ∧ e.matchesTopic check_e93747391600_24 = .yes ∧
    (t = check_e93747391600_24.main ∨ check_e93747391600_24.paired = some t) :=
  stated_iff check_e93747391600_24 e t
example : tests check_e93747391600_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第二十五条（节选）　鼓励业主中符合条件的中国共产党党员通过法定程序成为业主委员会成员。
单项政策用词核对
-/
def check_2b7f3803d975_25 : Rule :=
  ⟨"", "业主中符合条件的中国共产党党员通过法定程序成为业主委员会成员", .encourage, none⟩
theorem rule_2b7f3803d975_25 (e : Evidence) (t : Term) :
    review check_2b7f3803d975_25 e t = .stated ↔
    e.applies check_2b7f3803d975_25 = .yes ∧ e.matchesTopic check_2b7f3803d975_25 = .yes ∧
    (t = check_2b7f3803d975_25.main ∨ check_2b7f3803d975_25.paired = some t) :=
  stated_iff check_2b7f3803d975_25 e t
example : tests check_2b7f3803d975_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十一条（节选）　支持高等院校、科研机构、植物园、企业等单位和个人开展龙井群体种种质资源科学研究。
单项政策用词核对
-/
def check_102a912afffd_21 : Rule :=
  ⟨"", "高等院校、科研机构、植物园、企业等单位和个人开展龙井群体种种质资源科学研究", .support, none⟩
theorem rule_102a912afffd_21 (e : Evidence) (t : Term) :
    review check_102a912afffd_21 e t = .stated ↔
    e.applies check_102a912afffd_21 = .yes ∧ e.matchesTopic check_102a912afffd_21 = .yes ∧
    (t = check_102a912afffd_21.main ∨ check_102a912afffd_21.paired = some t) :=
  stated_iff check_102a912afffd_21 e t
example : tests check_102a912afffd_21 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
