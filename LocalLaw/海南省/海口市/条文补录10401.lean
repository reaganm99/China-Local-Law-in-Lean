import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十一条（节选）　鼓励传统建筑工匠采用传统建造技术和建筑材料对传统建筑进行维护修缮。
工作措施与目标分列核对
-/
def check_4ad65a9a9418_11 : Rule :=
  ⟨"", ["鼓励"], "传统建筑工匠采用传统建造技术和建筑材料对传统建筑进行维护修缮"⟩
theorem rule_4ad65a9a9418_11 (e : Evidence) (f : String → Fact) :
    ((review check_4ad65a9a9418_11 e).1 = .recorded ↔
      check_4ad65a9a9418_11.verbs ≠ [] ∧ e.scope check_4ad65a9a9418_11.context = .yes ∧
      e.sameSubject check_4ad65a9a9418_11.subject = .yes ∧
      ∀ v ∈ check_4ad65a9a9418_11.verbs, e.measure v check_4ad65a9a9418_11.subject = .yes) ∧
    review check_4ad65a9a9418_11 {e with outcome := f} = ((review check_4ad65a9a9418_11 e).1, f check_4ad65a9a9418_11.subject) :=
  ⟨recorded_iff check_4ad65a9a9418_11 e, outcome_independent check_4ad65a9a9418_11 e f⟩
example : tests check_4ad65a9a9418_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十八条（节选）　鼓励发展绿色会展，推行绿色产品采购、绿色展台搭建和绿色会展服务，鼓励使用低碳、环保、节能及可循环利用的材料、产品、设备、技术举办会展活动。
工作措施与目标分列核对
-/
def check_a0e81457488b_18 : Rule :=
  ⟨"", ["鼓励"], "发展绿色会展，推行绿色产品采购、绿色展台搭建和绿色会展服务，鼓励使用低碳、环保、节能及可循环利用的材料、产品、设备、技术举办会展活动"⟩
theorem rule_a0e81457488b_18 (e : Evidence) (f : String → Fact) :
    ((review check_a0e81457488b_18 e).1 = .recorded ↔
      check_a0e81457488b_18.verbs ≠ [] ∧ e.scope check_a0e81457488b_18.context = .yes ∧
      e.sameSubject check_a0e81457488b_18.subject = .yes ∧
      ∀ v ∈ check_a0e81457488b_18.verbs, e.measure v check_a0e81457488b_18.subject = .yes) ∧
    review check_a0e81457488b_18 {e with outcome := f} = ((review check_a0e81457488b_18 e).1, f check_a0e81457488b_18.subject) :=
  ⟨recorded_iff check_a0e81457488b_18 e, outcome_independent check_a0e81457488b_18 e f⟩
example : tests check_a0e81457488b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第六条（节选）　倡导邻里互助养老，鼓励低龄、健康老年人为高龄、失能、重病、独居老年人提供帮助。
工作措施与目标分列核对
-/
def check_53b99561f587_6 : Rule :=
  ⟨"", ["倡导"], "邻里互助养老，鼓励低龄、健康老年人为高龄、失能、重病、独居老年人提供帮助"⟩
theorem rule_53b99561f587_6 (e : Evidence) (f : String → Fact) :
    ((review check_53b99561f587_6 e).1 = .recorded ↔
      check_53b99561f587_6.verbs ≠ [] ∧ e.scope check_53b99561f587_6.context = .yes ∧
      e.sameSubject check_53b99561f587_6.subject = .yes ∧
      ∀ v ∈ check_53b99561f587_6.verbs, e.measure v check_53b99561f587_6.subject = .yes) ∧
    review check_53b99561f587_6 {e with outcome := f} = ((review check_53b99561f587_6 e).1, f check_53b99561f587_6.subject) :=
  ⟨recorded_iff check_53b99561f587_6 e, outcome_independent check_53b99561f587_6 e f⟩
example : tests check_53b99561f587_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第六条（节选）　鼓励使用新技术、新材料、新工艺，推进市政设施建设绿色低碳发展，支持大数据、人工智能等信息技术在市政设施管理中的应用，提高市政设施建设和管理科学技术水平。
工作措施与目标分列核对
-/
def check_49e1a0e23cd7_6 : Rule :=
  ⟨"", ["鼓励"], "使用新技术、新材料、新工艺，推进市政设施建设绿色低碳发展，支持大数据、人工智能等信息技术在市政设施管理中的应用，提高市政设施建设和管理科学技术水平"⟩
