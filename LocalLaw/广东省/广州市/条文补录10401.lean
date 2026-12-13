import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十条（节选）　知识城管委会应当规范行政行为，依法行政，建立公开、透明、廉洁、高效、务实、便民的行政运行机制。
工作措施与目标分列核对
-/
def check_49c462488d24_10 : Rule :=
  ⟨"知识城管委会应当", ["规范"], "行政行为，依法行政，建立公开、透明、廉洁、高效、务实、便民的行政运行机制"⟩
theorem rule_49c462488d24_10 (e : Evidence) (f : String → Fact) :
    ((review check_49c462488d24_10 e).1 = .recorded ↔
      check_49c462488d24_10.verbs ≠ [] ∧ e.scope check_49c462488d24_10.context = .yes ∧
      e.sameSubject check_49c462488d24_10.subject = .yes ∧
      ∀ v ∈ check_49c462488d24_10.verbs, e.measure v check_49c462488d24_10.subject = .yes) ∧
    review check_49c462488d24_10 {e with outcome := f} = ((review check_49c462488d24_10 e).1, f check_49c462488d24_10.subject) :=
  ⟨recorded_iff check_49c462488d24_10 e, outcome_independent check_49c462488d24_10 e f⟩
example : tests check_49c462488d24_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十二条（节选）　支持知识城的单位根据需要引进高层次人才和创新创业团队。
工作措施与目标分列核对
-/
def check_49c462488d24_42 : Rule :=
  ⟨"", ["支持"], "知识城的单位根据需要引进高层次人才和创新创业团队"⟩
theorem rule_49c462488d24_42 (e : Evidence) (f : String → Fact) :
    ((review check_49c462488d24_42 e).1 = .recorded ↔
      check_49c462488d24_42.verbs ≠ [] ∧ e.scope check_49c462488d24_42.context = .yes ∧
      e.sameSubject check_49c462488d24_42.subject = .yes ∧
      ∀ v ∈ check_49c462488d24_42.verbs, e.measure v check_49c462488d24_42.subject = .yes) ∧
    review check_49c462488d24_42 {e with outcome := f} = ((review check_49c462488d24_42 e).1, f check_49c462488d24_42.subject) :=
  ⟨recorded_iff check_49c462488d24_42 e, outcome_independent check_49c462488d24_42 e f⟩
example : tests check_49c462488d24_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十四条（节选）　鼓励境内外专家在知识城从事与创新创业有关的各类合作活动。
工作措施与目标分列核对
-/
def check_49c462488d24_44 : Rule :=
  ⟨"", ["鼓励"], "境内外专家在知识城从事与创新创业有关的各类合作活动"⟩
theorem rule_49c462488d24_44 (e : Evidence) (f : String → Fact) :
    ((review check_49c462488d24_44 e).1 = .recorded ↔
      check_49c462488d24_44.verbs ≠ [] ∧ e.scope check_49c462488d24_44.context = .yes ∧
      e.sameSubject check_49c462488d24_44.subject = .yes ∧
      ∀ v ∈ check_49c462488d24_44.verbs, e.measure v check_49c462488d24_44.subject = .yes) ∧
    review check_49c462488d24_44 {e with outcome := f} = ((review check_49c462488d24_44 e).1, f check_49c462488d24_44.subject) :=
  ⟨recorded_iff check_49c462488d24_44 e, outcome_independent check_49c462488d24_44 e f⟩
example : tests check_49c462488d24_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四十八条（节选）　知识城管委会支持在知识城建立公共技术服务平台，为创新成果提供咨询和检测、测试等服务。
工作措施与目标分列核对
-/
def check_49c462488d24_48 : Rule :=
  ⟨"知识城管委会", ["支持"], "在知识城建立公共技术服务平台，为创新成果提供咨询和检测、测试等服务"⟩
