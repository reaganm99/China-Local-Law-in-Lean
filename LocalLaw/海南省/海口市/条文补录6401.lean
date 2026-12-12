import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第五条（节选）　提倡和鼓励居（村）民委员会组织居（村）民制定维护城市容貌的村规民约，积极组织居（村）民参加城市容貌治理工作，创建整洁、优美、文明的环境。
两项政策用词核对
-/
def check_383742da7f32_5 : Rule :=
  ⟨"", "居（村）民委员会组织居（村）民制定维护城市容貌的村规民约，积极组织居（村）民参加城市容貌治理工作，创建整洁、优美、文明的环境", .promote, (some .encourage)⟩
theorem rule_383742da7f32_5 (e : Evidence) (t : Term) :
    review check_383742da7f32_5 e t = .stated ↔
    e.applies check_383742da7f32_5 = .yes ∧ e.matchesTopic check_383742da7f32_5 = .yes ∧
    (t = check_383742da7f32_5.main ∨ check_383742da7f32_5.paired = some t) :=
  stated_iff check_383742da7f32_5 e t
example : tests check_383742da7f32_5 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