theorem rule_49e1a0e23cd7_6 (e : Evidence) (f : String → Fact) :
    ((review check_49e1a0e23cd7_6 e).1 = .recorded ↔
      check_49e1a0e23cd7_6.verbs ≠ [] ∧ e.scope check_49e1a0e23cd7_6.context = .yes ∧
      e.sameSubject check_49e1a0e23cd7_6.subject = .yes ∧
      ∀ v ∈ check_49e1a0e23cd7_6.verbs, e.measure v check_49e1a0e23cd7_6.subject = .yes) ∧
    review check_49e1a0e23cd7_6 {e with outcome := f} = ((review check_49e1a0e23cd7_6 e).1, f check_49e1a0e23cd7_6.subject) :=
  ⟨recorded_iff check_49e1a0e23cd7_6 e, outcome_independent check_49e1a0e23cd7_6 e f⟩
example : tests check_49e1a0e23cd7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第六条（节选）　鼓励社会力量通过捐赠、设立基金支持科技创新活动。
工作措施与目标分列核对
-/
def check_199af14e04bf_6 : Rule :=
  ⟨"", ["鼓励"], "社会力量通过捐赠、设立基金支持科技创新活动"⟩
theorem rule_199af14e04bf_6 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_6 e).1 = .recorded ↔
      check_199af14e04bf_6.verbs ≠ [] ∧ e.scope check_199af14e04bf_6.context = .yes ∧
      e.sameSubject check_199af14e04bf_6.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_6.verbs, e.measure v check_199af14e04bf_6.subject = .yes) ∧
    review check_199af14e04bf_6 {e with outcome := f} = ((review check_199af14e04bf_6 e).1, f check_199af14e04bf_6.subject) :=
  ⟨recorded_iff check_199af14e04bf_6 e, outcome_independent check_199af14e04bf_6 e f⟩
example : tests check_199af14e04bf_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第七条（节选）　市人民政府建立科技金融服务体系，完善相关科技金融政策，支持金融机构创新科技金融产品和依托金融服务平台，开展股权质押、知识产权质押融资、科技保险和融资担保等科技金融业务，为科技企业提供融资服务。
工作措施与目标分列核对
-/
def check_199af14e04bf_7 : Rule :=
  ⟨"市人民政府", ["建立"], "科技金融服务体系，完善相关科技金融政策，支持金融机构创新科技金融产品和依托金融服务平台，开展股权质押、知识产权质押融资、科技保险和融资担保等科技金融业务，为科技企业提供融资服务"⟩
theorem rule_199af14e04bf_7 (e : Evidence) (f : String → Fact) :
    ((review check_199af14e04bf_7 e).1 = .recorded ↔
      check_199af14e04bf_7.verbs ≠ [] ∧ e.scope check_199af14e04bf_7.context = .yes ∧
      e.sameSubject check_199af14e04bf_7.subject = .yes ∧
      ∀ v ∈ check_199af14e04bf_7.verbs, e.measure v check_199af14e04bf_7.subject = .yes) ∧
    review check_199af14e04bf_7 {e with outcome := f} = ((review check_199af14e04bf_7 e).1, f check_199af14e04bf_7.subject) :=
  ⟨recorded_iff check_199af14e04bf_7 e, outcome_independent check_199af14e04bf_7 e f⟩
example : tests check_199af14e04bf_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第六条（节选）　支持工会、共青团、妇联、文联等人民团体和社会组织合理利用非物质文化遗产资源，弘扬中华优秀传统文化，鼓励社会力量参与非物质文化遗产保护工作，推动形成全社会广泛参与、动态保护、活态传承的非物质文化遗产保护环境。
工作措施与目标分列核对
-/
def check_52658ddc8f99_6 : Rule :=
  ⟨"", ["支持"], "工会、共青团、妇联、文联等人民团体和社会组织合理利用非物质文化遗产资源，弘扬中华优秀传统文化，鼓励社会力量参与非物质文化遗产保护工作，推动形成全社会广泛参与、动态保护、活态传承的非物质文化遗产保护环境"⟩
theorem rule_52658ddc8f99_6 (e : Evidence) (f : String → Fact) :
    ((review check_52658ddc8f99_6 e).1 = .recorded ↔
      check_52658ddc8f99_6.verbs ≠ [] ∧ e.scope check_52658ddc8f99_6.context = .yes ∧
      e.sameSubject check_52658ddc8f99_6.subject = .yes ∧
      ∀ v ∈ check_52658ddc8f99_6.verbs, e.measure v check_52658ddc8f99_6.subject = .yes) ∧
    review check_52658ddc8f99_6 {e with outcome := f} = ((review check_52658ddc8f99_6 e).1, f check_52658ddc8f99_6.subject) :=
  ⟨recorded_iff check_52658ddc8f99_6 e, outcome_independent check_52658ddc8f99_6 e f⟩
example : tests check_52658ddc8f99_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