theorem rule_49c462488d24_48 (e : Evidence) (f : String → Fact) :
    ((review check_49c462488d24_48 e).1 = .recorded ↔
      check_49c462488d24_48.verbs ≠ [] ∧ e.scope check_49c462488d24_48.context = .yes ∧
      e.sameSubject check_49c462488d24_48.subject = .yes ∧
      ∀ v ∈ check_49c462488d24_48.verbs, e.measure v check_49c462488d24_48.subject = .yes) ∧
    review check_49c462488d24_48 {e with outcome := f} = ((review check_49c462488d24_48 e).1, f check_49c462488d24_48.subject) :=
  ⟨recorded_iff check_49c462488d24_48 e, outcome_independent check_49c462488d24_48 e f⟩
example : tests check_49c462488d24_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十八条（节选）　本市全面加强中小投资者权益保护，完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权、表决权、收益权和监督权等合法权利。
工作措施与目标分列核对
-/
def check_0b518ae15e59_18 : Rule :=
  ⟨"本市全面", ["加强"], "中小投资者权益保护，完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权、表决权、收益权和监督权等合法权利"⟩
theorem rule_0b518ae15e59_18 (e : Evidence) (f : String → Fact) :
    ((review check_0b518ae15e59_18 e).1 = .recorded ↔
      check_0b518ae15e59_18.verbs ≠ [] ∧ e.scope check_0b518ae15e59_18.context = .yes ∧
      e.sameSubject check_0b518ae15e59_18.subject = .yes ∧
      ∀ v ∈ check_0b518ae15e59_18.verbs, e.measure v check_0b518ae15e59_18.subject = .yes) ∧
    review check_0b518ae15e59_18 {e with outcome := f} = ((review check_0b518ae15e59_18 e).1, f check_0b518ae15e59_18.subject) :=
  ⟨recorded_iff check_0b518ae15e59_18 e, outcome_independent check_0b518ae15e59_18 e f⟩
example : tests check_0b518ae15e59_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十三条（节选）　鼓励建立图书馆行业组织，支持行业组织发挥行业自律、行业代表、行业服务、行业指导和行业协调作用。
工作措施与目标分列核对
-/
def check_c0555304d246_33 : Rule :=
  ⟨"", ["鼓励"], "建立图书馆行业组织，支持行业组织发挥行业自律、行业代表、行业服务、行业指导和行业协调作用"⟩
theorem rule_c0555304d246_33 (e : Evidence) (f : String → Fact) :
    ((review check_c0555304d246_33 e).1 = .recorded ↔
      check_c0555304d246_33.verbs ≠ [] ∧ e.scope check_c0555304d246_33.context = .yes ∧
      e.sameSubject check_c0555304d246_33.subject = .yes ∧
      ∀ v ∈ check_c0555304d246_33.verbs, e.measure v check_c0555304d246_33.subject = .yes) ∧
    review check_c0555304d246_33 {e with outcome := f} = ((review check_c0555304d246_33 e).1, f check_c0555304d246_33.subject) :=
  ⟨recorded_iff check_c0555304d246_33 e, outcome_independent check_c0555304d246_33 e f⟩
example : tests check_c0555304d246_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十一条（节选）　本市促进居家社区机构养老服务融合发展，优先发展具备全托、日托和上门服务等综合功能的社区嵌入式养老机构。
工作措施与目标分列核对
-/
def check_9082bdd79955_21 : Rule :=
  ⟨"本市", ["促进"], "居家社区机构养老服务融合发展，优先发展具备全托、日托和上门服务等综合功能的社区嵌入式养老机构"⟩
theorem rule_9082bdd79955_21 (e : Evidence) (f : String → Fact) :
    ((review check_9082bdd79955_21 e).1 = .recorded ↔
      check_9082bdd79955_21.verbs ≠ [] ∧ e.scope check_9082bdd79955_21.context = .yes ∧
      e.sameSubject check_9082bdd79955_21.subject = .yes ∧
      ∀ v ∈ check_9082bdd79955_21.verbs, e.measure v check_9082bdd79955_21.subject = .yes) ∧
    review check_9082bdd79955_21 {e with outcome := f} = ((review check_9082bdd79955_21 e).1, f check_9082bdd79955_21.subject) :=
  ⟨recorded_iff check_9082bdd79955_21 e, outcome_independent check_9082bdd79955_21 e f⟩
