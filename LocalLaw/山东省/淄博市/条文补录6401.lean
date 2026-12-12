import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第十条（节选）　鼓励单位和个人投资建设、开发利用人防工程和设施。
单项政策用词核对
-/
def check_be37a6e5850b_10 : Rule :=
  ⟨"", "单位和个人投资建设、开发利用人防工程和设施", .encourage, none⟩
theorem rule_be37a6e5850b_10 (e : Evidence) (t : Term) :
    review check_be37a6e5850b_10 e t = .stated ↔
    e.applies check_be37a6e5850b_10 = .yes ∧ e.matchesTopic check_be37a6e5850b_10 = .yes ∧
    (t = check_be37a6e5850b_10.main ∨ check_be37a6e5850b_10.paired = some t) :=
  stated_iff check_be37a6e5850b_10 e t
example : tests check_be37a6e5850b_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十六条（节选）　鼓励将具备条件的闲置办公用房、学校、宾馆、医院、厂房、商业设施等，改造为养老服务设施。
单项政策用词核对
-/
def check_027ede070cb1_16 : Rule :=
  ⟨"", "将具备条件的闲置办公用房、学校、宾馆、医院、厂房、商业设施等，改造为养老服务设施", .encourage, none⟩
theorem rule_027ede070cb1_16 (e : Evidence) (t : Term) :
    review check_027ede070cb1_16 e t = .stated ↔
    e.applies check_027ede070cb1_16 = .yes ∧ e.matchesTopic check_027ede070cb1_16 = .yes ∧
    (t = check_027ede070cb1_16.main ∨ check_027ede070cb1_16.paired = some t) :=
  stated_iff check_027ede070cb1_16 e t
example : tests check_027ede070cb1_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十四条（节选）　提倡具有相同服务意向和志趣爱好的志愿者在志愿服务组织的指导下，组成志愿服务团队开展服务。
单项政策用词核对
-/
def check_f9c9473f78d8_14 : Rule :=
  ⟨"", "具有相同服务意向和志趣爱好的志愿者在志愿服务组织的指导下，组成志愿服务团队开展服务", .promote, none⟩
theorem rule_f9c9473f78d8_14 (e : Evidence) (t : Term) :
    review check_f9c9473f78d8_14 e t = .stated ↔
    e.applies check_f9c9473f78d8_14 = .yes ∧ e.matchesTopic check_f9c9473f78d8_14 = .yes ∧
    (t = check_f9c9473f78d8_14.main ∨ check_f9c9473f78d8_14.paired = some t) :=
  stated_iff check_f9c9473f78d8_14 e t
example : tests check_f9c9473f78d8_14 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
