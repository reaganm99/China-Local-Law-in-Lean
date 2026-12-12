import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十七条（节选）　鼓励发展员工制家政服务机构。
单项政策用词核对
-/
def check_fe5edb0236a4_27 : Rule :=
  ⟨"", "发展员工制家政服务机构", .encourage, none⟩
theorem rule_fe5edb0236a4_27 (e : Evidence) (t : Term) :
    review check_fe5edb0236a4_27 e t = .stated ↔
    e.applies check_fe5edb0236a4_27 = .yes ∧ e.matchesTopic check_fe5edb0236a4_27 = .yes ∧
    (t = check_fe5edb0236a4_27.main ∨ check_fe5edb0236a4_27.paired = some t) :=
  stated_iff check_fe5edb0236a4_27 e t
example : tests check_fe5edb0236a4_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十五条（节选）　鼓励和支持公民参加扶老、助残、救孤、济困、助学、赈灾、助医等社会公德活动，成绩突出的按照有关规定予以表彰。
两项政策用词核对
-/
def check_1af973c245bb_25 : Rule :=
  ⟨"", "公民参加扶老、助残、救孤、济困、助学、赈灾、助医等社会公德活动，成绩突出的按照有关规定予以表彰", .encourage, (some .support)⟩
theorem rule_1af973c245bb_25 (e : Evidence) (t : Term) :
    review check_1af973c245bb_25 e t = .stated ↔
    e.applies check_1af973c245bb_25 = .yes ∧ e.matchesTopic check_1af973c245bb_25 = .yes ∧
    (t = check_1af973c245bb_25.main ∨ check_1af973c245bb_25.paired = some t) :=
  stated_iff check_1af973c245bb_25 e t
example : tests check_1af973c245bb_25 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
