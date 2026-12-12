import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第八条（节选）　鼓励和支持志愿者开展旅游咨询服务、文明旅游引导、景区游览讲解和旅游应急救援等活动，为旅游者提供公益服务。
两项政策用词核对
-/
def check_0c77b42616b3_8 : Rule :=
  ⟨"", "志愿者开展旅游咨询服务、文明旅游引导、景区游览讲解和旅游应急救援等活动，为旅游者提供公益服务", .encourage, (some .support)⟩
theorem rule_0c77b42616b3_8 (e : Evidence) (t : Term) :
    review check_0c77b42616b3_8 e t = .stated ↔
    e.applies check_0c77b42616b3_8 = .yes ∧ e.matchesTopic check_0c77b42616b3_8 = .yes ∧
    (t = check_0c77b42616b3_8.main ∨ check_0c77b42616b3_8.paired = some t) :=
  stated_iff check_0c77b42616b3_8 e t
example : tests check_0c77b42616b3_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
