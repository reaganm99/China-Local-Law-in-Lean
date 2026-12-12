import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第十八条（节选）　支持检察机关、法律规定的其他机关和符合条件的社会组织，依法提起公益诉讼，促进农业面源污染防治工作。
单项政策用词核对
-/
def check_ac4e1145cbad_18 : Rule :=
  ⟨"", "检察机关、法律规定的其他机关和符合条件的社会组织，依法提起公益诉讼，促进农业面源污染防治工作", .support, none⟩
theorem rule_ac4e1145cbad_18 (e : Evidence) (t : Term) :
    review check_ac4e1145cbad_18 e t = .stated ↔
    e.applies check_ac4e1145cbad_18 = .yes ∧ e.matchesTopic check_ac4e1145cbad_18 = .yes ∧
    (t = check_ac4e1145cbad_18.main ∨ check_ac4e1145cbad_18.paired = some t) :=
  stated_iff check_ac4e1145cbad_18 e t
example : tests check_ac4e1145cbad_18 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第三十六条（节选）　鼓励、支持高等院校、科研院所等单位和生态环境、农业农村、自然规划等有关部门研究、推广、应用农业面源污染防治先进技术和装备，提高农业面源污染防治技术水平。
两项政策用词核对
-/
def check_ac4e1145cbad_36 : Rule :=
  ⟨"", "高等院校、科研院所等单位和生态环境、农业农村、自然规划等有关部门研究、推广、应用农业面源污染防治先进技术和装备，提高农业面源污染防治技术水平", .encourage, (some .support)⟩
theorem rule_ac4e1145cbad_36 (e : Evidence) (t : Term) :
    review check_ac4e1145cbad_36 e t = .stated ↔
    e.applies check_ac4e1145cbad_36 = .yes ∧ e.matchesTopic check_ac4e1145cbad_36 = .yes ∧
    (t = check_ac4e1145cbad_36.main ∨ check_ac4e1145cbad_36.paired = some t) :=
  stated_iff check_ac4e1145cbad_36 e t
example : tests check_ac4e1145cbad_36 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十四条（节选）　鼓励负有文明行为促进工作职责的单位创新文明行为促进工作方式，培育、引导群众养成文明行为习惯。
单项政策用词核对
-/
def check_9d27e3a0d5f8_34 : Rule :=
  ⟨"", "负有文明行为促进工作职责的单位创新文明行为促进工作方式，培育、引导群众养成文明行为习惯", .encourage, none⟩
theorem rule_9d27e3a0d5f8_34 (e : Evidence) (t : Term) :
    review check_9d27e3a0d5f8_34 e t = .stated ↔
    e.applies check_9d27e3a0d5f8_34 = .yes ∧ e.matchesTopic check_9d27e3a0d5f8_34 = .yes ∧
    (t = check_9d27e3a0d5f8_34.main ∨ check_9d27e3a0d5f8_34.paired = some t) :=
  stated_iff check_9d27e3a0d5f8_34 e t
example : tests check_9d27e3a0d5f8_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
