import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十五条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
单项政策用词核对
-/
def check_cb2e96c044b7_35 : Rule :=
  ⟨"", "家庭成员与老年人共同生活或者就近居住，承担照料责任", .advocate, none⟩
theorem rule_cb2e96c044b7_35 (e : Evidence) (t : Term) :
    review check_cb2e96c044b7_35 e t = .stated ↔
    e.applies check_cb2e96c044b7_35 = .yes ∧ e.matchesTopic check_cb2e96c044b7_35 = .yes ∧
    (t = check_cb2e96c044b7_35.main ∨ check_cb2e96c044b7_35.paired = some t) :=
  stated_iff check_cb2e96c044b7_35 e t
example : tests check_cb2e96c044b7_35 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第八条（节选）　鼓励村（居）民委员会组织制定村规民约、居民公约，明确有关垃圾收集、水面保洁、环境绿化、民主监督等权利义务以及奖惩机制，引导村（居）民参与河涌水环境保护活动。
单项政策用词核对
-/
def check_a0cb29cc9591_8 : Rule :=
  ⟨"", "村（居）民委员会组织制定村规民约、居民公约，明确有关垃圾收集、水面保洁、环境绿化、民主监督等权利义务以及奖惩机制，引导村（居）民参与河涌水环境保护活动", .encourage, none⟩
theorem rule_a0cb29cc9591_8 (e : Evidence) (t : Term) :
    review check_a0cb29cc9591_8 e t = .stated ↔
    e.applies check_a0cb29cc9591_8 = .yes ∧ e.matchesTopic check_a0cb29cc9591_8 = .yes ∧
    (t = check_a0cb29cc9591_8.main ∨ check_a0cb29cc9591_8.paired = some t) :=
  stated_iff check_a0cb29cc9591_8 e t
example : tests check_a0cb29cc9591_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
