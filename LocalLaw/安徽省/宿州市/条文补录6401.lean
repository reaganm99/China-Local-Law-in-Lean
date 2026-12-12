import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第三条（节选）　鼓励采用市场化运作模式，引导社会资本参与农村垃圾治理。
单项政策用词核对
-/
def check_224267fe70b0_3 : Rule :=
  ⟨"", "采用市场化运作模式，引导社会资本参与农村垃圾治理", .encourage, none⟩
theorem rule_224267fe70b0_3 (e : Evidence) (t : Term) :
    review check_224267fe70b0_3 e t = .stated ↔
    e.applies check_224267fe70b0_3 = .yes ∧ e.matchesTopic check_224267fe70b0_3 = .yes ∧
    (t = check_224267fe70b0_3.main ∨ check_224267fe70b0_3.paired = some t) :=
  stated_iff check_224267fe70b0_3 e t
example : tests check_224267fe70b0_3 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十八条（节选）　鼓励国家机关、企业事业单位、基层群众性自治组织等利用本单位场所、设施设立爱心服务点、志愿服务站点，为户外工作者等有需要的人员提供饮用茶水、遮风避雨等便利服务。
单项政策用词核对
-/
def check_144c768c5c3d_28 : Rule :=
  ⟨"", "国家机关、企业事业单位、基层群众性自治组织等利用本单位场所、设施设立爱心服务点、志愿服务站点，为户外工作者等有需要的人员提供饮用茶水、遮风避雨等便利服务", .encourage, none⟩
theorem rule_144c768c5c3d_28 (e : Evidence) (t : Term) :
    review check_144c768c5c3d_28 e t = .stated ↔
    e.applies check_144c768c5c3d_28 = .yes ∧ e.matchesTopic check_144c768c5c3d_28 = .yes ∧
    (t = check_144c768c5c3d_28.main ∨ check_144c768c5c3d_28.paired = some t) :=
  stated_iff check_144c768c5c3d_28 e t
example : tests check_144c768c5c3d_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