example : tests check_9082bdd79955_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十四条（节选）　鼓励社会力量举办专业化、规模化、连锁化的养老服务组织，满足不同层次的养老需求，鼓励养老服务组织跨区联合、资源共享，发展异地互动养老，推动形成一批具有品牌竞争力和社会责任感的养老服务组织。
工作措施与目标分列核对
-/
def check_9082bdd79955_54 : Rule :=
  ⟨"", ["鼓励"], "社会力量举办专业化、规模化、连锁化的养老服务组织，满足不同层次的养老需求，鼓励养老服务组织跨区联合、资源共享，发展异地互动养老，推动形成一批具有品牌竞争力和社会责任感的养老服务组织"⟩
theorem rule_9082bdd79955_54 (e : Evidence) (f : String → Fact) :
    ((review check_9082bdd79955_54 e).1 = .recorded ↔
      check_9082bdd79955_54.verbs ≠ [] ∧ e.scope check_9082bdd79955_54.context = .yes ∧
      e.sameSubject check_9082bdd79955_54.subject = .yes ∧
      ∀ v ∈ check_9082bdd79955_54.verbs, e.measure v check_9082bdd79955_54.subject = .yes) ∧
    review check_9082bdd79955_54 {e with outcome := f} = ((review check_9082bdd79955_54 e).1, f check_9082bdd79955_54.subject) :=
  ⟨recorded_iff check_9082bdd79955_54 e, outcome_independent check_9082bdd79955_54 e f⟩
example : tests check_9082bdd79955_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十九条（节选）　本市建立国土空间生态修复机制，分区分类有序开展土地、矿产、海洋、森林、湿地等各类国土空间生态要素的保护修复，推进国土空间全要素整体保护、系统修复、综合治理。
工作措施与目标分列核对
-/
def check_394abda6a156_59 : Rule :=
  ⟨"本市", ["建立"], "国土空间生态修复机制，分区分类有序开展土地、矿产、海洋、森林、湿地等各类国土空间生态要素的保护修复，推进国土空间全要素整体保护、系统修复、综合治理"⟩
theorem rule_394abda6a156_59 (e : Evidence) (f : String → Fact) :
    ((review check_394abda6a156_59 e).1 = .recorded ↔
      check_394abda6a156_59.verbs ≠ [] ∧ e.scope check_394abda6a156_59.context = .yes ∧
      e.sameSubject check_394abda6a156_59.subject = .yes ∧
      ∀ v ∈ check_394abda6a156_59.verbs, e.measure v check_394abda6a156_59.subject = .yes) ∧
    review check_394abda6a156_59 {e with outcome := f} = ((review check_394abda6a156_59 e).1, f check_394abda6a156_59.subject) :=
  ⟨recorded_iff check_394abda6a156_59 e, outcome_independent check_394abda6a156_59 e f⟩
example : tests check_394abda6a156_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第三条（节选）　本市优先发展教育，保障教育经费投入，完善多渠道筹措教育经费的体制，使教育事业的发展适度超前于本市经济、社会的发展。
工作措施与目标分列核对
-/
def check_82e2f0530a7e_3 : Rule :=
  ⟨"本市优先", ["发展"], "教育，保障教育经费投入，完善多渠道筹措教育经费的体制，使教育事业的发展适度超前于本市经济、社会的发展"⟩
theorem rule_82e2f0530a7e_3 (e : Evidence) (f : String → Fact) :
    ((review check_82e2f0530a7e_3 e).1 = .recorded ↔
      check_82e2f0530a7e_3.verbs ≠ [] ∧ e.scope check_82e2f0530a7e_3.context = .yes ∧
      e.sameSubject check_82e2f0530a7e_3.subject = .yes ∧
      ∀ v ∈ check_82e2f0530a7e_3.verbs, e.measure v check_82e2f0530a7e_3.subject = .yes) ∧
    review check_82e2f0530a7e_3 {e with outcome := f} = ((review check_82e2f0530a7e_3 e).1, f check_82e2f0530a7e_3.subject) :=
  ⟨recorded_iff check_82e2f0530a7e_3 e, outcome_independent check_82e2f0530a7e_3 e f⟩
example : tests check_82e2f0530a7e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
