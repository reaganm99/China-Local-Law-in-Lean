import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十九条（节选）　倡导和鼓励公民有序参加自然灾害、事故灾害或者公共卫生事件发生后的应急救援和处置工作，为需要救助的人员提供必要的帮助。
两项政策用词核对
-/
def check_693b3424b1c4_19 : Rule :=
  ⟨"", "公民有序参加自然灾害、事故灾害或者公共卫生事件发生后的应急救援和处置工作，为需要救助的人员提供必要的帮助", .advocate, (some .encourage)⟩
theorem rule_693b3424b1c4_19 (e : Evidence) (t : Term) :
    review check_693b3424b1c4_19 e t = .stated ↔
    e.applies check_693b3424b1c4_19 = .yes ∧ e.matchesTopic check_693b3424b1c4_19 = .yes ∧
    (t = check_693b3424b1c4_19.main ∨ check_693b3424b1c4_19.paired = some t) :=
  stated_iff check_693b3424b1c4_19 e t
example : tests check_693b3424b1c4_19 =
    [.stated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十八条（节选）　鼓励科技含量高、投资强度大、产出效益好、产业关联度强、具有自主知识产权的项目进入开发区。
单项政策用词核对
-/
def check_0cf026b22bab_28 : Rule :=
  ⟨"", "科技含量高、投资强度大、产出效益好、产业关联度强、具有自主知识产权的项目进入开发区", .encourage, none⟩
theorem rule_0cf026b22bab_28 (e : Evidence) (t : Term) :
    review check_0cf026b22bab_28 e t = .stated ↔
    e.applies check_0cf026b22bab_28 = .yes ∧ e.matchesTopic check_0cf026b22bab_28 = .yes ∧
    (t = check_0cf026b22bab_28.main ∨ check_0cf026b22bab_28.paired = some t) :=
  stated_iff check_0cf026b22bab_28 e t
example : tests check_0cf026b22bab_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
