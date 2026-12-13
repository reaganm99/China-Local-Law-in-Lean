import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，以铸牢中华民族共同体意识为主线，充分发挥人民代表大会制度优势，践行全过程人民民主，健全吸纳民意、汇集民智工作机制，着力推动解决制约经济社会发展的突出问题和人民最关心最直接最现实的利益问题。
专门事项的工作原则与地方行动
-/
def check_9fc243516b90_3 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，以铸牢中华民族共同体意识为主线，充分发挥人民代表大会制度优势，践行全过程人民民主，健全吸纳民意、汇集民智工作机制，着力推动解决制约经济社会发展的突出问题和人民最关心最直接最现实的利益问题"⟩
theorem rule_9fc243516b90_3 (e : Evidence) (f : String → Fact) :
    ((review check_9fc243516b90_3 e).1 = .recorded ↔
      check_9fc243516b90_3.verbs ≠ [] ∧ e.scope check_9fc243516b90_3.context = .yes ∧
      e.sameSubject check_9fc243516b90_3.subject = .yes ∧
      ∀ v ∈ check_9fc243516b90_3.verbs, e.measure v check_9fc243516b90_3.subject = .yes) ∧
    review check_9fc243516b90_3 {e with outcome := f} = ((review check_9fc243516b90_3 e).1, f check_9fc243516b90_3.subject) :=
  ⟨recorded_iff check_9fc243516b90_3 e, outcome_independent check_9fc243516b90_3 e f⟩
example : tests check_9fc243516b90_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十八条（节选）　常务委员会要为人大代表开展活动，联系选民，进行视察，组织学习，反映意见建议，做好组织服务工作。
专门事项的工作原则与地方行动
-/
def check_af4a7468d5b3_48 : Rule :=
  ⟨"常务委员会要为人大代表", ["开展"], "活动，联系选民，进行视察，组织学习，反映意见建议，做好组织服务工作"⟩
theorem rule_af4a7468d5b3_48 (e : Evidence) (f : String → Fact) :
    ((review check_af4a7468d5b3_48 e).1 = .recorded ↔
      check_af4a7468d5b3_48.verbs ≠ [] ∧ e.scope check_af4a7468d5b3_48.context = .yes ∧
      e.sameSubject check_af4a7468d5b3_48.subject = .yes ∧
      ∀ v ∈ check_af4a7468d5b3_48.verbs, e.measure v check_af4a7468d5b3_48.subject = .yes) ∧
    review check_af4a7468d5b3_48 {e with outcome := f} = ((review check_af4a7468d5b3_48 e).1, f check_af4a7468d5b3_48.subject) :=
  ⟨recorded_iff check_af4a7468d5b3_48 e, outcome_independent check_af4a7468d5b3_48 e f⟩
example : tests check_af4a7468d5b3_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十六条（节选）　人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_b0bcb7d13d80_16 : Rule :=
  ⟨"人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_b0bcb7d13d80_16 (e : Evidence) (f : String → Fact) :
    ((review check_b0bcb7d13d80_16 e).1 = .recorded ↔
      check_b0bcb7d13d80_16.verbs ≠ [] ∧ e.scope check_b0bcb7d13d80_16.context = .yes ∧
      e.sameSubject check_b0bcb7d13d80_16.subject = .yes ∧
      ∀ v ∈ check_b0bcb7d13d80_16.verbs, e.measure v check_b0bcb7d13d80_16.subject = .yes) ∧
    review check_b0bcb7d13d80_16 {e with outcome := f} = ((review check_b0bcb7d13d80_16 e).1, f check_b0bcb7d13d80_16.subject) :=
  ⟨recorded_iff check_b0bcb7d13d80_16 e, outcome_independent check_b0bcb7d13d80_16 e f⟩
example : tests check_b0bcb7d13d80_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
