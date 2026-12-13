import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第十八条（节选）　鼓励无偿献血。
单项政策用词核对
-/
def check_4d9f38e8a458_18 : Rule :=
  ⟨"", "无偿献血", .encourage, none⟩
theorem rule_4d9f38e8a458_18 (e : Evidence) (t : Term) :
    review check_4d9f38e8a458_18 e t = .stated ↔
    e.applies check_4d9f38e8a458_18 = .yes ∧ e.matchesTopic check_4d9f38e8a458_18 = .yes ∧
    (t = check_4d9f38e8a458_18.main ∨ check_4d9f38e8a458_18.paired = some t) :=
  stated_iff check_4d9f38e8a458_18 e t
example : tests check_4d9f38e8a458_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第五十五条（节选）　鼓励其他专用停车场在满足自身停车需求的情况下向社会开放，为旅游者提供停车服务。
单项政策用词核对
-/
def check_bf7935d78eee_55 : Rule :=
  ⟨"", "其他专用停车场在满足自身停车需求的情况下向社会开放，为旅游者提供停车服务", .encourage, none⟩
theorem rule_bf7935d78eee_55 (e : Evidence) (t : Term) :
    review check_bf7935d78eee_55 e t = .stated ↔
    e.applies check_bf7935d78eee_55 = .yes ∧ e.matchesTopic check_bf7935d78eee_55 = .yes ∧
    (t = check_bf7935d78eee_55.main ∨ check_bf7935d78eee_55.paired = some t) :=
  stated_iff check_bf7935d78eee_55 e t
example : tests check_bf7935d78eee_55 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
