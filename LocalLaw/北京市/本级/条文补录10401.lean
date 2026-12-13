import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十条（节选）　支持示范区内的中小企业技术创新，通过资金资助、设立孵化器、搭建公共服务平台等多种方式，引导中小企业向专、新、特、精方向发展，提高市场竞争力。
工作措施与目标分列核对
-/
def check_735b9808b856_20 : Rule :=
  ⟨"", ["支持"], "示范区内的中小企业技术创新，通过资金资助、设立孵化器、搭建公共服务平台等多种方式，引导中小企业向专、新、特、精方向发展，提高市场竞争力"⟩
theorem rule_735b9808b856_20 (e : Evidence) (f : String → Fact) :
    ((review check_735b9808b856_20 e).1 = .recorded ↔
      check_735b9808b856_20.verbs ≠ [] ∧ e.scope check_735b9808b856_20.context = .yes ∧
      e.sameSubject check_735b9808b856_20.subject = .yes ∧
      ∀ v ∈ check_735b9808b856_20.verbs, e.measure v check_735b9808b856_20.subject = .yes) ∧
    review check_735b9808b856_20 {e with outcome := f} = ((review check_735b9808b856_20 e).1, f check_735b9808b856_20.subject) :=
  ⟨recorded_iff check_735b9808b856_20 e, outcome_independent check_735b9808b856_20 e f⟩
example : tests check_735b9808b856_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十二条（节选）　本市加强北京中轴线世界文化遗产的国际阐释展示，推动文化遗产领域的国际交流合作，加强与国际社会的文化互动、文明互鉴。
工作措施与目标分列核对
-/
def check_b7cac74d8305_12 : Rule :=
  ⟨"本市", ["加强"], "北京中轴线世界文化遗产的国际阐释展示，推动文化遗产领域的国际交流合作，加强与国际社会的文化互动、文明互鉴"⟩
theorem rule_b7cac74d8305_12 (e : Evidence) (f : String → Fact) :
    ((review check_b7cac74d8305_12 e).1 = .recorded ↔
      check_b7cac74d8305_12.verbs ≠ [] ∧ e.scope check_b7cac74d8305_12.context = .yes ∧
      e.sameSubject check_b7cac74d8305_12.subject = .yes ∧
      ∀ v ∈ check_b7cac74d8305_12.verbs, e.measure v check_b7cac74d8305_12.subject = .yes) ∧
    review check_b7cac74d8305_12 {e with outcome := f} = ((review check_b7cac74d8305_12 e).1, f check_b7cac74d8305_12.subject) :=
  ⟨recorded_iff check_b7cac74d8305_12 e, outcome_independent check_b7cac74d8305_12 e f⟩
example : tests check_b7cac74d8305_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四条（节选）　本市建立健全党委领导、政府统筹、单位实施、公众参与、社会监督的北京历史文化名城保护工作机制。
工作措施与目标分列核对
-/
def check_dfbd274d6aa0_4 : Rule :=
  ⟨"本市", ["建立"], "健全党委领导、政府统筹、单位实施、公众参与、社会监督的北京历史文化名城保护工作机制"⟩
theorem rule_dfbd274d6aa0_4 (e : Evidence) (f : String → Fact) :
    ((review check_dfbd274d6aa0_4 e).1 = .recorded ↔
      check_dfbd274d6aa0_4.verbs ≠ [] ∧ e.scope check_dfbd274d6aa0_4.context = .yes ∧
      e.sameSubject check_dfbd274d6aa0_4.subject = .yes ∧
      ∀ v ∈ check_dfbd274d6aa0_4.verbs, e.measure v check_dfbd274d6aa0_4.subject = .yes) ∧
    review check_dfbd274d6aa0_4 {e with outcome := f} = ((review check_dfbd274d6aa0_4 e).1, f check_dfbd274d6aa0_4.subject) :=
  ⟨recorded_iff check_dfbd274d6aa0_4 e, outcome_independent check_dfbd274d6aa0_4 e f⟩
example : tests check_dfbd274d6aa0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二条（节选）　本市优化仲裁发展环境，支持仲裁改革创新，提高仲裁公信力和影响力，建设仲裁制度接轨国际、资源优质集聚、机构国际一流、服务专业高效、司法保障优良的国际商事仲裁中心。
工作措施与目标分列核对
-/
def check_fa5052356a3c_2 : Rule :=
  ⟨"本市", ["优化"], "仲裁发展环境，支持仲裁改革创新，提高仲裁公信力和影响力，建设仲裁制度接轨国际、资源优质集聚、机构国际一流、服务专业高效、司法保障优良的国际商事仲裁中心"⟩
theorem rule_fa5052356a3c_2 (e : Evidence) (f : String → Fact) :
    ((review check_fa5052356a3c_2 e).1 = .recorded ↔
      check_fa5052356a3c_2.verbs ≠ [] ∧ e.scope check_fa5052356a3c_2.context = .yes ∧
      e.sameSubject check_fa5052356a3c_2.subject = .yes ∧
      ∀ v ∈ check_fa5052356a3c_2.verbs, e.measure v check_fa5052356a3c_2.subject = .yes) ∧
    review check_fa5052356a3c_2 {e with outcome := f} = ((review check_fa5052356a3c_2 e).1, f check_fa5052356a3c_2.subject) :=
  ⟨recorded_iff check_fa5052356a3c_2 e, outcome_independent check_fa5052356a3c_2 e f⟩
example : tests check_fa5052356a3c_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十三条（节选）　人民法院完善对仲裁的司法监督与保障机制，实行仲裁司法审查案件相对集中管辖归口办理工作机制，统一仲裁司法审查标准，加强与仲裁机构的衔接，提高仲裁司法审查案件审理效率。
工作措施与目标分列核对
-/
def check_fa5052356a3c_23 : Rule :=
  ⟨"人民法院", ["完善"], "对仲裁的司法监督与保障机制，实行仲裁司法审查案件相对集中管辖归口办理工作机制，统一仲裁司法审查标准，加强与仲裁机构的衔接，提高仲裁司法审查案件审理效率"⟩
theorem rule_fa5052356a3c_23 (e : Evidence) (f : String → Fact) :
    ((review check_fa5052356a3c_23 e).1 = .recorded ↔
      check_fa5052356a3c_23.verbs ≠ [] ∧ e.scope check_fa5052356a3c_23.context = .yes ∧
      e.sameSubject check_fa5052356a3c_23.subject = .yes ∧
      ∀ v ∈ check_fa5052356a3c_23.verbs, e.measure v check_fa5052356a3c_23.subject = .yes) ∧
    review check_fa5052356a3c_23 {e with outcome := f} = ((review check_fa5052356a3c_23 e).1, f check_fa5052356a3c_23.subject) :=
  ⟨recorded_iff check_fa5052356a3c_23 e, outcome_independent check_fa5052356a3c_23 e f⟩
example : tests check_fa5052356a3c_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十九条（节选）　本市加强仲裁、调解、诉讼等多元争议解决方式的衔接协调，健全化解争议全链条解决机制，为市场主体提供多元、高效、优质、便利的商事争议解决服务。
工作措施与目标分列核对
-/
def check_fa5052356a3c_29 : Rule :=
  ⟨"本市", ["加强"], "仲裁、调解、诉讼等多元争议解决方式的衔接协调，健全化解争议全链条解决机制，为市场主体提供多元、高效、优质、便利的商事争议解决服务"⟩
theorem rule_fa5052356a3c_29 (e : Evidence) (f : String → Fact) :
    ((review check_fa5052356a3c_29 e).1 = .recorded ↔
      check_fa5052356a3c_29.verbs ≠ [] ∧ e.scope check_fa5052356a3c_29.context = .yes ∧
      e.sameSubject check_fa5052356a3c_29.subject = .yes ∧
      ∀ v ∈ check_fa5052356a3c_29.verbs, e.measure v check_fa5052356a3c_29.subject = .yes) ∧
    review check_fa5052356a3c_29 {e with outcome := f} = ((review check_fa5052356a3c_29 e).1, f check_fa5052356a3c_29.subject) :=
  ⟨recorded_iff check_fa5052356a3c_29 e, outcome_independent check_fa5052356a3c_29 e f⟩
example : tests check_fa5052356a3c_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第九条（节选）　本市加强国际科技创新开放合作，拓展合作路径，完善合作机制，构建开放、便利、公平的合作环境，主动融入全球科技创新网络。
工作措施与目标分列核对
-/
def check_a06ed38236a5_9 : Rule :=
  ⟨"本市", ["加强"], "国际科技创新开放合作，拓展合作路径，完善合作机制，构建开放、便利、公平的合作环境，主动融入全球科技创新网络"⟩
theorem rule_a06ed38236a5_9 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_9 e).1 = .recorded ↔
      check_a06ed38236a5_9.verbs ≠ [] ∧ e.scope check_a06ed38236a5_9.context = .yes ∧
      e.sameSubject check_a06ed38236a5_9.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_9.verbs, e.measure v check_a06ed38236a5_9.subject = .yes) ∧
    review check_a06ed38236a5_9 {e with outcome := f} = ((review check_a06ed38236a5_9 e).1, f check_a06ed38236a5_9.subject) :=
  ⟨recorded_iff check_a06ed38236a5_9 e, outcome_independent check_a06ed38236a5_9 e f⟩
example : tests check_a06ed38236a5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第十一条（节选）　本市弘扬追求真理、崇尚创新、实事求是的科学精神，弘扬科学家精神、企业家精神、工匠精神，营造敢为人先、鼓励创新、宽容失败的创新创业文化氛围。
工作措施与目标分列核对
-/
def check_a06ed38236a5_11 : Rule :=
  ⟨"本市", ["弘扬"], "追求真理、崇尚创新、实事求是的科学精神，弘扬科学家精神、企业家精神、工匠精神，营造敢为人先、鼓励创新、宽容失败的创新创业文化氛围"⟩
theorem rule_a06ed38236a5_11 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_11 e).1 = .recorded ↔
      check_a06ed38236a5_11.verbs ≠ [] ∧ e.scope check_a06ed38236a5_11.context = .yes ∧
      e.sameSubject check_a06ed38236a5_11.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_11.verbs, e.measure v check_a06ed38236a5_11.subject = .yes) ∧
    review check_a06ed38236a5_11 {e with outcome := f} = ((review check_a06ed38236a5_11 e).1, f check_a06ed38236a5_11.subject) :=
  ⟨recorded_iff check_a06ed38236a5_11 e, outcome_independent check_a06ed38236a5_11 e f⟩
example : tests check_a06ed38236a5_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十条（节选）　本市促进基础研究、应用研究、成果转化融通发展。
工作措施与目标分列核对
-/
def check_a06ed38236a5_20 : Rule :=
  ⟨"本市", ["促进"], "基础研究、应用研究、成果转化融通发展"⟩
theorem rule_a06ed38236a5_20 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_20 e).1 = .recorded ↔
      check_a06ed38236a5_20.verbs ≠ [] ∧ e.scope check_a06ed38236a5_20.context = .yes ∧
      e.sameSubject check_a06ed38236a5_20.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_20.verbs, e.measure v check_a06ed38236a5_20.subject = .yes) ∧
    review check_a06ed38236a5_20 {e with outcome := f} = ((review check_a06ed38236a5_20 e).1, f check_a06ed38236a5_20.subject) :=
  ⟨recorded_iff check_a06ed38236a5_20 e, outcome_independent check_a06ed38236a5_20 e f⟩
example : tests check_a06ed38236a5_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十条（节选）　本市完善创新人才引进政策，加大对急需紧缺创新人才的引进力度。
工作措施与目标分列核对
-/
def check_a06ed38236a5_40 : Rule :=
  ⟨"本市", ["完善"], "创新人才引进政策，加大对急需紧缺创新人才的引进力度"⟩
theorem rule_a06ed38236a5_40 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_40 e).1 = .recorded ↔
      check_a06ed38236a5_40.verbs ≠ [] ∧ e.scope check_a06ed38236a5_40.context = .yes ∧
      e.sameSubject check_a06ed38236a5_40.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_40.verbs, e.measure v check_a06ed38236a5_40.subject = .yes) ∧
    review check_a06ed38236a5_40 {e with outcome := f} = ((review check_a06ed38236a5_40 e).1, f check_a06ed38236a5_40.subject) :=
  ⟨recorded_iff check_a06ed38236a5_40 e, outcome_independent check_a06ed38236a5_40 e f⟩
example : tests check_a06ed38236a5_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十三条（节选）　鼓励科研机构、高等学校根据需要设置流动岗位，聘请有创新实践经验的创新人才担任兼职研究人员或者兼职教师。
工作措施与目标分列核对
-/
def check_a06ed38236a5_43 : Rule :=
  ⟨"", ["鼓励"], "科研机构、高等学校根据需要设置流动岗位，聘请有创新实践经验的创新人才担任兼职研究人员或者兼职教师"⟩
theorem rule_a06ed38236a5_43 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_43 e).1 = .recorded ↔
      check_a06ed38236a5_43.verbs ≠ [] ∧ e.scope check_a06ed38236a5_43.context = .yes ∧
      e.sameSubject check_a06ed38236a5_43.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_43.verbs, e.measure v check_a06ed38236a5_43.subject = .yes) ∧
    review check_a06ed38236a5_43 {e with outcome := f} = ((review check_a06ed38236a5_43 e).1, f check_a06ed38236a5_43.subject) :=
  ⟨recorded_iff check_a06ed38236a5_43 e, outcome_independent check_a06ed38236a5_43 e f⟩
example : tests check_a06ed38236a5_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十八条（节选）　本市推进科技体制改革和制度创新，依托中关村国家自主创新示范区、国家服务业扩大开放综合示范区和中国（北京）自由贸易试验区建设，持续探索激励创新的先行先试政策，建立科技创新容错机制，激发和保护各类创新主体开展科技创新活动的积极性。
工作措施与目标分列核对
-/
def check_a06ed38236a5_48 : Rule :=
  ⟨"本市", ["推进"], "科技体制改革和制度创新，依托中关村国家自主创新示范区、国家服务业扩大开放综合示范区和中国（北京）自由贸易试验区建设，持续探索激励创新的先行先试政策，建立科技创新容错机制，激发和保护各类创新主体开展科技创新活动的积极性"⟩
theorem rule_a06ed38236a5_48 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_48 e).1 = .recorded ↔
      check_a06ed38236a5_48.verbs ≠ [] ∧ e.scope check_a06ed38236a5_48.context = .yes ∧
      e.sameSubject check_a06ed38236a5_48.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_48.verbs, e.measure v check_a06ed38236a5_48.subject = .yes) ∧
    review check_a06ed38236a5_48 {e with outcome := f} = ((review check_a06ed38236a5_48 e).1, f check_a06ed38236a5_48.subject) :=
  ⟨recorded_iff check_a06ed38236a5_48 e, outcome_independent check_a06ed38236a5_48 e f⟩
example : tests check_a06ed38236a5_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十六条（节选）　本市建立北京国际科技创新中心网络服务平台，为创新主体提供科技成果、资金、政策等信息服务。
工作措施与目标分列核对
-/
def check_a06ed38236a5_56 : Rule :=
  ⟨"本市", ["建立"], "北京国际科技创新中心网络服务平台，为创新主体提供科技成果、资金、政策等信息服务"⟩
theorem rule_a06ed38236a5_56 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_56 e).1 = .recorded ↔
      check_a06ed38236a5_56.verbs ≠ [] ∧ e.scope check_a06ed38236a5_56.context = .yes ∧
      e.sameSubject check_a06ed38236a5_56.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_56.verbs, e.measure v check_a06ed38236a5_56.subject = .yes) ∧
    review check_a06ed38236a5_56 {e with outcome := f} = ((review check_a06ed38236a5_56 e).1, f check_a06ed38236a5_56.subject) :=
  ⟨recorded_iff check_a06ed38236a5_56 e, outcome_independent check_a06ed38236a5_56 e f⟩
example : tests check_a06ed38236a5_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十六条（节选）　本市发挥国际交往中心功能建设资源优势，加强与国际组织、外国地方政府的科技交流合作。
工作措施与目标分列核对
-/
def check_a06ed38236a5_66 : Rule :=
  ⟨"本市", ["发挥"], "国际交往中心功能建设资源优势，加强与国际组织、外国地方政府的科技交流合作"⟩
theorem rule_a06ed38236a5_66 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_66 e).1 = .recorded ↔
      check_a06ed38236a5_66.verbs ≠ [] ∧ e.scope check_a06ed38236a5_66.context = .yes ∧
      e.sameSubject check_a06ed38236a5_66.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_66.verbs, e.measure v check_a06ed38236a5_66.subject = .yes) ∧
    review check_a06ed38236a5_66 {e with outcome := f} = ((review check_a06ed38236a5_66 e).1, f check_a06ed38236a5_66.subject) :=
  ⟨recorded_iff check_a06ed38236a5_66 e, outcome_independent check_a06ed38236a5_66 e f⟩
example : tests check_a06ed38236a5_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十八条（节选）　本市推动建设具有国际影响力的科技文献和数据共享平台，支持在京创办科技类国际学术期刊，促进国际科研学术资源开放共享。
工作措施与目标分列核对
-/
def check_a06ed38236a5_68 : Rule :=
  ⟨"本市", ["推动"], "建设具有国际影响力的科技文献和数据共享平台，支持在京创办科技类国际学术期刊，促进国际科研学术资源开放共享"⟩
theorem rule_a06ed38236a5_68 (e : Evidence) (f : String → Fact) :
    ((review check_a06ed38236a5_68 e).1 = .recorded ↔
      check_a06ed38236a5_68.verbs ≠ [] ∧ e.scope check_a06ed38236a5_68.context = .yes ∧
      e.sameSubject check_a06ed38236a5_68.subject = .yes ∧
      ∀ v ∈ check_a06ed38236a5_68.verbs, e.measure v check_a06ed38236a5_68.subject = .yes) ∧
    review check_a06ed38236a5_68 {e with outcome := f} = ((review check_a06ed38236a5_68 e).1, f check_a06ed38236a5_68.subject) :=
  ⟨recorded_iff check_a06ed38236a5_68 e, outcome_independent check_a06ed38236a5_68 e f⟩
example : tests check_a06ed38236a5_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第三十一条（节选）　本市加强城市副中心产业要素保障，支持城市副中心深化要素市场化配置综合改革，因地制宜安排重大产业项目，并依法给予必要的支持。
工作措施与目标分列核对
-/
def check_a6bfe7439702_31 : Rule :=
  ⟨"本市", ["加强"], "城市副中心产业要素保障，支持城市副中心深化要素市场化配置综合改革，因地制宜安排重大产业项目，并依法给予必要的支持"⟩
theorem rule_a6bfe7439702_31 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_31 e).1 = .recorded ↔
      check_a6bfe7439702_31.verbs ≠ [] ∧ e.scope check_a6bfe7439702_31.context = .yes ∧
      e.sameSubject check_a6bfe7439702_31.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_31.verbs, e.measure v check_a6bfe7439702_31.subject = .yes) ∧
    review check_a6bfe7439702_31 {e with outcome := f} = ((review check_a6bfe7439702_31 e).1, f check_a6bfe7439702_31.subject) :=
  ⟨recorded_iff check_a6bfe7439702_31 e, outcome_independent check_a6bfe7439702_31 e f⟩
example : tests check_a6bfe7439702_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十二条（节选）　本市优化教育资源配置布局，支持中心城区优质办学主体在城市副中心跨区域办学，鼓励高等院校围绕城市副中心区域科技创新和相关产业布局急需学科、特色学科专业，加强高端适用人才培养。
工作措施与目标分列核对
-/
def check_a6bfe7439702_52 : Rule :=
  ⟨"本市", ["优化"], "教育资源配置布局，支持中心城区优质办学主体在城市副中心跨区域办学，鼓励高等院校围绕城市副中心区域科技创新和相关产业布局急需学科、特色学科专业，加强高端适用人才培养"⟩
theorem rule_a6bfe7439702_52 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_52 e).1 = .recorded ↔
      check_a6bfe7439702_52.verbs ≠ [] ∧ e.scope check_a6bfe7439702_52.context = .yes ∧
      e.sameSubject check_a6bfe7439702_52.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_52.verbs, e.measure v check_a6bfe7439702_52.subject = .yes) ∧
    review check_a6bfe7439702_52 {e with outcome := f} = ((review check_a6bfe7439702_52 e).1, f check_a6bfe7439702_52.subject) :=
  ⟨recorded_iff check_a6bfe7439702_52 e, outcome_independent check_a6bfe7439702_52 e f⟩
example : tests check_a6bfe7439702_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十九条（节选）　本市统筹中心城区功能疏解承接工作，完善支持保障措施，有序推动市级党政机关和市属行政事业单位，以及符合城市副中心功能定位的公共服务资源、社会服务机构和企业等向城市副中心疏解，促进中心城区与城市副中心紧密对接、良性互动。
工作措施与目标分列核对
-/
def check_a6bfe7439702_59 : Rule :=
  ⟨"本市", ["统筹"], "中心城区功能疏解承接工作，完善支持保障措施，有序推动市级党政机关和市属行政事业单位，以及符合城市副中心功能定位的公共服务资源、社会服务机构和企业等向城市副中心疏解，促进中心城区与城市副中心紧密对接、良性互动"⟩
theorem rule_a6bfe7439702_59 (e : Evidence) (f : String → Fact) :
    ((review check_a6bfe7439702_59 e).1 = .recorded ↔
      check_a6bfe7439702_59.verbs ≠ [] ∧ e.scope check_a6bfe7439702_59.context = .yes ∧
      e.sameSubject check_a6bfe7439702_59.subject = .yes ∧
      ∀ v ∈ check_a6bfe7439702_59.verbs, e.measure v check_a6bfe7439702_59.subject = .yes) ∧
    review check_a6bfe7439702_59 {e with outcome := f} = ((review check_a6bfe7439702_59 e).1, f check_a6bfe7439702_59.subject) :=
  ⟨recorded_iff check_a6bfe7439702_59 e, outcome_independent check_a6bfe7439702_59 e f⟩
example : tests check_a6bfe7439702_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十八条（节选）　本市建立专利研究开发、实施和交易的服务体系，建设专利公共信息服务基础设施、各类专业专题专利数据库，开展专利信息数据检索、加工和分析，促进专利信息的传播和利用，推动专利交易和专利运用。
工作措施与目标分列核对
-/
def check_a8bf81800eda_28 : Rule :=
  ⟨"本市", ["建立"], "专利研究开发、实施和交易的服务体系，建设专利公共信息服务基础设施、各类专业专题专利数据库，开展专利信息数据检索、加工和分析，促进专利信息的传播和利用，推动专利交易和专利运用"⟩
theorem rule_a8bf81800eda_28 (e : Evidence) (f : String → Fact) :
    ((review check_a8bf81800eda_28 e).1 = .recorded ↔
      check_a8bf81800eda_28.verbs ≠ [] ∧ e.scope check_a8bf81800eda_28.context = .yes ∧
      e.sameSubject check_a8bf81800eda_28.subject = .yes ∧
      ∀ v ∈ check_a8bf81800eda_28.verbs, e.measure v check_a8bf81800eda_28.subject = .yes) ∧
    review check_a8bf81800eda_28 {e with outcome := f} = ((review check_a8bf81800eda_28 e).1, f check_a8bf81800eda_28.subject) :=
  ⟨recorded_iff check_a8bf81800eda_28 e, outcome_independent check_a8bf81800eda_28 e f⟩
example : tests check_a8bf81800eda_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十三条（节选）　本市鼓励发展专利服务业，支持专利中介服务机构发展，加强专利中介服务业人才队伍建设，培育专利中介服务市场，完善专利中介服务体系。
工作措施与目标分列核对
-/
def check_a8bf81800eda_43 : Rule :=
  ⟨"本市", ["鼓励"], "发展专利服务业，支持专利中介服务机构发展，加强专利中介服务业人才队伍建设，培育专利中介服务市场，完善专利中介服务体系"⟩
theorem rule_a8bf81800eda_43 (e : Evidence) (f : String → Fact) :
    ((review check_a8bf81800eda_43 e).1 = .recorded ↔
      check_a8bf81800eda_43.verbs ≠ [] ∧ e.scope check_a8bf81800eda_43.context = .yes ∧
      e.sameSubject check_a8bf81800eda_43.subject = .yes ∧
      ∀ v ∈ check_a8bf81800eda_43.verbs, e.measure v check_a8bf81800eda_43.subject = .yes) ∧
    review check_a8bf81800eda_43 {e with outcome := f} = ((review check_a8bf81800eda_43 e).1, f check_a8bf81800eda_43.subject) :=
  ⟨recorded_iff check_a8bf81800eda_43 e, outcome_independent check_a8bf81800eda_43 e f⟩
example : tests check_a8bf81800eda_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第六条（节选）　乡、民族乡、镇人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_e99c62bae113_6 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_e99c62bae113_6 (e : Evidence) (f : String → Fact) :
    ((review check_e99c62bae113_6 e).1 = .recorded ↔
      check_e99c62bae113_6.verbs ≠ [] ∧ e.scope check_e99c62bae113_6.context = .yes ∧
      e.sameSubject check_e99c62bae113_6.subject = .yes ∧
      ∀ v ∈ check_e99c62bae113_6.verbs, e.measure v check_e99c62bae113_6.subject = .yes) ∧
    review check_e99c62bae113_6 {e with outcome := f} = ((review check_e99c62bae113_6 e).1, f check_e99c62bae113_6.subject) :=
  ⟨recorded_iff check_e99c62bae113_6 e, outcome_independent check_e99c62bae113_6 e f⟩
example : tests check_e99c62bae113_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第七条（节选）　本市推动完善京津冀乡村振兴促进协同工作机制，在农业科技创新、农产品供销、产业发展、人才培养、文化传承、生态环境保护、行政执法等方面加强交流合作。
工作措施与目标分列核对
-/
def check_9233738b5baf_7 : Rule :=
  ⟨"本市", ["推动"], "完善京津冀乡村振兴促进协同工作机制，在农业科技创新、农产品供销、产业发展、人才培养、文化传承、生态环境保护、行政执法等方面加强交流合作"⟩
theorem rule_9233738b5baf_7 (e : Evidence) (f : String → Fact) :
    ((review check_9233738b5baf_7 e).1 = .recorded ↔
      check_9233738b5baf_7.verbs ≠ [] ∧ e.scope check_9233738b5baf_7.context = .yes ∧
      e.sameSubject check_9233738b5baf_7.subject = .yes ∧
      ∀ v ∈ check_9233738b5baf_7.verbs, e.measure v check_9233738b5baf_7.subject = .yes) ∧
    review check_9233738b5baf_7 {e with outcome := f} = ((review check_9233738b5baf_7 e).1, f check_9233738b5baf_7.subject) :=
  ⟨recorded_iff check_9233738b5baf_7 e, outcome_independent check_9233738b5baf_7 e f⟩
example : tests check_9233738b5baf_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第七条（节选）　本市建立讨论、决定重大事项议题协调机制，沟通协商重大事项议题。
工作措施与目标分列核对
-/
def check_e3ac9ceea7c0_7 : Rule :=
  ⟨"本市", ["建立"], "讨论、决定重大事项议题协调机制，沟通协商重大事项议题"⟩
theorem rule_e3ac9ceea7c0_7 (e : Evidence) (f : String → Fact) :
    ((review check_e3ac9ceea7c0_7 e).1 = .recorded ↔
      check_e3ac9ceea7c0_7.verbs ≠ [] ∧ e.scope check_e3ac9ceea7c0_7.context = .yes ∧
      e.sameSubject check_e3ac9ceea7c0_7.subject = .yes ∧
      ∀ v ∈ check_e3ac9ceea7c0_7.verbs, e.measure v check_e3ac9ceea7c0_7.subject = .yes) ∧
    review check_e3ac9ceea7c0_7 {e with outcome := f} = ((review check_e3ac9ceea7c0_7 e).1, f check_e3ac9ceea7c0_7.subject) :=
  ⟨recorded_iff check_e3ac9ceea7c0_7 e, outcome_independent check_e3ac9ceea7c0_7 e f⟩
example : tests check_e3ac9ceea7c0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四条（节选）　常务委员会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_69b9fa6a7fff_4 : Rule :=
  ⟨"常务委员会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_69b9fa6a7fff_4 (e : Evidence) (f : String → Fact) :
    ((review check_69b9fa6a7fff_4 e).1 = .recorded ↔
      check_69b9fa6a7fff_4.verbs ≠ [] ∧ e.scope check_69b9fa6a7fff_4.context = .yes ∧
      e.sameSubject check_69b9fa6a7fff_4.subject = .yes ∧
      ∀ v ∈ check_69b9fa6a7fff_4.verbs, e.measure v check_69b9fa6a7fff_4.subject = .yes) ∧
    review check_69b9fa6a7fff_4 {e with outcome := f} = ((review check_69b9fa6a7fff_4 e).1, f check_69b9fa6a7fff_4.subject) :=
  ⟨recorded_iff check_69b9fa6a7fff_4 e, outcome_independent check_69b9fa6a7fff_4 e f⟩
example : tests check_69b9fa6a7fff_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四条（节选）　市人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_0c0e9e376f6f_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_0c0e9e376f6f_4 (e : Evidence) (f : String → Fact) :
    ((review check_0c0e9e376f6f_4 e).1 = .recorded ↔
      check_0c0e9e376f6f_4.verbs ≠ [] ∧ e.scope check_0c0e9e376f6f_4.context = .yes ∧
      e.sameSubject check_0c0e9e376f6f_4.subject = .yes ∧
      ∀ v ∈ check_0c0e9e376f6f_4.verbs, e.measure v check_0c0e9e376f6f_4.subject = .yes) ∧
    review check_0c0e9e376f6f_4 {e with outcome := f} = ((review check_0c0e9e376f6f_4 e).1, f check_0c0e9e376f6f_4.subject) :=
  ⟨recorded_iff check_0c0e9e376f6f_4 e, outcome_independent check_0c0e9e376f6f_4 e f⟩
example : tests check_0c0e9e376f6f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十六条（节选）　市人民代表大会常务委员会加强信息化手段在市人民代表大会会议中的应用，提高会议的信息化水平和市人民代表大会代表履职的便利化水平。
工作措施与目标分列核对
-/
def check_0c0e9e376f6f_26 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "信息化手段在市人民代表大会会议中的应用，提高会议的信息化水平和市人民代表大会代表履职的便利化水平"⟩
theorem rule_0c0e9e376f6f_26 (e : Evidence) (f : String → Fact) :
    ((review check_0c0e9e376f6f_26 e).1 = .recorded ↔
      check_0c0e9e376f6f_26.verbs ≠ [] ∧ e.scope check_0c0e9e376f6f_26.context = .yes ∧
      e.sameSubject check_0c0e9e376f6f_26.subject = .yes ∧
      ∀ v ∈ check_0c0e9e376f6f_26.verbs, e.measure v check_0c0e9e376f6f_26.subject = .yes) ∧
    review check_0c0e9e376f6f_26 {e with outcome := f} = ((review check_0c0e9e376f6f_26 e).1, f check_0c0e9e376f6f_26.subject) :=
  ⟨recorded_iff check_0c0e9e376f6f_26 e, outcome_independent check_0c0e9e376f6f_26 e f⟩
example : tests check_0c0e9e376f6f_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第二十六条（节选）　市发展改革部门推动建立健全本市公共资源交易平台体系，实行公共资源交易目录管理，依法公开公共资源交易的规则、流程、结果、监管和信用等信息，推进公共资源交易全流程数字化、智能化，实现一表申请、一证通用、一网通办服务。
工作措施与目标分列核对
-/
def check_00d0640f5c72_26 : Rule :=
  ⟨"市发展改革部门", ["推动"], "建立健全本市公共资源交易平台体系，实行公共资源交易目录管理，依法公开公共资源交易的规则、流程、结果、监管和信用等信息，推进公共资源交易全流程数字化、智能化，实现一表申请、一证通用、一网通办服务"⟩
theorem rule_00d0640f5c72_26 (e : Evidence) (f : String → Fact) :
    ((review check_00d0640f5c72_26 e).1 = .recorded ↔
      check_00d0640f5c72_26.verbs ≠ [] ∧ e.scope check_00d0640f5c72_26.context = .yes ∧
      e.sameSubject check_00d0640f5c72_26.subject = .yes ∧
      ∀ v ∈ check_00d0640f5c72_26.verbs, e.measure v check_00d0640f5c72_26.subject = .yes) ∧
    review check_00d0640f5c72_26 {e with outcome := f} = ((review check_00d0640f5c72_26 e).1, f check_00d0640f5c72_26.subject) :=
  ⟨recorded_iff check_00d0640f5c72_26 e, outcome_independent check_00d0640f5c72_26 e f⟩
example : tests check_00d0640f5c72_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十六条（节选）　本市建立审批服务协调机制，统筹推进新产业、新业态、新模式发展中复杂的涉企审批服务项目。
工作措施与目标分列核对
-/
def check_00d0640f5c72_56 : Rule :=
  ⟨"本市", ["建立"], "审批服务协调机制，统筹推进新产业、新业态、新模式发展中复杂的涉企审批服务项目"⟩
theorem rule_00d0640f5c72_56 (e : Evidence) (f : String → Fact) :
    ((review check_00d0640f5c72_56 e).1 = .recorded ↔
      check_00d0640f5c72_56.verbs ≠ [] ∧ e.scope check_00d0640f5c72_56.context = .yes ∧
      e.sameSubject check_00d0640f5c72_56.subject = .yes ∧
      ∀ v ∈ check_00d0640f5c72_56.verbs, e.measure v check_00d0640f5c72_56.subject = .yes) ∧
    review check_00d0640f5c72_56 {e with outcome := f} = ((review check_00d0640f5c72_56 e).1, f check_00d0640f5c72_56.subject) :=
  ⟨recorded_iff check_00d0640f5c72_56 e, outcome_independent check_00d0640f5c72_56 e f⟩
example : tests check_00d0640f5c72_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十三条（节选）　市场监督管理部门建立反垄断风险预警机制，对涉嫌垄断的问题及时予以提醒，加强经营者集中合规风险提示，开展反垄断合规指导，完善合规指引。
工作措施与目标分列核对
-/
def check_00d0640f5c72_63 : Rule :=
  ⟨"市场监督管理部门", ["建立"], "反垄断风险预警机制，对涉嫌垄断的问题及时予以提醒，加强经营者集中合规风险提示，开展反垄断合规指导，完善合规指引"⟩
theorem rule_00d0640f5c72_63 (e : Evidence) (f : String → Fact) :
    ((review check_00d0640f5c72_63 e).1 = .recorded ↔
      check_00d0640f5c72_63.verbs ≠ [] ∧ e.scope check_00d0640f5c72_63.context = .yes ∧
      e.sameSubject check_00d0640f5c72_63.subject = .yes ∧
      ∀ v ∈ check_00d0640f5c72_63.verbs, e.measure v check_00d0640f5c72_63.subject = .yes) ∧
    review check_00d0640f5c72_63 {e with outcome := f} = ((review check_00d0640f5c72_63 e).1, f check_00d0640f5c72_63.subject) :=
  ⟨recorded_iff check_00d0640f5c72_63 e, outcome_independent check_00d0640f5c72_63 e f⟩
example : tests check_00d0640f5c72_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第八条（节选）　街道办事处、乡镇人民政府加强对本辖区内住房租赁的日常监督管理，指导居民委员会、村民委员会、村集体经济组织做好住房租赁相关工作。
工作措施与目标分列核对
-/
def check_22d355d9b812_8 : Rule :=
  ⟨"街道办事处、乡镇人民政府", ["加强"], "对本辖区内住房租赁的日常监督管理，指导居民委员会、村民委员会、村集体经济组织做好住房租赁相关工作"⟩
theorem rule_22d355d9b812_8 (e : Evidence) (f : String → Fact) :
    ((review check_22d355d9b812_8 e).1 = .recorded ↔
      check_22d355d9b812_8.verbs ≠ [] ∧ e.scope check_22d355d9b812_8.context = .yes ∧
      e.sameSubject check_22d355d9b812_8.subject = .yes ∧
      ∀ v ∈ check_22d355d9b812_8.verbs, e.measure v check_22d355d9b812_8.subject = .yes) ∧
    review check_22d355d9b812_8 {e with outcome := f} = ((review check_22d355d9b812_8 e).1, f check_22d355d9b812_8.subject) :=
  ⟨recorded_iff check_22d355d9b812_8 e, outcome_independent check_22d355d9b812_8 e f⟩
example : tests check_22d355d9b812_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十二条（节选）　鼓励中小企业按照市场需求，推进技术、产品、工艺、管理模式、商业模式等创新，支持中小企业成长为专精特新、高新技术企业。
工作措施与目标分列核对
-/
def check_6c2c6488da41_32 : Rule :=
  ⟨"", ["鼓励"], "中小企业按照市场需求，推进技术、产品、工艺、管理模式、商业模式等创新，支持中小企业成长为专精特新、高新技术企业"⟩
theorem rule_6c2c6488da41_32 (e : Evidence) (f : String → Fact) :
    ((review check_6c2c6488da41_32 e).1 = .recorded ↔
      check_6c2c6488da41_32.verbs ≠ [] ∧ e.scope check_6c2c6488da41_32.context = .yes ∧
      e.sameSubject check_6c2c6488da41_32.subject = .yes ∧
      ∀ v ∈ check_6c2c6488da41_32.verbs, e.measure v check_6c2c6488da41_32.subject = .yes) ∧
    review check_6c2c6488da41_32 {e with outcome := f} = ((review check_6c2c6488da41_32 e).1, f check_6c2c6488da41_32.subject) :=
  ⟨recorded_iff check_6c2c6488da41_32 e, outcome_independent check_6c2c6488da41_32 e f⟩
example : tests check_6c2c6488da41_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十二条（节选）　鼓励金融机构支持私营个体经济发展，提供相应的服务。
工作措施与目标分列核对
-/
def check_30c186e41709_12 : Rule :=
  ⟨"", ["鼓励"], "金融机构支持私营个体经济发展，提供相应的服务"⟩
theorem rule_30c186e41709_12 (e : Evidence) (f : String → Fact) :
    ((review check_30c186e41709_12 e).1 = .recorded ↔
      check_30c186e41709_12.verbs ≠ [] ∧ e.scope check_30c186e41709_12.context = .yes ∧
      e.sameSubject check_30c186e41709_12.subject = .yes ∧
      ∀ v ∈ check_30c186e41709_12.verbs, e.measure v check_30c186e41709_12.subject = .yes) ∧
    review check_30c186e41709_12 {e with outcome := f} = ((review check_30c186e41709_12 e).1, f check_30c186e41709_12.subject) :=
  ⟨recorded_iff check_30c186e41709_12 e, outcome_independent check_30c186e41709_12 e f⟩
example : tests check_30c186e41709_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十九条（节选）　鼓励和扶持私营企业、个体工商户继承和发展具有北京特色的传统产品和服务，开发、培育名牌产品，争创驰名商标。
两项措施逐项核对
-/
def check_30c186e41709_19 : Rule :=
  ⟨"", ["鼓励", "扶持"], "私营企业、个体工商户继承和发展具有北京特色的传统产品和服务，开发、培育名牌产品，争创驰名商标"⟩
theorem rule_30c186e41709_19 (e : Evidence) (f : String → Fact) :
    ((review check_30c186e41709_19 e).1 = .recorded ↔
      check_30c186e41709_19.verbs ≠ [] ∧ e.scope check_30c186e41709_19.context = .yes ∧
      e.sameSubject check_30c186e41709_19.subject = .yes ∧
      ∀ v ∈ check_30c186e41709_19.verbs, e.measure v check_30c186e41709_19.subject = .yes) ∧
    review check_30c186e41709_19 {e with outcome := f} = ((review check_30c186e41709_19 e).1, f check_30c186e41709_19.subject) :=
  ⟨recorded_iff check_30c186e41709_19 e, outcome_independent check_30c186e41709_19 e f⟩
example : tests check_30c186e41709_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十一条（节选）　本市鼓励企业加大对科学技术研究开发和科技成果转化的经费投入，支持有条件的企业承接转化重大创新项目、承接转化科技成果形成重点新产品、参与产业关键共性技术研究开发、参与国家重大科研基础设施建设、参与国际国内标准的研究与制定，促进科技成果转化。
工作措施与目标分列核对
-/
def check_832c2986d018_21 : Rule :=
  ⟨"本市", ["鼓励"], "企业加大对科学技术研究开发和科技成果转化的经费投入，支持有条件的企业承接转化重大创新项目、承接转化科技成果形成重点新产品、参与产业关键共性技术研究开发、参与国家重大科研基础设施建设、参与国际国内标准的研究与制定，促进科技成果转化"⟩
theorem rule_832c2986d018_21 (e : Evidence) (f : String → Fact) :
    ((review check_832c2986d018_21 e).1 = .recorded ↔
      check_832c2986d018_21.verbs ≠ [] ∧ e.scope check_832c2986d018_21.context = .yes ∧
      e.sameSubject check_832c2986d018_21.subject = .yes ∧
      ∀ v ∈ check_832c2986d018_21.verbs, e.measure v check_832c2986d018_21.subject = .yes) ∧
    review check_832c2986d018_21 {e with outcome := f} = ((review check_832c2986d018_21 e).1, f check_832c2986d018_21.subject) :=
  ⟨recorded_iff check_832c2986d018_21 e, outcome_independent check_832c2986d018_21 e f⟩
example : tests check_832c2986d018_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第四条（节选）　本市各级人民政府依法保障公民参加全民健身活动的权利，支持公民和全社会开展全民健身活动，并提供基本公共服务。
工作措施与目标分列核对
-/
def check_a0ef8dd9b933_4 : Rule :=
  ⟨"本市各级人民政府依法", ["保障"], "公民参加全民健身活动的权利，支持公民和全社会开展全民健身活动，并提供基本公共服务"⟩
theorem rule_a0ef8dd9b933_4 (e : Evidence) (f : String → Fact) :
    ((review check_a0ef8dd9b933_4 e).1 = .recorded ↔
      check_a0ef8dd9b933_4.verbs ≠ [] ∧ e.scope check_a0ef8dd9b933_4.context = .yes ∧
      e.sameSubject check_a0ef8dd9b933_4.subject = .yes ∧
      ∀ v ∈ check_a0ef8dd9b933_4.verbs, e.measure v check_a0ef8dd9b933_4.subject = .yes) ∧
    review check_a0ef8dd9b933_4 {e with outcome := f} = ((review check_a0ef8dd9b933_4 e).1, f check_a0ef8dd9b933_4.subject) :=
  ⟨recorded_iff check_a0ef8dd9b933_4 e, outcome_independent check_a0ef8dd9b933_4 e f⟩
example : tests check_a0ef8dd9b933_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第二十条（节选）　本市推动图书馆、博物馆、文化馆、科技馆等公共文化设施管理单位建立完善法人治理结构，吸收有关方面代表、专业人士和公众参与管理。
工作措施与目标分列核对
-/
def check_70b7445c1a91_20 : Rule :=
  ⟨"本市", ["推动"], "图书馆、博物馆、文化馆、科技馆等公共文化设施管理单位建立完善法人治理结构，吸收有关方面代表、专业人士和公众参与管理"⟩
theorem rule_70b7445c1a91_20 (e : Evidence) (f : String → Fact) :
    ((review check_70b7445c1a91_20 e).1 = .recorded ↔
      check_70b7445c1a91_20.verbs ≠ [] ∧ e.scope check_70b7445c1a91_20.context = .yes ∧
      e.sameSubject check_70b7445c1a91_20.subject = .yes ∧
      ∀ v ∈ check_70b7445c1a91_20.verbs, e.measure v check_70b7445c1a91_20.subject = .yes) ∧
    review check_70b7445c1a91_20 {e with outcome := f} = ((review check_70b7445c1a91_20 e).1, f check_70b7445c1a91_20.subject) :=
  ⟨recorded_iff check_70b7445c1a91_20 e, outcome_independent check_70b7445c1a91_20 e f⟩
example : tests check_70b7445c1a91_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十五条（节选）　鼓励通过个性化签约，为失能和高龄老年人增加服务频次、拓展服务内容。
工作措施与目标分列核对
-/
def check_a5d1e412c3da_45 : Rule :=
  ⟨"", ["鼓励"], "通过个性化签约，为失能和高龄老年人增加服务频次、拓展服务内容"⟩
theorem rule_a5d1e412c3da_45 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_45 e).1 = .recorded ↔
      check_a5d1e412c3da_45.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_45.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_45.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_45.verbs, e.measure v check_a5d1e412c3da_45.subject = .yes) ∧
    review check_a5d1e412c3da_45 {e with outcome := f} = ((review check_a5d1e412c3da_45 e).1, f check_a5d1e412c3da_45.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_45 e, outcome_independent check_a5d1e412c3da_45 e f⟩
example : tests check_a5d1e412c3da_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十八条（节选）　本市发展智慧养老、康复辅助产业，支持开发智慧养老服务信息系统和适合老年人需求的康复辅助器具、智能家居、智慧健康、照护机器人等产品。
工作措施与目标分列核对
-/
def check_a5d1e412c3da_58 : Rule :=
  ⟨"本市", ["发展"], "智慧养老、康复辅助产业，支持开发智慧养老服务信息系统和适合老年人需求的康复辅助器具、智能家居、智慧健康、照护机器人等产品"⟩
theorem rule_a5d1e412c3da_58 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_58 e).1 = .recorded ↔
      check_a5d1e412c3da_58.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_58.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_58.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_58.verbs, e.measure v check_a5d1e412c3da_58.subject = .yes) ∧
    review check_a5d1e412c3da_58 {e with outcome := f} = ((review check_a5d1e412c3da_58 e).1, f check_a5d1e412c3da_58.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_58 e, outcome_independent check_a5d1e412c3da_58 e f⟩
example : tests check_a5d1e412c3da_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十九条（节选）　本市推动养老金融发展，支持在京金融机构开发涉老金融产品，提供养老财务规划、资金管理、风险保障等服务，开发适合居家、社区、机构等多样化护理需求的护理保险等产品。
工作措施与目标分列核对
-/
def check_a5d1e412c3da_59 : Rule :=
  ⟨"本市", ["推动"], "养老金融发展，支持在京金融机构开发涉老金融产品，提供养老财务规划、资金管理、风险保障等服务，开发适合居家、社区、机构等多样化护理需求的护理保险等产品"⟩
theorem rule_a5d1e412c3da_59 (e : Evidence) (f : String → Fact) :
    ((review check_a5d1e412c3da_59 e).1 = .recorded ↔
      check_a5d1e412c3da_59.verbs ≠ [] ∧ e.scope check_a5d1e412c3da_59.context = .yes ∧
      e.sameSubject check_a5d1e412c3da_59.subject = .yes ∧
      ∀ v ∈ check_a5d1e412c3da_59.verbs, e.measure v check_a5d1e412c3da_59.subject = .yes) ∧
    review check_a5d1e412c3da_59 {e with outcome := f} = ((review check_a5d1e412c3da_59 e).1, f check_a5d1e412c3da_59.subject) :=
  ⟨recorded_iff check_a5d1e412c3da_59 e, outcome_independent check_a5d1e412c3da_59 e f⟩
example : tests check_a5d1e412c3da_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第八条（节选）　本市推动京津冀司法鉴定工作协同发展，逐步健全司法鉴定行业在标准规范、准入培训、学术研究和数据共享等方面与其他省、市的交流合作机制。
工作措施与目标分列核对
-/
def check_366595abd7c7_8 : Rule :=
  ⟨"本市", ["推动"], "京津冀司法鉴定工作协同发展，逐步健全司法鉴定行业在标准规范、准入培训、学术研究和数据共享等方面与其他省、市的交流合作机制"⟩
theorem rule_366595abd7c7_8 (e : Evidence) (f : String → Fact) :
    ((review check_366595abd7c7_8 e).1 = .recorded ↔
      check_366595abd7c7_8.verbs ≠ [] ∧ e.scope check_366595abd7c7_8.context = .yes ∧
      e.sameSubject check_366595abd7c7_8.subject = .yes ∧
      ∀ v ∈ check_366595abd7c7_8.verbs, e.measure v check_366595abd7c7_8.subject = .yes) ∧
    review check_366595abd7c7_8 {e with outcome := f} = ((review check_366595abd7c7_8 e).1, f check_366595abd7c7_8.subject) :=
  ⟨recorded_iff check_366595abd7c7_8 e, outcome_independent check_366595abd7c7_8 e f⟩
example : tests check_366595abd7c7_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十八条（节选）　常务委员会依法开展规范性文件备案审查，坚持有件必备、有备必审、有错必纠，维护国家法治统一。
工作措施与目标分列核对
-/
def check_40a96db71e92_48 : Rule :=
  ⟨"常务委员会依法", ["开展"], "规范性文件备案审查，坚持有件必备、有备必审、有错必纠，维护国家法治统一"⟩
theorem rule_40a96db71e92_48 (e : Evidence) (f : String → Fact) :
    ((review check_40a96db71e92_48 e).1 = .recorded ↔
      check_40a96db71e92_48.verbs ≠ [] ∧ e.scope check_40a96db71e92_48.context = .yes ∧
      e.sameSubject check_40a96db71e92_48.subject = .yes ∧
      ∀ v ∈ check_40a96db71e92_48.verbs, e.measure v check_40a96db71e92_48.subject = .yes) ∧
    review check_40a96db71e92_48 {e with outcome := f} = ((review check_40a96db71e92_48 e).1, f check_40a96db71e92_48.subject) :=
  ⟨recorded_iff check_40a96db71e92_48 e, outcome_independent check_40a96db71e92_48 e f⟩
example : tests check_40a96db71e92_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第五十条（节选）　常务委员会逐步推进对本级人民政府工作部门制定的规范性文件的备案审查工作。
工作措施与目标分列核对
-/
def check_40a96db71e92_50 : Rule :=
  ⟨"常务委员会逐步", ["推进"], "对本级人民政府工作部门制定的规范性文件的备案审查工作"⟩
theorem rule_40a96db71e92_50 (e : Evidence) (f : String → Fact) :
    ((review check_40a96db71e92_50 e).1 = .recorded ↔
      check_40a96db71e92_50.verbs ≠ [] ∧ e.scope check_40a96db71e92_50.context = .yes ∧
      e.sameSubject check_40a96db71e92_50.subject = .yes ∧
      ∀ v ∈ check_40a96db71e92_50.verbs, e.measure v check_40a96db71e92_50.subject = .yes) ∧
    review check_40a96db71e92_50 {e with outcome := f} = ((review check_40a96db71e92_50 e).1, f check_40a96db71e92_50.subject) :=
  ⟨recorded_iff check_40a96db71e92_50 e, outcome_independent check_40a96db71e92_50 e f⟩
example : tests check_40a96db71e92_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第十条（节选）　本市各级人民代表大会常务委员会逐步推进对本级人民政府工作部门制定的规范性文件的备案审查工作。
工作措施与目标分列核对
-/
def check_7b82e8237dfb_10 : Rule :=
  ⟨"本市各级人民代表大会常务委员会逐步", ["推进"], "对本级人民政府工作部门制定的规范性文件的备案审查工作"⟩
theorem rule_7b82e8237dfb_10 (e : Evidence) (f : String → Fact) :
    ((review check_7b82e8237dfb_10 e).1 = .recorded ↔
      check_7b82e8237dfb_10.verbs ≠ [] ∧ e.scope check_7b82e8237dfb_10.context = .yes ∧
      e.sameSubject check_7b82e8237dfb_10.subject = .yes ∧
      ∀ v ∈ check_7b82e8237dfb_10.verbs, e.measure v check_7b82e8237dfb_10.subject = .yes) ∧
    review check_7b82e8237dfb_10 {e with outcome := f} = ((review check_7b82e8237dfb_10 e).1, f check_7b82e8237dfb_10.subject) :=
  ⟨recorded_iff check_7b82e8237dfb_10 e, outcome_independent check_7b82e8237dfb_10 e f⟩
example : tests check_7b82e8237dfb_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第九条（节选）　市政府外事、教育等部门引导和支持高等院校等为热线提供外语翻译志愿服务，会同有关部门和热线工作机构为志愿服务活动提供必要的设施、资金和其他便利条件。
两项措施逐项核对
-/
def check_e7e0c051a5c6_9 : Rule :=
  ⟨"市政府外事、教育等部门", ["引导", "支持"], "高等院校等为热线提供外语翻译志愿服务，会同有关部门和热线工作机构为志愿服务活动提供必要的设施、资金和其他便利条件"⟩
theorem rule_e7e0c051a5c6_9 (e : Evidence) (f : String → Fact) :
    ((review check_e7e0c051a5c6_9 e).1 = .recorded ↔
      check_e7e0c051a5c6_9.verbs ≠ [] ∧ e.scope check_e7e0c051a5c6_9.context = .yes ∧
      e.sameSubject check_e7e0c051a5c6_9.subject = .yes ∧
      ∀ v ∈ check_e7e0c051a5c6_9.verbs, e.measure v check_e7e0c051a5c6_9.subject = .yes) ∧
    review check_e7e0c051a5c6_9 {e with outcome := f} = ((review check_e7e0c051a5c6_9 e).1, f check_e7e0c051a5c6_9.subject) :=
  ⟨recorded_iff check_e7e0c051a5c6_9 e, outcome_independent check_e7e0c051a5c6_9 e f⟩
example : tests check_e7e0c051a5c6_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第二十五条（节选）　市政府外事部门建立专家顾问团，为国际交往语言环境建设及其相关工作提供咨询、指导。
工作措施与目标分列核对
-/
def check_e7e0c051a5c6_25 : Rule :=
  ⟨"市政府外事部门", ["建立"], "专家顾问团，为国际交往语言环境建设及其相关工作提供咨询、指导"⟩
theorem rule_e7e0c051a5c6_25 (e : Evidence) (f : String → Fact) :
    ((review check_e7e0c051a5c6_25 e).1 = .recorded ↔
      check_e7e0c051a5c6_25.verbs ≠ [] ∧ e.scope check_e7e0c051a5c6_25.context = .yes ∧
      e.sameSubject check_e7e0c051a5c6_25.subject = .yes ∧
      ∀ v ∈ check_e7e0c051a5c6_25.verbs, e.measure v check_e7e0c051a5c6_25.subject = .yes) ∧
    review check_e7e0c051a5c6_25 {e with outcome := f} = ((review check_e7e0c051a5c6_25 e).1, f check_e7e0c051a5c6_25.subject) :=
  ⟨recorded_iff check_e7e0c051a5c6_25 e, outcome_independent check_e7e0c051a5c6_25 e f⟩
example : tests check_e7e0c051a5c6_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第六条（节选）　本市推动建立与其他省、自治区和直辖市的金融监管协作机制和金融风险协同处置机制，强化信息共享和执法联动，促进区域金融协同发展，维护区域金融稳定。
工作措施与目标分列核对
-/
def check_29dd9e4fd8af_6 : Rule :=
  ⟨"本市", ["推动"], "建立与其他省、自治区和直辖市的金融监管协作机制和金融风险协同处置机制，强化信息共享和执法联动，促进区域金融协同发展，维护区域金融稳定"⟩
theorem rule_29dd9e4fd8af_6 (e : Evidence) (f : String → Fact) :
    ((review check_29dd9e4fd8af_6 e).1 = .recorded ↔
      check_29dd9e4fd8af_6.verbs ≠ [] ∧ e.scope check_29dd9e4fd8af_6.context = .yes ∧
      e.sameSubject check_29dd9e4fd8af_6.subject = .yes ∧
      ∀ v ∈ check_29dd9e4fd8af_6.verbs, e.measure v check_29dd9e4fd8af_6.subject = .yes) ∧
    review check_29dd9e4fd8af_6 {e with outcome := f} = ((review check_29dd9e4fd8af_6 e).1, f check_29dd9e4fd8af_6.subject) :=
  ⟨recorded_iff check_29dd9e4fd8af_6 e, outcome_independent check_29dd9e4fd8af_6 e f⟩
example : tests check_29dd9e4fd8af_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十七条（节选）　本市支持商事调解组织开展涉外商事调解，鼓励国际商事调解组织设立办事机构。
工作措施与目标分列核对
-/
def check_2139762f0f55_27 : Rule :=
  ⟨"本市", ["支持"], "商事调解组织开展涉外商事调解，鼓励国际商事调解组织设立办事机构"⟩
theorem rule_2139762f0f55_27 (e : Evidence) (f : String → Fact) :
    ((review check_2139762f0f55_27 e).1 = .recorded ↔
      check_2139762f0f55_27.verbs ≠ [] ∧ e.scope check_2139762f0f55_27.context = .yes ∧
      e.sameSubject check_2139762f0f55_27.subject = .yes ∧
      ∀ v ∈ check_2139762f0f55_27.verbs, e.measure v check_2139762f0f55_27.subject = .yes) ∧
    review check_2139762f0f55_27 {e with outcome := f} = ((review check_2139762f0f55_27 e).1, f check_2139762f0f55_27.subject) :=
  ⟨recorded_iff check_2139762f0f55_27 e, outcome_independent check_2139762f0f55_27 e f⟩
example : tests check_2139762f0f55_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十二条（节选）　本市优化道路设置和管理，减少机动车怠速和低速行驶造成的污染。
工作措施与目标分列核对
-/
def check_070b03337fb1_62 : Rule :=
  ⟨"本市", ["优化"], "道路设置和管理，减少机动车怠速和低速行驶造成的污染"⟩
theorem rule_070b03337fb1_62 (e : Evidence) (f : String → Fact) :
    ((review check_070b03337fb1_62 e).1 = .recorded ↔
      check_070b03337fb1_62.verbs ≠ [] ∧ e.scope check_070b03337fb1_62.context = .yes ∧
      e.sameSubject check_070b03337fb1_62.subject = .yes ∧
      ∀ v ∈ check_070b03337fb1_62.verbs, e.measure v check_070b03337fb1_62.subject = .yes) ∧
    review check_070b03337fb1_62 {e with outcome := f} = ((review check_070b03337fb1_62 e).1, f check_070b03337fb1_62.subject) :=
  ⟨recorded_iff check_070b03337fb1_62 e, outcome_independent check_070b03337fb1_62 e f⟩
example : tests check_070b03337fb1_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十六条（节选）　本市加快老旧公交、邮政、环卫、出租等车辆淘汰，鼓励发展小排量、低能耗和新能源车与清洁能源车，加快新能源车与清洁能源车的配套设施建设。
工作措施与目标分列核对
-/
def check_070b03337fb1_76 : Rule :=
  ⟨"本市", ["加快"], "老旧公交、邮政、环卫、出租等车辆淘汰，鼓励发展小排量、低能耗和新能源车与清洁能源车，加快新能源车与清洁能源车的配套设施建设"⟩
theorem rule_070b03337fb1_76 (e : Evidence) (f : String → Fact) :
    ((review check_070b03337fb1_76 e).1 = .recorded ↔
      check_070b03337fb1_76.verbs ≠ [] ∧ e.scope check_070b03337fb1_76.context = .yes ∧
      e.sameSubject check_070b03337fb1_76.subject = .yes ∧
      ∀ v ∈ check_070b03337fb1_76.verbs, e.measure v check_070b03337fb1_76.subject = .yes) ∧
    review check_070b03337fb1_76 {e with outcome := f} = ((review check_070b03337fb1_76 e).1, f check_070b03337fb1_76.subject) :=
  ⟨recorded_iff check_070b03337fb1_76 e, outcome_independent check_070b03337fb1_76 e f⟩
example : tests check_070b03337fb1_76 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第四条（节选）　本市积极发展以社区为依托，多种形式，面向全体学龄前儿童的学前教育。
工作措施与目标分列核对
-/
def check_6d5ae69b36cc_4 : Rule :=
  ⟨"本市积极", ["发展"], "以社区为依托，多种形式，面向全体学龄前儿童的学前教育"⟩
theorem rule_6d5ae69b36cc_4 (e : Evidence) (f : String → Fact) :
    ((review check_6d5ae69b36cc_4 e).1 = .recorded ↔
      check_6d5ae69b36cc_4.verbs ≠ [] ∧ e.scope check_6d5ae69b36cc_4.context = .yes ∧
      e.sameSubject check_6d5ae69b36cc_4.subject = .yes ∧
      ∀ v ∈ check_6d5ae69b36cc_4.verbs, e.measure v check_6d5ae69b36cc_4.subject = .yes) ∧
    review check_6d5ae69b36cc_4 {e with outcome := f} = ((review check_6d5ae69b36cc_4 e).1, f check_6d5ae69b36cc_4.subject) :=
  ⟨recorded_iff check_6d5ae69b36cc_4 e, outcome_independent check_6d5ae69b36cc_4 e f⟩
example : tests check_6d5ae69b36cc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第六条（节选）　本市采取措施鼓励社会组织和公民依法举办学前教育机构。
工作措施与目标分列核对
-/
def check_6d5ae69b36cc_6 : Rule :=
  ⟨"本市", ["采取"], "措施鼓励社会组织和公民依法举办学前教育机构"⟩
theorem rule_6d5ae69b36cc_6 (e : Evidence) (f : String → Fact) :
    ((review check_6d5ae69b36cc_6 e).1 = .recorded ↔
      check_6d5ae69b36cc_6.verbs ≠ [] ∧ e.scope check_6d5ae69b36cc_6.context = .yes ∧
      e.sameSubject check_6d5ae69b36cc_6.subject = .yes ∧
      ∀ v ∈ check_6d5ae69b36cc_6.verbs, e.measure v check_6d5ae69b36cc_6.subject = .yes) ∧
    review check_6d5ae69b36cc_6 {e with outcome := f} = ((review check_6d5ae69b36cc_6 e).1, f check_6d5ae69b36cc_6.subject) :=
  ⟨recorded_iff check_6d5ae69b36cc_6 e, outcome_independent check_6d5ae69b36cc_6 e f⟩
example : tests check_6d5ae69b36cc_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十八条（节选）　本市各级人民政府及其有关部门依法维护学校周边秩序，为学校提供安全保障，保护学生、教师和学校的合法权益。
工作措施与目标分列核对
-/
def check_92bcc0147d61_28 : Rule :=
  ⟨"本市各级人民政府及其有关部门依法", ["维护"], "学校周边秩序，为学校提供安全保障，保护学生、教师和学校的合法权益"⟩
theorem rule_92bcc0147d61_28 (e : Evidence) (f : String → Fact) :
    ((review check_92bcc0147d61_28 e).1 = .recorded ↔
      check_92bcc0147d61_28.verbs ≠ [] ∧ e.scope check_92bcc0147d61_28.context = .yes ∧
      e.sameSubject check_92bcc0147d61_28.subject = .yes ∧
      ∀ v ∈ check_92bcc0147d61_28.verbs, e.measure v check_92bcc0147d61_28.subject = .yes) ∧
    review check_92bcc0147d61_28 {e with outcome := f} = ((review check_92bcc0147d61_28 e).1, f check_92bcc0147d61_28.subject) :=
  ⟨recorded_iff check_92bcc0147d61_28 e, outcome_independent check_92bcc0147d61_28 e f⟩
example : tests check_92bcc0147d61_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十七条（节选）　市和区、县人民政府组织城市地区教师到农村地区支援义务教育工作，鼓励和支持高等学校毕业生到农村学校和城镇地区薄弱学校从事义务教育工作。
工作措施与目标分列核对
-/
def check_92bcc0147d61_37 : Rule :=
  ⟨"市和区、县人民政府", ["组织"], "城市地区教师到农村地区支援义务教育工作，鼓励和支持高等学校毕业生到农村学校和城镇地区薄弱学校从事义务教育工作"⟩
theorem rule_92bcc0147d61_37 (e : Evidence) (f : String → Fact) :
    ((review check_92bcc0147d61_37 e).1 = .recorded ↔
      check_92bcc0147d61_37.verbs ≠ [] ∧ e.scope check_92bcc0147d61_37.context = .yes ∧
      e.sameSubject check_92bcc0147d61_37.subject = .yes ∧
      ∀ v ∈ check_92bcc0147d61_37.verbs, e.measure v check_92bcc0147d61_37.subject = .yes) ∧
    review check_92bcc0147d61_37 {e with outcome := f} = ((review check_92bcc0147d61_37 e).1, f check_92bcc0147d61_37.subject) :=
  ⟨recorded_iff check_92bcc0147d61_37 e, outcome_independent check_92bcc0147d61_37 e f⟩
example : tests check_92bcc0147d61_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十八条（节选）　本市逐步实行农业新品种、新技术、新成果的有偿转让。
工作措施与目标分列核对
-/
def check_d0c79d6bb059_18 : Rule :=
  ⟨"本市逐步", ["实行"], "农业新品种、新技术、新成果的有偿转让"⟩
theorem rule_d0c79d6bb059_18 (e : Evidence) (f : String → Fact) :
    ((review check_d0c79d6bb059_18 e).1 = .recorded ↔
      check_d0c79d6bb059_18.verbs ≠ [] ∧ e.scope check_d0c79d6bb059_18.context = .yes ∧
      e.sameSubject check_d0c79d6bb059_18.subject = .yes ∧
      ∀ v ∈ check_d0c79d6bb059_18.verbs, e.measure v check_d0c79d6bb059_18.subject = .yes) ∧
    review check_d0c79d6bb059_18 {e with outcome := f} = ((review check_d0c79d6bb059_18 e).1, f check_d0c79d6bb059_18.subject) :=
  ⟨recorded_iff check_d0c79d6bb059_18 e, outcome_independent check_d0c79d6bb059_18 e f⟩
example : tests check_d0c79d6bb059_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三条（节选）　本市采取必要措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视。
工作措施与目标分列核对
-/
def check_608c67bfe4b5_3 : Rule :=
  ⟨"本市", ["采取"], "必要措施，逐步完善保障妇女权益的各项制度，消除对妇女一切形式的歧视"⟩
theorem rule_608c67bfe4b5_3 (e : Evidence) (f : String → Fact) :
    ((review check_608c67bfe4b5_3 e).1 = .recorded ↔
      check_608c67bfe4b5_3.verbs ≠ [] ∧ e.scope check_608c67bfe4b5_3.context = .yes ∧
      e.sameSubject check_608c67bfe4b5_3.subject = .yes ∧
      ∀ v ∈ check_608c67bfe4b5_3.verbs, e.measure v check_608c67bfe4b5_3.subject = .yes) ∧
    review check_608c67bfe4b5_3 {e with outcome := f} = ((review check_608c67bfe4b5_3 e).1, f check_608c67bfe4b5_3.subject) :=
  ⟨recorded_iff check_608c67bfe4b5_3 e, outcome_independent check_608c67bfe4b5_3 e f⟩
example : tests check_608c67bfe4b5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二条（节选）　本市各级工会组织代表职工的利益，依法维护职工的合法权益。
工作措施与目标分列核对
-/
def check_b6dee3f2f244_2 : Rule :=
  ⟨"本市各级工会", ["组织"], "代表职工的利益，依法维护职工的合法权益"⟩
theorem rule_b6dee3f2f244_2 (e : Evidence) (f : String → Fact) :
    ((review check_b6dee3f2f244_2 e).1 = .recorded ↔
      check_b6dee3f2f244_2.verbs ≠ [] ∧ e.scope check_b6dee3f2f244_2.context = .yes ∧
      e.sameSubject check_b6dee3f2f244_2.subject = .yes ∧
      ∀ v ∈ check_b6dee3f2f244_2.verbs, e.measure v check_b6dee3f2f244_2.subject = .yes) ∧
    review check_b6dee3f2f244_2 {e with outcome := f} = ((review check_b6dee3f2f244_2 e).1, f check_b6dee3f2f244_2.subject) :=
  ⟨recorded_iff check_b6dee3f2f244_2 e, outcome_independent check_b6dee3f2f244_2 e f⟩
example : tests check_b6dee3f2f244_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第八条（节选）　本市推动产业工人队伍建设改革，将产业工人队伍建设纳入国民经济和社会发展规划，适应北京城市战略定位和现代化产业体系发展，提高产业工人队伍整体素质，造就一支符合首都高质量发展需要的有理想守信念、懂技术会创新、敢担当讲奉献的产业工人队伍。
工作措施与目标分列核对
-/
def check_b6dee3f2f244_8 : Rule :=
  ⟨"本市", ["推动"], "产业工人队伍建设改革，将产业工人队伍建设纳入国民经济和社会发展规划，适应北京城市战略定位和现代化产业体系发展，提高产业工人队伍整体素质，造就一支符合首都高质量发展需要的有理想守信念、懂技术会创新、敢担当讲奉献的产业工人队伍"⟩
theorem rule_b6dee3f2f244_8 (e : Evidence) (f : String → Fact) :
    ((review check_b6dee3f2f244_8 e).1 = .recorded ↔
      check_b6dee3f2f244_8.verbs ≠ [] ∧ e.scope check_b6dee3f2f244_8.context = .yes ∧
      e.sameSubject check_b6dee3f2f244_8.subject = .yes ∧
      ∀ v ∈ check_b6dee3f2f244_8.verbs, e.measure v check_b6dee3f2f244_8.subject = .yes) ∧
    review check_b6dee3f2f244_8 {e with outcome := f} = ((review check_b6dee3f2f244_8 e).1, f check_b6dee3f2f244_8.subject) :=
  ⟨recorded_iff check_b6dee3f2f244_8 e, outcome_independent check_b6dee3f2f244_8 e f⟩
example : tests check_b6dee3f2f244_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十一条（节选）　市、区总工会推动劳动争议调解联动机制建设，依法设立劳动争议调解组织开展劳动争议调解工作。
工作措施与目标分列核对
-/
def check_b6dee3f2f244_31 : Rule :=
  ⟨"市、区总工会", ["推动"], "劳动争议调解联动机制建设，依法设立劳动争议调解组织开展劳动争议调解工作"⟩
theorem rule_b6dee3f2f244_31 (e : Evidence) (f : String → Fact) :
    ((review check_b6dee3f2f244_31 e).1 = .recorded ↔
      check_b6dee3f2f244_31.verbs ≠ [] ∧ e.scope check_b6dee3f2f244_31.context = .yes ∧
      e.sameSubject check_b6dee3f2f244_31.subject = .yes ∧
      ∀ v ∈ check_b6dee3f2f244_31.verbs, e.measure v check_b6dee3f2f244_31.subject = .yes) ∧
    review check_b6dee3f2f244_31 {e with outcome := f} = ((review check_b6dee3f2f244_31 e).1, f check_b6dee3f2f244_31.subject) :=
  ⟨recorded_iff check_b6dee3f2f244_31 e, outcome_independent check_b6dee3f2f244_31 e f⟩
example : tests check_b6dee3f2f244_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第五条（节选）　本市实行城乡统筹、全域覆盖的林长制，设立市、区、乡镇（街道）、村（社区）四级林长，建立健全调度、巡查、部门协作、督查等制度。
工作措施与目标分列核对
-/
def check_663cc1b16af1_5 : Rule :=
  ⟨"本市", ["实行"], "城乡统筹、全域覆盖的林长制，设立市、区、乡镇（街道）、村（社区）四级林长，建立健全调度、巡查、部门协作、督查等制度"⟩
theorem rule_663cc1b16af1_5 (e : Evidence) (f : String → Fact) :
    ((review check_663cc1b16af1_5 e).1 = .recorded ↔
      check_663cc1b16af1_5.verbs ≠ [] ∧ e.scope check_663cc1b16af1_5.context = .yes ∧
      e.sameSubject check_663cc1b16af1_5.subject = .yes ∧
      ∀ v ∈ check_663cc1b16af1_5.verbs, e.measure v check_663cc1b16af1_5.subject = .yes) ∧
    review check_663cc1b16af1_5 {e with outcome := f} = ((review check_663cc1b16af1_5 e).1, f check_663cc1b16af1_5.subject) :=
  ⟨recorded_iff check_663cc1b16af1_5 e, outcome_independent check_663cc1b16af1_5 e f⟩
example : tests check_663cc1b16af1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三条（节选）　本市推进残疾人社会保障体系和服务体系建设，对残疾人给予特别扶助，减轻或者消除残疾影响和外界障碍，保障残疾人权利的实现，提升为残疾人服务的水平。
工作措施与目标分列核对
-/
def check_d4c0b22ca88a_3 : Rule :=
  ⟨"本市", ["推进"], "残疾人社会保障体系和服务体系建设，对残疾人给予特别扶助，减轻或者消除残疾影响和外界障碍，保障残疾人权利的实现，提升为残疾人服务的水平"⟩
theorem rule_d4c0b22ca88a_3 (e : Evidence) (f : String → Fact) :
    ((review check_d4c0b22ca88a_3 e).1 = .recorded ↔
      check_d4c0b22ca88a_3.verbs ≠ [] ∧ e.scope check_d4c0b22ca88a_3.context = .yes ∧
      e.sameSubject check_d4c0b22ca88a_3.subject = .yes ∧
      ∀ v ∈ check_d4c0b22ca88a_3.verbs, e.measure v check_d4c0b22ca88a_3.subject = .yes) ∧
    review check_d4c0b22ca88a_3 {e with outcome := f} = ((review check_d4c0b22ca88a_3 e).1, f check_d4c0b22ca88a_3.subject) :=
  ⟨recorded_iff check_d4c0b22ca88a_3 e, outcome_independent check_d4c0b22ca88a_3 e f⟩
example : tests check_d4c0b22ca88a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第二十七条（节选）　本市实行母婴保健监督员和检查员制度。
工作措施与目标分列核对
-/
def check_2d953da17fac_27 : Rule :=
  ⟨"本市", ["实行"], "母婴保健监督员和检查员制度"⟩
theorem rule_2d953da17fac_27 (e : Evidence) (f : String → Fact) :
    ((review check_2d953da17fac_27 e).1 = .recorded ↔
      check_2d953da17fac_27.verbs ≠ [] ∧ e.scope check_2d953da17fac_27.context = .yes ∧
      e.sameSubject check_2d953da17fac_27.subject = .yes ∧
      ∀ v ∈ check_2d953da17fac_27.verbs, e.measure v check_2d953da17fac_27.subject = .yes) ∧
    review check_2d953da17fac_27 {e with outcome := f} = ((review check_2d953da17fac_27 e).1, f check_2d953da17fac_27.subject) :=
  ⟨recorded_iff check_2d953da17fac_27 e, outcome_independent check_2d953da17fac_27 e f⟩
example : tests check_2d953da17fac_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第八条（节选）　本市建立对民办学校的奖励制度，对捐资举办民办学校表现突出或者为发展本市民办教育事业做出其他突出贡献的组织或者个人，给予表彰和奖励。
工作措施与目标分列核对
-/
def check_637859406bb9_8 : Rule :=
  ⟨"本市", ["建立"], "对民办学校的奖励制度，对捐资举办民办学校表现突出或者为发展本市民办教育事业做出其他突出贡献的组织或者个人，给予表彰和奖励"⟩
theorem rule_637859406bb9_8 (e : Evidence) (f : String → Fact) :
    ((review check_637859406bb9_8 e).1 = .recorded ↔
      check_637859406bb9_8.verbs ≠ [] ∧ e.scope check_637859406bb9_8.context = .yes ∧
      e.sameSubject check_637859406bb9_8.subject = .yes ∧
      ∀ v ∈ check_637859406bb9_8.verbs, e.measure v check_637859406bb9_8.subject = .yes) ∧
    review check_637859406bb9_8 {e with outcome := f} = ((review check_637859406bb9_8 e).1, f check_637859406bb9_8.subject) :=
  ⟨recorded_iff check_637859406bb9_8 e, outcome_independent check_637859406bb9_8 e f⟩
example : tests check_637859406bb9_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十四条（节选）　本市采取有效措施，对建设耗水量大的工业和服务业项目加以限制。
工作措施与目标分列核对
-/
def check_2799126a165f_14 : Rule :=
  ⟨"本市", ["采取"], "有效措施，对建设耗水量大的工业和服务业项目加以限制"⟩
theorem rule_2799126a165f_14 (e : Evidence) (f : String → Fact) :
    ((review check_2799126a165f_14 e).1 = .recorded ↔
      check_2799126a165f_14.verbs ≠ [] ∧ e.scope check_2799126a165f_14.context = .yes ∧
      e.sameSubject check_2799126a165f_14.subject = .yes ∧
      ∀ v ∈ check_2799126a165f_14.verbs, e.measure v check_2799126a165f_14.subject = .yes) ∧
    review check_2799126a165f_14 {e with outcome := f} = ((review check_2799126a165f_14 e).1, f check_2799126a165f_14.subject) :=
  ⟨recorded_iff check_2799126a165f_14 e, outcome_independent check_2799126a165f_14 e f⟩
example : tests check_2799126a165f_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十七条（节选）　本市加强人工影响天气的科学研究和技术应用工作，运用科学技术措施对局部大气进行人工影响，增加水资源量。
工作措施与目标分列核对
-/
def check_2799126a165f_27 : Rule :=
  ⟨"本市", ["加强"], "人工影响天气的科学研究和技术应用工作，运用科学技术措施对局部大气进行人工影响，增加水资源量"⟩
theorem rule_2799126a165f_27 (e : Evidence) (f : String → Fact) :
    ((review check_2799126a165f_27 e).1 = .recorded ↔
      check_2799126a165f_27.verbs ≠ [] ∧ e.scope check_2799126a165f_27.context = .yes ∧
      e.sameSubject check_2799126a165f_27.subject = .yes ∧
      ∀ v ∈ check_2799126a165f_27.verbs, e.measure v check_2799126a165f_27.subject = .yes) ∧
    review check_2799126a165f_27 {e with outcome := f} = ((review check_2799126a165f_27 e).1, f check_2799126a165f_27.subject) :=
  ⟨recorded_iff check_2799126a165f_27 e, outcome_independent check_2799126a165f_27 e f⟩
example : tests check_2799126a165f_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十二条（节选）　本市依托市气象部门建立统一的预警信息发布平台，规范预警发布的权限和程序。
工作措施与目标分列核对
-/
def check_c747a087ce4a_42 : Rule :=
  ⟨"本市依托市气象部门", ["建立"], "统一的预警信息发布平台，规范预警发布的权限和程序"⟩
theorem rule_c747a087ce4a_42 (e : Evidence) (f : String → Fact) :
    ((review check_c747a087ce4a_42 e).1 = .recorded ↔
      check_c747a087ce4a_42.verbs ≠ [] ∧ e.scope check_c747a087ce4a_42.context = .yes ∧
      e.sameSubject check_c747a087ce4a_42.subject = .yes ∧
      ∀ v ∈ check_c747a087ce4a_42.verbs, e.measure v check_c747a087ce4a_42.subject = .yes) ∧
    review check_c747a087ce4a_42 {e with outcome := f} = ((review check_c747a087ce4a_42 e).1, f check_c747a087ce4a_42.subject) :=
  ⟨recorded_iff check_c747a087ce4a_42 e, outcome_independent check_c747a087ce4a_42 e f⟩
example : tests check_c747a087ce4a_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第四条（节选）　机关、团体、企业、事业单位根据需要建立基层红十字会组织。
工作措施与目标分列核对
-/
def check_660db7bdec4b_4 : Rule :=
  ⟨"机关、团体、企业、事业单位根据需要", ["建立"], "基层红十字会组织"⟩
theorem rule_660db7bdec4b_4 (e : Evidence) (f : String → Fact) :
    ((review check_660db7bdec4b_4 e).1 = .recorded ↔
      check_660db7bdec4b_4.verbs ≠ [] ∧ e.scope check_660db7bdec4b_4.context = .yes ∧
      e.sameSubject check_660db7bdec4b_4.subject = .yes ∧
      ∀ v ∈ check_660db7bdec4b_4.verbs, e.measure v check_660db7bdec4b_4.subject = .yes) ∧
    review check_660db7bdec4b_4 {e with outcome := f} = ((review check_660db7bdec4b_4 e).1, f check_660db7bdec4b_4.subject) :=
  ⟨recorded_iff check_660db7bdec4b_4 e, outcome_independent check_660db7bdec4b_4 e f⟩
example : tests check_660db7bdec4b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第四条（节选）　本市推进职业教育体制改革，建立适应社会主义市场经济体制和社会进步需要的、符合职业教育特点和规律的管理体制和运行机制，提高教育质量和办学效益。
工作措施与目标分列核对
-/
def check_27499f068498_4 : Rule :=
  ⟨"本市", ["推进"], "职业教育体制改革，建立适应社会主义市场经济体制和社会进步需要的、符合职业教育特点和规律的管理体制和运行机制，提高教育质量和办学效益"⟩
theorem rule_27499f068498_4 (e : Evidence) (f : String → Fact) :
    ((review check_27499f068498_4 e).1 = .recorded ↔
      check_27499f068498_4.verbs ≠ [] ∧ e.scope check_27499f068498_4.context = .yes ∧
      e.sameSubject check_27499f068498_4.subject = .yes ∧
      ∀ v ∈ check_27499f068498_4.verbs, e.measure v check_27499f068498_4.subject = .yes) ∧
    review check_27499f068498_4 {e with outcome := f} = ((review check_27499f068498_4 e).1, f check_27499f068498_4.subject) :=
  ⟨recorded_iff check_27499f068498_4 e, outcome_independent check_27499f068498_4 e f⟩
example : tests check_27499f068498_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十条（节选）　本市优先发展公共交通、轨道交通，推广大容量快速公交系统，科学规划调整公共交通线路布局，优化城市道路网络系统。
工作措施与目标分列核对
-/
def check_5f0023bddd78_40 : Rule :=
  ⟨"本市优先", ["发展"], "公共交通、轨道交通，推广大容量快速公交系统，科学规划调整公共交通线路布局，优化城市道路网络系统"⟩
theorem rule_5f0023bddd78_40 (e : Evidence) (f : String → Fact) :
    ((review check_5f0023bddd78_40 e).1 = .recorded ↔
      check_5f0023bddd78_40.verbs ≠ [] ∧ e.scope check_5f0023bddd78_40.context = .yes ∧
      e.sameSubject check_5f0023bddd78_40.subject = .yes ∧
      ∀ v ∈ check_5f0023bddd78_40.verbs, e.measure v check_5f0023bddd78_40.subject = .yes) ∧
    review check_5f0023bddd78_40 {e with outcome := f} = ((review check_5f0023bddd78_40 e).1, f check_5f0023bddd78_40.subject) :=
  ⟨recorded_iff check_5f0023bddd78_40 e, outcome_independent check_5f0023bddd78_40 e f⟩
example : tests check_5f0023bddd78_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十九条（节选）　本市实行有利于节能和开发利用可再生能源的价格政策，逐步建立和完善能耗超限额加价制度和能源阶梯价格制度，引导用能单位和个人节能。
工作措施与目标分列核对
-/
def check_5f0023bddd78_59 : Rule :=
  ⟨"本市", ["实行"], "有利于节能和开发利用可再生能源的价格政策，逐步建立和完善能耗超限额加价制度和能源阶梯价格制度，引导用能单位和个人节能"⟩
theorem rule_5f0023bddd78_59 (e : Evidence) (f : String → Fact) :
    ((review check_5f0023bddd78_59 e).1 = .recorded ↔
      check_5f0023bddd78_59.verbs ≠ [] ∧ e.scope check_5f0023bddd78_59.context = .yes ∧
      e.sameSubject check_5f0023bddd78_59.subject = .yes ∧
      ∀ v ∈ check_5f0023bddd78_59.verbs, e.measure v check_5f0023bddd78_59.subject = .yes) ∧
    review check_5f0023bddd78_59 {e with outcome := f} = ((review check_5f0023bddd78_59 e).1, f check_5f0023bddd78_59.subject) :=
  ⟨recorded_iff check_5f0023bddd78_59 e, outcome_independent check_5f0023bddd78_59 e f⟩
example : tests check_5f0023bddd78_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第七条（节选）　本市推进审计监督与人大监督、司法监督、舆论监督等有机贯通、相互协调，形成监督合力。
工作措施与目标分列核对
-/
def check_acffbde165ae_7 : Rule :=
  ⟨"本市", ["推进"], "审计监督与人大监督、司法监督、舆论监督等有机贯通、相互协调，形成监督合力"⟩
theorem rule_acffbde165ae_7 (e : Evidence) (f : String → Fact) :
    ((review check_acffbde165ae_7 e).1 = .recorded ↔
      check_acffbde165ae_7.verbs ≠ [] ∧ e.scope check_acffbde165ae_7.context = .yes ∧
      e.sameSubject check_acffbde165ae_7.subject = .yes ∧
      ∀ v ∈ check_acffbde165ae_7.verbs, e.measure v check_acffbde165ae_7.subject = .yes) ∧
    review check_acffbde165ae_7 {e with outcome := f} = ((review check_acffbde165ae_7 e).1, f check_acffbde165ae_7.subject) :=
  ⟨recorded_iff check_acffbde165ae_7 e, outcome_independent check_acffbde165ae_7 e f⟩
example : tests check_acffbde165ae_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第六条（节选）　市和区、县人民政府建立健全促进就业工作协调机制，统筹就业援助工作，协调解决就业援助工作中的重大问题。
工作措施与目标分列核对
-/
def check_41920b4784ac_6 : Rule :=
  ⟨"市和区、县人民政府", ["建立"], "健全促进就业工作协调机制，统筹就业援助工作，协调解决就业援助工作中的重大问题"⟩
theorem rule_41920b4784ac_6 (e : Evidence) (f : String → Fact) :
    ((review check_41920b4784ac_6 e).1 = .recorded ↔
      check_41920b4784ac_6.verbs ≠ [] ∧ e.scope check_41920b4784ac_6.context = .yes ∧
      e.sameSubject check_41920b4784ac_6.subject = .yes ∧
      ∀ v ∈ check_41920b4784ac_6.verbs, e.measure v check_41920b4784ac_6.subject = .yes) ∧
    review check_41920b4784ac_6 {e with outcome := f} = ((review check_41920b4784ac_6 e).1, f check_41920b4784ac_6.subject) :=
  ⟨recorded_iff check_41920b4784ac_6 e, outcome_independent check_41920b4784ac_6 e f⟩
example : tests check_41920b4784ac_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十条（节选）　本市支持建筑领域科技创新，鼓励研究、开发、示范和推广绿色低碳新技术、新工艺、新材料和新设备，推动建筑相关产业绿色发展。
工作措施与目标分列核对
-/
def check_869b4067cc8c_10 : Rule :=
  ⟨"本市", ["支持"], "建筑领域科技创新，鼓励研究、开发、示范和推广绿色低碳新技术、新工艺、新材料和新设备，推动建筑相关产业绿色发展"⟩
theorem rule_869b4067cc8c_10 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_10 e).1 = .recorded ↔
      check_869b4067cc8c_10.verbs ≠ [] ∧ e.scope check_869b4067cc8c_10.context = .yes ∧
      e.sameSubject check_869b4067cc8c_10.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_10.verbs, e.measure v check_869b4067cc8c_10.subject = .yes) ∧
    review check_869b4067cc8c_10 {e with outcome := f} = ((review check_869b4067cc8c_10 e).1, f check_869b4067cc8c_10.subject) :=
  ⟨recorded_iff check_869b4067cc8c_10 e, outcome_independent check_869b4067cc8c_10 e f⟩
example : tests check_869b4067cc8c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十五条（节选）　本市推广使用安全耐久、节能低碳、性能优良、健康环保的建筑材料和设备设施。
工作措施与目标分列核对
-/
def check_869b4067cc8c_15 : Rule :=
  ⟨"本市", ["推广"], "使用安全耐久、节能低碳、性能优良、健康环保的建筑材料和设备设施"⟩
theorem rule_869b4067cc8c_15 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_15 e).1 = .recorded ↔
      check_869b4067cc8c_15.verbs ≠ [] ∧ e.scope check_869b4067cc8c_15.context = .yes ∧
      e.sameSubject check_869b4067cc8c_15.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_15.verbs, e.measure v check_869b4067cc8c_15.subject = .yes) ∧
    review check_869b4067cc8c_15 {e with outcome := f} = ((review check_869b4067cc8c_15 e).1, f check_869b4067cc8c_15.subject) :=
  ⟨recorded_iff check_869b4067cc8c_15 e, outcome_independent check_869b4067cc8c_15 e f⟩
example : tests check_869b4067cc8c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十条（节选）　本市加强建筑绿色发展信息化建设。
工作措施与目标分列核对
-/
def check_869b4067cc8c_40 : Rule :=
  ⟨"本市", ["加强"], "建筑绿色发展信息化建设"⟩
theorem rule_869b4067cc8c_40 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_40 e).1 = .recorded ↔
      check_869b4067cc8c_40.verbs ≠ [] ∧ e.scope check_869b4067cc8c_40.context = .yes ∧
      e.sameSubject check_869b4067cc8c_40.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_40.verbs, e.measure v check_869b4067cc8c_40.subject = .yes) ∧
    review check_869b4067cc8c_40 {e with outcome := f} = ((review check_869b4067cc8c_40 e).1, f check_869b4067cc8c_40.subject) :=
  ⟨recorded_iff check_869b4067cc8c_40 e, outcome_independent check_869b4067cc8c_40 e f⟩
example : tests check_869b4067cc8c_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十二条（节选）　本市逐步提升绿色电力供应和消纳能力，推广利用新能源、可再生能源、余热供热，推动建筑用能电气化、智能化，优化建筑用能结构。
工作措施与目标分列核对
-/
def check_869b4067cc8c_42 : Rule :=
  ⟨"本市逐步", ["提升"], "绿色电力供应和消纳能力，推广利用新能源、可再生能源、余热供热，推动建筑用能电气化、智能化，优化建筑用能结构"⟩
theorem rule_869b4067cc8c_42 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_42 e).1 = .recorded ↔
      check_869b4067cc8c_42.verbs ≠ [] ∧ e.scope check_869b4067cc8c_42.context = .yes ∧
      e.sameSubject check_869b4067cc8c_42.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_42.verbs, e.measure v check_869b4067cc8c_42.subject = .yes) ∧
    review check_869b4067cc8c_42 {e with outcome := f} = ((review check_869b4067cc8c_42 e).1, f check_869b4067cc8c_42.subject) :=
  ⟨recorded_iff check_869b4067cc8c_42 e, outcome_independent check_869b4067cc8c_42 e f⟩
example : tests check_869b4067cc8c_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十三条（节选）　本市推动城市副中心等国家绿色发展示范区建设，开展绿色社区创建，构建绿色低碳综合能源系统，推进近零碳排放示范。
工作措施与目标分列核对
-/
def check_869b4067cc8c_43 : Rule :=
  ⟨"本市", ["推动"], "城市副中心等国家绿色发展示范区建设，开展绿色社区创建，构建绿色低碳综合能源系统，推进近零碳排放示范"⟩
theorem rule_869b4067cc8c_43 (e : Evidence) (f : String → Fact) :
    ((review check_869b4067cc8c_43 e).1 = .recorded ↔
      check_869b4067cc8c_43.verbs ≠ [] ∧ e.scope check_869b4067cc8c_43.context = .yes ∧
      e.sameSubject check_869b4067cc8c_43.subject = .yes ∧
      ∀ v ∈ check_869b4067cc8c_43.verbs, e.measure v check_869b4067cc8c_43.subject = .yes) ∧
    review check_869b4067cc8c_43 {e with outcome := f} = ((review check_869b4067cc8c_43 e).1, f check_869b4067cc8c_43.subject) :=
  ⟨recorded_iff check_869b4067cc8c_43 e, outcome_independent check_869b4067cc8c_43 e f⟩
example : tests check_869b4067cc8c_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六十三条（节选）　本市推行建设单位工程质量保修担保制度。
工作措施与目标分列核对
-/
def check_635dcb8af2d1_63 : Rule :=
  ⟨"本市", ["推行"], "建设单位工程质量保修担保制度"⟩
theorem rule_635dcb8af2d1_63 (e : Evidence) (f : String → Fact) :
    ((review check_635dcb8af2d1_63 e).1 = .recorded ↔
      check_635dcb8af2d1_63.verbs ≠ [] ∧ e.scope check_635dcb8af2d1_63.context = .yes ∧
      e.sameSubject check_635dcb8af2d1_63.subject = .yes ∧
      ∀ v ∈ check_635dcb8af2d1_63.verbs, e.measure v check_635dcb8af2d1_63.subject = .yes) ∧
    review check_635dcb8af2d1_63 {e with outcome := f} = ((review check_635dcb8af2d1_63 e).1, f check_635dcb8af2d1_63.subject) :=
  ⟨recorded_iff check_635dcb8af2d1_63 e, outcome_independent check_635dcb8af2d1_63 e f⟩
example : tests check_635dcb8af2d1_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第四条（节选）　本市建立政府统一领导、部门协同管理、安全责任人主责、社会共同参与的房屋安全风险防控治理体系。
工作措施与目标分列核对
-/
def check_0358d2cfdd3e_4 : Rule :=
  ⟨"本市", ["建立"], "政府统一领导、部门协同管理、安全责任人主责、社会共同参与的房屋安全风险防控治理体系"⟩
theorem rule_0358d2cfdd3e_4 (e : Evidence) (f : String → Fact) :
    ((review check_0358d2cfdd3e_4 e).1 = .recorded ↔
      check_0358d2cfdd3e_4.verbs ≠ [] ∧ e.scope check_0358d2cfdd3e_4.context = .yes ∧
      e.sameSubject check_0358d2cfdd3e_4.subject = .yes ∧
      ∀ v ∈ check_0358d2cfdd3e_4.verbs, e.measure v check_0358d2cfdd3e_4.subject = .yes) ∧
    review check_0358d2cfdd3e_4 {e with outcome := f} = ((review check_0358d2cfdd3e_4 e).1, f check_0358d2cfdd3e_4.subject) :=
  ⟨recorded_iff check_0358d2cfdd3e_4 e, outcome_independent check_0358d2cfdd3e_4 e f⟩
example : tests check_0358d2cfdd3e_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第十五条（节选）　有关部门积极推动增加社会保障卡的业务应用功能，推进公共服务事项集成办理。
工作措施与目标分列核对
-/
def check_45d8995b8dcc_15 : Rule :=
  ⟨"有关部门积极", ["推动"], "增加社会保障卡的业务应用功能，推进公共服务事项集成办理"⟩
theorem rule_45d8995b8dcc_15 (e : Evidence) (f : String → Fact) :
    ((review check_45d8995b8dcc_15 e).1 = .recorded ↔
      check_45d8995b8dcc_15.verbs ≠ [] ∧ e.scope check_45d8995b8dcc_15.context = .yes ∧
      e.sameSubject check_45d8995b8dcc_15.subject = .yes ∧
      ∀ v ∈ check_45d8995b8dcc_15.verbs, e.measure v check_45d8995b8dcc_15.subject = .yes) ∧
    review check_45d8995b8dcc_15 {e with outcome := f} = ((review check_45d8995b8dcc_15 e).1, f check_45d8995b8dcc_15.subject) :=
  ⟨recorded_iff check_45d8995b8dcc_15 e, outcome_independent check_45d8995b8dcc_15 e f⟩
example : tests check_45d8995b8dcc_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十四条（节选）　支持建设开源社区、开源平台和开源项目等，鼓励软件、硬件的开放创新发展，推动创新资源共建共享。
工作措施与目标分列核对
-/
def check_38d40b066a52_24 : Rule :=
  ⟨"", ["支持"], "建设开源社区、开源平台和开源项目等，鼓励软件、硬件的开放创新发展，推动创新资源共建共享"⟩
theorem rule_38d40b066a52_24 (e : Evidence) (f : String → Fact) :
    ((review check_38d40b066a52_24 e).1 = .recorded ↔
      check_38d40b066a52_24.verbs ≠ [] ∧ e.scope check_38d40b066a52_24.context = .yes ∧
      e.sameSubject check_38d40b066a52_24.subject = .yes ∧
      ∀ v ∈ check_38d40b066a52_24.verbs, e.measure v check_38d40b066a52_24.subject = .yes) ∧
    review check_38d40b066a52_24 {e with outcome := f} = ((review check_38d40b066a52_24 e).1, f check_38d40b066a52_24.subject) :=
  ⟨recorded_iff check_38d40b066a52_24 e, outcome_independent check_38d40b066a52_24 e f⟩
example : tests check_38d40b066a52_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十六条（节选）　鼓励拓展数字经济领域国际合作，支持参与制定国际规则、标准和协议，搭建国际会展、论坛、商贸、赛事、培训等合作平台，在数据跨境流动、数字服务市场开放、数字产品安全认证等领域实现互惠互利、合作共赢。
工作措施与目标分列核对
-/
def check_38d40b066a52_56 : Rule :=
  ⟨"", ["鼓励"], "拓展数字经济领域国际合作，支持参与制定国际规则、标准和协议，搭建国际会展、论坛、商贸、赛事、培训等合作平台，在数据跨境流动、数字服务市场开放、数字产品安全认证等领域实现互惠互利、合作共赢"⟩
theorem rule_38d40b066a52_56 (e : Evidence) (f : String → Fact) :
    ((review check_38d40b066a52_56 e).1 = .recorded ↔
      check_38d40b066a52_56.verbs ≠ [] ∧ e.scope check_38d40b066a52_56.context = .yes ∧
      e.sameSubject check_38d40b066a52_56.subject = .yes ∧
      ∀ v ∈ check_38d40b066a52_56.verbs, e.measure v check_38d40b066a52_56.subject = .yes) ∧
    review check_38d40b066a52_56 {e with outcome := f} = ((review check_38d40b066a52_56 e).1, f check_38d40b066a52_56.subject) :=
  ⟨recorded_iff check_38d40b066a52_56 e, outcome_independent check_38d40b066a52_56 e f⟩
example : tests check_38d40b066a52_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十条（节选）　本市支持信息无障碍领域的技术研发与应用，推进人工智能、物联网、区块链等技术在信息无障碍领域的成果转化，支持新技术在导盲、声控、肢体控制、图文识别、语音识别、语音合成等方面的应用。
工作措施与目标分列核对
-/
def check_79c697495497_20 : Rule :=
  ⟨"本市", ["支持"], "信息无障碍领域的技术研发与应用，推进人工智能、物联网、区块链等技术在信息无障碍领域的成果转化，支持新技术在导盲、声控、肢体控制、图文识别、语音识别、语音合成等方面的应用"⟩
theorem rule_79c697495497_20 (e : Evidence) (f : String → Fact) :
    ((review check_79c697495497_20 e).1 = .recorded ↔
      check_79c697495497_20.verbs ≠ [] ∧ e.scope check_79c697495497_20.context = .yes ∧
      e.sameSubject check_79c697495497_20.subject = .yes ∧
      ∀ v ∈ check_79c697495497_20.verbs, e.measure v check_79c697495497_20.subject = .yes) ∧
    review check_79c697495497_20 {e with outcome := f} = ((review check_79c697495497_20 e).1, f check_79c697495497_20.subject) :=
  ⟨recorded_iff check_79c697495497_20 e, outcome_independent check_79c697495497_20 e f⟩
example : tests check_79c697495497_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第七条（节选）　本市有序推进停车服务、管理和执法的智能化、信息化建设，引导停车服务企业利用互联网技术提高服务水平。
工作措施与目标分列核对
-/
def check_68a446d89fc1_7 : Rule :=
  ⟨"本市有序", ["推进"], "停车服务、管理和执法的智能化、信息化建设，引导停车服务企业利用互联网技术提高服务水平"⟩
theorem rule_68a446d89fc1_7 (e : Evidence) (f : String → Fact) :
    ((review check_68a446d89fc1_7 e).1 = .recorded ↔
      check_68a446d89fc1_7.verbs ≠ [] ∧ e.scope check_68a446d89fc1_7.context = .yes ∧
      e.sameSubject check_68a446d89fc1_7.subject = .yes ∧
      ∀ v ∈ check_68a446d89fc1_7.verbs, e.measure v check_68a446d89fc1_7.subject = .yes) ∧
    review check_68a446d89fc1_7 {e with outcome := f} = ((review check_68a446d89fc1_7 e).1, f check_68a446d89fc1_7.subject) :=
  ⟨recorded_iff check_68a446d89fc1_7 e, outcome_independent check_68a446d89fc1_7 e f⟩
example : tests check_68a446d89fc1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第三条（节选）　本市推进智慧交通、绿色交通建设，优化道路设置和运输结构，严格执行大气污染防治标准，推广新能源的机动车和非道路移动机械应用，加强机动车和非道路移动机械排放污染防治。
工作措施与目标分列核对
-/
def check_bb673a918136_3 : Rule :=
  ⟨"本市", ["推进"], "智慧交通、绿色交通建设，优化道路设置和运输结构，严格执行大气污染防治标准，推广新能源的机动车和非道路移动机械应用，加强机动车和非道路移动机械排放污染防治"⟩
theorem rule_bb673a918136_3 (e : Evidence) (f : String → Fact) :
    ((review check_bb673a918136_3 e).1 = .recorded ↔
      check_bb673a918136_3.verbs ≠ [] ∧ e.scope check_bb673a918136_3.context = .yes ∧
      e.sameSubject check_bb673a918136_3.subject = .yes ∧
      ∀ v ∈ check_bb673a918136_3.verbs, e.measure v check_bb673a918136_3.subject = .yes) ∧
    review check_bb673a918136_3 {e with outcome := f} = ((review check_bb673a918136_3 e).1, f check_bb673a918136_3.subject) :=
  ⟨recorded_iff check_bb673a918136_3 e, outcome_independent check_bb673a918136_3 e f⟩
example : tests check_bb673a918136_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十三条（节选）　本市落实国家永定河干流水量分配方案和年度水量调度计划，严格取水口管理，统筹利用多种水源，保障永定河干流重点断面生态流量和重要支流的生态用水需求。
工作措施与目标分列核对
-/
def check_a1d28a3cc3d7_33 : Rule :=
  ⟨"本市", ["落实"], "国家永定河干流水量分配方案和年度水量调度计划，严格取水口管理，统筹利用多种水源，保障永定河干流重点断面生态流量和重要支流的生态用水需求"⟩
theorem rule_a1d28a3cc3d7_33 (e : Evidence) (f : String → Fact) :
    ((review check_a1d28a3cc3d7_33 e).1 = .recorded ↔
      check_a1d28a3cc3d7_33.verbs ≠ [] ∧ e.scope check_a1d28a3cc3d7_33.context = .yes ∧
      e.sameSubject check_a1d28a3cc3d7_33.subject = .yes ∧
      ∀ v ∈ check_a1d28a3cc3d7_33.verbs, e.measure v check_a1d28a3cc3d7_33.subject = .yes) ∧
    review check_a1d28a3cc3d7_33 {e with outcome := f} = ((review check_a1d28a3cc3d7_33 e).1, f check_a1d28a3cc3d7_33.subject) :=
  ⟨recorded_iff check_a1d28a3cc3d7_33 e, outcome_independent check_a1d28a3cc3d7_33 e f⟩
example : tests check_a1d28a3cc3d7_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第七条（节选）　各级人民政府、有关部门、新闻媒体应当组织和开展经常性的湿地保护宣传教育，普及湿地保护法律法规和科学知识，提高全社会湿地保护意识。
两项措施逐项核对
-/
def check_89753a224609_7 : Rule :=
  ⟨"各级人民政府、有关部门、新闻媒体应当", ["组织", "开展"], "经常性的湿地保护宣传教育，普及湿地保护法律法规和科学知识，提高全社会湿地保护意识"⟩
theorem rule_89753a224609_7 (e : Evidence) (f : String → Fact) :
    ((review check_89753a224609_7 e).1 = .recorded ↔
      check_89753a224609_7.verbs ≠ [] ∧ e.scope check_89753a224609_7.context = .yes ∧
      e.sameSubject check_89753a224609_7.subject = .yes ∧
      ∀ v ∈ check_89753a224609_7.verbs, e.measure v check_89753a224609_7.subject = .yes) ∧
    review check_89753a224609_7 {e with outcome := f} = ((review check_89753a224609_7 e).1, f check_89753a224609_7.subject) :=
  ⟨recorded_iff check_89753a224609_7 e, outcome_independent check_89753a224609_7 e f⟩
example : tests check_89753a224609_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第四十条（节选）　社区党组织引导和支持业主中的党员积极参选业主委员会委员，通过法定程序担任业主委员会委员。
两项措施逐项核对
-/
def check_f6387d871123_40 : Rule :=
  ⟨"社区党组织", ["引导", "支持"], "业主中的党员积极参选业主委员会委员，通过法定程序担任业主委员会委员"⟩
theorem rule_f6387d871123_40 (e : Evidence) (f : String → Fact) :
    ((review check_f6387d871123_40 e).1 = .recorded ↔
      check_f6387d871123_40.verbs ≠ [] ∧ e.scope check_f6387d871123_40.context = .yes ∧
      e.sameSubject check_f6387d871123_40.subject = .yes ∧
      ∀ v ∈ check_f6387d871123_40.verbs, e.measure v check_f6387d871123_40.subject = .yes) ∧
    review check_f6387d871123_40 {e with outcome := f} = ((review check_f6387d871123_40 e).1, f check_f6387d871123_40.subject) :=
  ⟨recorded_iff check_f6387d871123_40 e, outcome_independent check_f6387d871123_40 e f⟩
example : tests check_f6387d871123_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六十四条（节选）　鼓励业主通过市住房和城乡建设主管部门建立的招投标平台选聘物业服务企业。
工作措施与目标分列核对
-/
def check_f6387d871123_64 : Rule :=
  ⟨"", ["鼓励"], "业主通过市住房和城乡建设主管部门建立的招投标平台选聘物业服务企业"⟩
theorem rule_f6387d871123_64 (e : Evidence) (f : String → Fact) :
    ((review check_f6387d871123_64 e).1 = .recorded ↔
      check_f6387d871123_64.verbs ≠ [] ∧ e.scope check_f6387d871123_64.context = .yes ∧
      e.sameSubject check_f6387d871123_64.subject = .yes ∧
      ∀ v ∈ check_f6387d871123_64.verbs, e.measure v check_f6387d871123_64.subject = .yes) ∧
    review check_f6387d871123_64 {e with outcome := f} = ((review check_f6387d871123_64 e).1, f check_f6387d871123_64.subject) :=
  ⟨recorded_iff check_f6387d871123_64 e, outcome_independent check_f6387d871123_64 e f⟩
example : tests check_f6387d871123_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十四条（节选）　市规划和自然资源、发展改革、住房和城乡建设、交通等部门按照职责推进市郊铁路、轨道交通、骨干公路、乡村公路等路网建设，提高生态涵养区区内以及与其他区域的通达效率。
工作措施与目标分列核对
-/
def check_3c0366df0d92_34 : Rule :=
  ⟨"市规划和自然资源、发展改革、住房和城乡建设、交通等部门按照职责", ["推进"], "市郊铁路、轨道交通、骨干公路、乡村公路等路网建设，提高生态涵养区区内以及与其他区域的通达效率"⟩
theorem rule_3c0366df0d92_34 (e : Evidence) (f : String → Fact) :
    ((review check_3c0366df0d92_34 e).1 = .recorded ↔
      check_3c0366df0d92_34.verbs ≠ [] ∧ e.scope check_3c0366df0d92_34.context = .yes ∧
      e.sameSubject check_3c0366df0d92_34.subject = .yes ∧
      ∀ v ∈ check_3c0366df0d92_34.verbs, e.measure v check_3c0366df0d92_34.subject = .yes) ∧
    review check_3c0366df0d92_34 {e with outcome := f} = ((review check_3c0366df0d92_34 e).1, f check_3c0366df0d92_34.subject) :=
  ⟨recorded_iff check_3c0366df0d92_34 e, outcome_independent check_3c0366df0d92_34 e f⟩
example : tests check_3c0366df0d92_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十条（节选）　市知识产权部门制定数字贸易知识产权保护指引，指导市场主体了解目标市场产业政策、贸易措施、技术标准等，对标国际通行知识产权保护规则，做好数字产品制造、销售等全产业链知识产权侵权风险甄别和应对。
工作措施与目标分列核对
-/
def check_37cf4ece56e5_20 : Rule :=
  ⟨"市知识产权部门", ["制定"], "数字贸易知识产权保护指引，指导市场主体了解目标市场产业政策、贸易措施、技术标准等，对标国际通行知识产权保护规则，做好数字产品制造、销售等全产业链知识产权侵权风险甄别和应对"⟩
theorem rule_37cf4ece56e5_20 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_20 e).1 = .recorded ↔
      check_37cf4ece56e5_20.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_20.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_20.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_20.verbs, e.measure v check_37cf4ece56e5_20.subject = .yes) ∧
    review check_37cf4ece56e5_20 {e with outcome := f} = ((review check_37cf4ece56e5_20 e).1, f check_37cf4ece56e5_20.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_20 e, outcome_independent check_37cf4ece56e5_20 e f⟩
example : tests check_37cf4ece56e5_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十二条（节选）　市、区人民政府推动知识产权交易、数字版权交易、国际影视动漫版权贸易等平台建设，提供知识产权权利登记、定价交易、评估评价、运营转化、金融服务等一体化服务。
工作措施与目标分列核对
-/
def check_37cf4ece56e5_42 : Rule :=
  ⟨"市、区人民政府", ["推动"], "知识产权交易、数字版权交易、国际影视动漫版权贸易等平台建设，提供知识产权权利登记、定价交易、评估评价、运营转化、金融服务等一体化服务"⟩
theorem rule_37cf4ece56e5_42 (e : Evidence) (f : String → Fact) :
    ((review check_37cf4ece56e5_42 e).1 = .recorded ↔
      check_37cf4ece56e5_42.verbs ≠ [] ∧ e.scope check_37cf4ece56e5_42.context = .yes ∧
      e.sameSubject check_37cf4ece56e5_42.subject = .yes ∧
      ∀ v ∈ check_37cf4ece56e5_42.verbs, e.measure v check_37cf4ece56e5_42.subject = .yes) ∧
    review check_37cf4ece56e5_42 {e with outcome := f} = ((review check_37cf4ece56e5_42 e).1, f check_37cf4ece56e5_42.subject) :=
  ⟨recorded_iff check_37cf4ece56e5_42 e, outcome_independent check_37cf4ece56e5_42 e f⟩
example : tests check_37cf4ece56e5_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三条（节选）　本市推进种业之都建设，促进种业科技自立自强、种源自主可控。
工作措施与目标分列核对
-/
def check_ea7d5f1b9db0_3 : Rule :=
  ⟨"本市", ["推进"], "种业之都建设，促进种业科技自立自强、种源自主可控"⟩
theorem rule_ea7d5f1b9db0_3 (e : Evidence) (f : String → Fact) :
    ((review check_ea7d5f1b9db0_3 e).1 = .recorded ↔
      check_ea7d5f1b9db0_3.verbs ≠ [] ∧ e.scope check_ea7d5f1b9db0_3.context = .yes ∧
      e.sameSubject check_ea7d5f1b9db0_3.subject = .yes ∧
      ∀ v ∈ check_ea7d5f1b9db0_3.verbs, e.measure v check_ea7d5f1b9db0_3.subject = .yes) ∧
    review check_ea7d5f1b9db0_3 {e with outcome := f} = ((review check_ea7d5f1b9db0_3 e).1, f check_ea7d5f1b9db0_3.subject) :=
  ⟨recorded_iff check_ea7d5f1b9db0_3 e, outcome_independent check_ea7d5f1b9db0_3 e f⟩
example : tests check_ea7d5f1b9db0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第三条（节选）　市和区、县人民政府加强对统计工作的组织领导，建立健全符合首都城市性质功能和经济社会发展规律的统计指标体系，完善统计工作方式和统计管理体制，对在统计工作中取得突出成绩的单位和个人给予表彰和奖励。
工作措施与目标分列核对
-/
def check_a87a2afb3323_3 : Rule :=
  ⟨"市和区、县人民政府", ["加强"], "对统计工作的组织领导，建立健全符合首都城市性质功能和经济社会发展规律的统计指标体系，完善统计工作方式和统计管理体制，对在统计工作中取得突出成绩的单位和个人给予表彰和奖励"⟩
theorem rule_a87a2afb3323_3 (e : Evidence) (f : String → Fact) :
    ((review check_a87a2afb3323_3 e).1 = .recorded ↔
      check_a87a2afb3323_3.verbs ≠ [] ∧ e.scope check_a87a2afb3323_3.context = .yes ∧
      e.sameSubject check_a87a2afb3323_3.subject = .yes ∧
      ∀ v ∈ check_a87a2afb3323_3.verbs, e.measure v check_a87a2afb3323_3.subject = .yes) ∧
    review check_a87a2afb3323_3 {e with outcome := f} = ((review check_a87a2afb3323_3 e).1, f check_a87a2afb3323_3.subject) :=
  ⟨recorded_iff check_a87a2afb3323_3 e, outcome_independent check_a87a2afb3323_3 e f⟩
example : tests check_a87a2afb3323_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第五条（节选）　本市加强统计基础工作和统计信息化建设，完善统计信用制度，实施统计数据质量管理，对统计活动各环节进行质量控制。
工作措施与目标分列核对
-/
def check_a87a2afb3323_5 : Rule :=
  ⟨"本市", ["加强"], "统计基础工作和统计信息化建设，完善统计信用制度，实施统计数据质量管理，对统计活动各环节进行质量控制"⟩
theorem rule_a87a2afb3323_5 (e : Evidence) (f : String → Fact) :
    ((review check_a87a2afb3323_5 e).1 = .recorded ↔
      check_a87a2afb3323_5.verbs ≠ [] ∧ e.scope check_a87a2afb3323_5.context = .yes ∧
      e.sameSubject check_a87a2afb3323_5.subject = .yes ∧
      ∀ v ∈ check_a87a2afb3323_5.verbs, e.measure v check_a87a2afb3323_5.subject = .yes) ∧
    review check_a87a2afb3323_5 {e with outcome := f} = ((review check_a87a2afb3323_5 e).1, f check_a87a2afb3323_5.subject) :=
  ⟨recorded_iff check_a87a2afb3323_5 e, outcome_independent check_a87a2afb3323_5 e f⟩
example : tests check_a87a2afb3323_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第八条（节选）　本市推进林业碳汇工作，普及碳排放知识，倡导低碳生产生活方式和实现碳中和的绿色环保理念，引导公众参与碳补偿活动。
工作措施与目标分列核对
-/
def check_0073d439641f_8 : Rule :=
  ⟨"本市", ["推进"], "林业碳汇工作，普及碳排放知识，倡导低碳生产生活方式和实现碳中和的绿色环保理念，引导公众参与碳补偿活动"⟩
theorem rule_0073d439641f_8 (e : Evidence) (f : String → Fact) :
    ((review check_0073d439641f_8 e).1 = .recorded ↔
      check_0073d439641f_8.verbs ≠ [] ∧ e.scope check_0073d439641f_8.context = .yes ∧
      e.sameSubject check_0073d439641f_8.subject = .yes ∧
      ∀ v ∈ check_0073d439641f_8.verbs, e.measure v check_0073d439641f_8.subject = .yes) ∧
    review check_0073d439641f_8 {e with outcome := f} = ((review check_0073d439641f_8 e).1, f check_0073d439641f_8.subject) :=
  ⟨recorded_iff check_0073d439641f_8 e, outcome_independent check_0073d439641f_8 e f⟩
example : tests check_0073d439641f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十七条（节选）　本市加强城市公园、郊野公园、乡村公园建设，为公众提供更多绿色活动空间。
工作措施与目标分列核对
-/
def check_0073d439641f_17 : Rule :=
  ⟨"本市", ["加强"], "城市公园、郊野公园、乡村公园建设，为公众提供更多绿色活动空间"⟩
theorem rule_0073d439641f_17 (e : Evidence) (f : String → Fact) :
    ((review check_0073d439641f_17 e).1 = .recorded ↔
      check_0073d439641f_17.verbs ≠ [] ∧ e.scope check_0073d439641f_17.context = .yes ∧
      e.sameSubject check_0073d439641f_17.subject = .yes ∧
      ∀ v ∈ check_0073d439641f_17.verbs, e.measure v check_0073d439641f_17.subject = .yes) ∧
    review check_0073d439641f_17 {e with outcome := f} = ((review check_0073d439641f_17 e).1, f check_0073d439641f_17.subject) :=
  ⟨recorded_iff check_0073d439641f_17 e, outcome_independent check_0073d439641f_17 e f⟩
example : tests check_0073d439641f_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十三条（节选）　鼓励和提倡社会组织和个人为老年人义务服务。
两项措施逐项核对
-/
def check_e5aafec255f5_33 : Rule :=
  ⟨"", ["鼓励", "提倡"], "社会组织和个人为老年人义务服务"⟩
theorem rule_e5aafec255f5_33 (e : Evidence) (f : String → Fact) :
    ((review check_e5aafec255f5_33 e).1 = .recorded ↔
      check_e5aafec255f5_33.verbs ≠ [] ∧ e.scope check_e5aafec255f5_33.context = .yes ∧
      e.sameSubject check_e5aafec255f5_33.subject = .yes ∧
      ∀ v ∈ check_e5aafec255f5_33.verbs, e.measure v check_e5aafec255f5_33.subject = .yes) ∧
    review check_e5aafec255f5_33 {e with outcome := f} = ((review check_e5aafec255f5_33 e).1, f check_e5aafec255f5_33.subject) :=
  ⟨recorded_iff check_e5aafec255f5_33 e, outcome_independent check_e5aafec255f5_33 e f⟩
example : tests check_e5aafec255f5_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十一条（节选）　本市推动完善自动驾驶汽车创新链和产业链，支持自动驾驶汽车整车及核心零部件制造，以及自动驾驶座舱、自动驾驶解决方案和感知、决策、通信、控制等关键技术研发，促进自动驾驶汽车产品的功能、性能提升和产业生态的迭代优化，推动自动驾驶汽车产业高质量发展。
工作措施与目标分列核对
-/
def check_ef82b6b0f7fb_11 : Rule :=
  ⟨"本市", ["推动"], "完善自动驾驶汽车创新链和产业链，支持自动驾驶汽车整车及核心零部件制造，以及自动驾驶座舱、自动驾驶解决方案和感知、决策、通信、控制等关键技术研发，促进自动驾驶汽车产品的功能、性能提升和产业生态的迭代优化，推动自动驾驶汽车产业高质量发展"⟩
theorem rule_ef82b6b0f7fb_11 (e : Evidence) (f : String → Fact) :
    ((review check_ef82b6b0f7fb_11 e).1 = .recorded ↔
      check_ef82b6b0f7fb_11.verbs ≠ [] ∧ e.scope check_ef82b6b0f7fb_11.context = .yes ∧
      e.sameSubject check_ef82b6b0f7fb_11.subject = .yes ∧
      ∀ v ∈ check_ef82b6b0f7fb_11.verbs, e.measure v check_ef82b6b0f7fb_11.subject = .yes) ∧
    review check_ef82b6b0f7fb_11 {e with outcome := f} = ((review check_ef82b6b0f7fb_11 e).1, f check_ef82b6b0f7fb_11.subject) :=
  ⟨recorded_iff check_ef82b6b0f7fb_11 e, outcome_independent check_ef82b6b0f7fb_11 e f⟩
example : tests check_ef82b6b0f7fb_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十二条（节选）　市、区人民政府建立健全支持自动驾驶汽车技术的基础设施投资建设运营模式，鼓励各类经营主体参与基础设施投资、建设、运营和维护。
工作措施与目标分列核对
-/
def check_ef82b6b0f7fb_22 : Rule :=
  ⟨"市、区人民政府", ["建立"], "健全支持自动驾驶汽车技术的基础设施投资建设运营模式，鼓励各类经营主体参与基础设施投资、建设、运营和维护"⟩
theorem rule_ef82b6b0f7fb_22 (e : Evidence) (f : String → Fact) :
    ((review check_ef82b6b0f7fb_22 e).1 = .recorded ↔
      check_ef82b6b0f7fb_22.verbs ≠ [] ∧ e.scope check_ef82b6b0f7fb_22.context = .yes ∧
      e.sameSubject check_ef82b6b0f7fb_22.subject = .yes ∧
      ∀ v ∈ check_ef82b6b0f7fb_22.verbs, e.measure v check_ef82b6b0f7fb_22.subject = .yes) ∧
    review check_ef82b6b0f7fb_22 {e with outcome := f} = ((review check_ef82b6b0f7fb_22 e).1, f check_ef82b6b0f7fb_22.subject) :=
  ⟨recorded_iff check_ef82b6b0f7fb_22 e, outcome_independent check_ef82b6b0f7fb_22 e f⟩
example : tests check_ef82b6b0f7fb_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第十七条（节选）　本市统筹生产、生活、生态用水，实行多水源优化配置，优先满足城乡居民生活用水需求，鼓励利用雨水、再生水等非常规水源，合理开采地下水。
工作措施与目标分列核对
-/
def check_a06122e15e49_17 : Rule :=
  ⟨"本市", ["统筹"], "生产、生活、生态用水，实行多水源优化配置，优先满足城乡居民生活用水需求，鼓励利用雨水、再生水等非常规水源，合理开采地下水"⟩
theorem rule_a06122e15e49_17 (e : Evidence) (f : String → Fact) :
    ((review check_a06122e15e49_17 e).1 = .recorded ↔
      check_a06122e15e49_17.verbs ≠ [] ∧ e.scope check_a06122e15e49_17.context = .yes ∧
      e.sameSubject check_a06122e15e49_17.subject = .yes ∧
      ∀ v ∈ check_a06122e15e49_17.verbs, e.measure v check_a06122e15e49_17.subject = .yes) ∧
    review check_a06122e15e49_17 {e with outcome := f} = ((review check_a06122e15e49_17 e).1, f check_a06122e15e49_17.subject) :=
  ⟨recorded_iff check_a06122e15e49_17 e, outcome_independent check_a06122e15e49_17 e f⟩
example : tests check_a06122e15e49_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十三条（节选）　本市优先发展封闭、厢式、罐式货车运输和集装箱甩挂运输等专业化货运，整合货运、货运代理和货运场站等运输资源向现代物流业发展。
工作措施与目标分列核对
-/
def check_80728dd05c7f_23 : Rule :=
  ⟨"本市优先", ["发展"], "封闭、厢式、罐式货车运输和集装箱甩挂运输等专业化货运，整合货运、货运代理和货运场站等运输资源向现代物流业发展"⟩
theorem rule_80728dd05c7f_23 (e : Evidence) (f : String → Fact) :
    ((review check_80728dd05c7f_23 e).1 = .recorded ↔
      check_80728dd05c7f_23.verbs ≠ [] ∧ e.scope check_80728dd05c7f_23.context = .yes ∧
      e.sameSubject check_80728dd05c7f_23.subject = .yes ∧
      ∀ v ∈ check_80728dd05c7f_23.verbs, e.measure v check_80728dd05c7f_23.subject = .yes) ∧
    review check_80728dd05c7f_23 {e with outcome := f} = ((review check_80728dd05c7f_23 e).1, f check_80728dd05c7f_23.subject) :=
  ⟨recorded_iff check_80728dd05c7f_23 e, outcome_independent check_80728dd05c7f_23 e f⟩
example : tests check_80728dd05c7f_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十六条（节选）　本市引导机动车维修服务站点的网络化建设，鼓励发展专业化和连锁经营的机动车维修企业。
工作措施与目标分列核对
-/
def check_80728dd05c7f_36 : Rule :=
  ⟨"本市", ["引导"], "机动车维修服务站点的网络化建设，鼓励发展专业化和连锁经营的机动车维修企业"⟩
theorem rule_80728dd05c7f_36 (e : Evidence) (f : String → Fact) :
    ((review check_80728dd05c7f_36 e).1 = .recorded ↔
      check_80728dd05c7f_36.verbs ≠ [] ∧ e.scope check_80728dd05c7f_36.context = .yes ∧
      e.sameSubject check_80728dd05c7f_36.subject = .yes ∧
      ∀ v ∈ check_80728dd05c7f_36.verbs, e.measure v check_80728dd05c7f_36.subject = .yes) ∧
    review check_80728dd05c7f_36 {e with outcome := f} = ((review check_80728dd05c7f_36 e).1, f check_80728dd05c7f_36.subject) :=
  ⟨recorded_iff check_80728dd05c7f_36 e, outcome_independent check_80728dd05c7f_36 e f⟩
example : tests check_80728dd05c7f_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第六条（节选）　本市推动建立与天津市、河北省的长城协同保护机制，加强长城保护修缮、联合执法、开放利用等重大事项的协商与合作，促进长城整体性、系统性保护。
工作措施与目标分列核对
-/
def check_d89de885c8e2_6 : Rule :=
  ⟨"本市", ["推动"], "建立与天津市、河北省的长城协同保护机制，加强长城保护修缮、联合执法、开放利用等重大事项的协商与合作，促进长城整体性、系统性保护"⟩
theorem rule_d89de885c8e2_6 (e : Evidence) (f : String → Fact) :
    ((review check_d89de885c8e2_6 e).1 = .recorded ↔
      check_d89de885c8e2_6.verbs ≠ [] ∧ e.scope check_d89de885c8e2_6.context = .yes ∧
      e.sameSubject check_d89de885c8e2_6.subject = .yes ∧
      ∀ v ∈ check_d89de885c8e2_6.verbs, e.measure v check_d89de885c8e2_6.subject = .yes) ∧
    review check_d89de885c8e2_6 {e with outcome := f} = ((review check_d89de885c8e2_6 e).1, f check_d89de885c8e2_6.subject) :=
  ⟨recorded_iff check_d89de885c8e2_6 e, outcome_independent check_d89de885c8e2_6 e f⟩
example : tests check_d89de885c8e2_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十六条（节选）　鼓励博物馆、社会文化机构以及社会组织和个人开展长城保护主题宣传教育活动，支持新闻媒体开展长城保护公益宣传报道，增强全社会长城保护意识。
工作措施与目标分列核对
-/
def check_d89de885c8e2_36 : Rule :=
  ⟨"", ["鼓励"], "博物馆、社会文化机构以及社会组织和个人开展长城保护主题宣传教育活动，支持新闻媒体开展长城保护公益宣传报道，增强全社会长城保护意识"⟩
theorem rule_d89de885c8e2_36 (e : Evidence) (f : String → Fact) :
    ((review check_d89de885c8e2_36 e).1 = .recorded ↔
      check_d89de885c8e2_36.verbs ≠ [] ∧ e.scope check_d89de885c8e2_36.context = .yes ∧
      e.sameSubject check_d89de885c8e2_36.subject = .yes ∧
      ∀ v ∈ check_d89de885c8e2_36.verbs, e.measure v check_d89de885c8e2_36.subject = .yes) ∧
    review check_d89de885c8e2_36 {e with outcome := f} = ((review check_d89de885c8e2_36 e).1, f check_d89de885c8e2_36.subject) :=
  ⟨recorded_iff check_d89de885c8e2_36 e, outcome_independent check_d89de885c8e2_36 e f⟩
example : tests check_d89de885c8e2_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十七条（节选）　本市支持开展长城保护修缮、科学研究等领域的国际交流与合作，鼓励利用长城资源举办中外文化交流活动，促进文明交流互鉴。
工作措施与目标分列核对
-/
def check_d89de885c8e2_37 : Rule :=
  ⟨"本市", ["支持"], "开展长城保护修缮、科学研究等领域的国际交流与合作，鼓励利用长城资源举办中外文化交流活动，促进文明交流互鉴"⟩
theorem rule_d89de885c8e2_37 (e : Evidence) (f : String → Fact) :
    ((review check_d89de885c8e2_37 e).1 = .recorded ↔
      check_d89de885c8e2_37.verbs ≠ [] ∧ e.scope check_d89de885c8e2_37.context = .yes ∧
      e.sameSubject check_d89de885c8e2_37.subject = .yes ∧
      ∀ v ∈ check_d89de885c8e2_37.verbs, e.measure v check_d89de885c8e2_37.subject = .yes) ∧
    review check_d89de885c8e2_37 {e with outcome := f} = ((review check_d89de885c8e2_37 e).1, f check_d89de885c8e2_37.subject) :=
  ⟨recorded_iff check_d89de885c8e2_37 e, outcome_independent check_d89de885c8e2_37 e f⟩
example : tests check_d89de885c8e2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第八条（节选）　市文化和旅游主管部门建立非物质文化遗产保护、保存工作专家参与机制和专家库，邀请相关领域的专家参与调查、评审、政策咨询等工作。
工作措施与目标分列核对
-/
def check_b5d83e6244aa_8 : Rule :=
  ⟨"市文化和旅游主管部门", ["建立"], "非物质文化遗产保护、保存工作专家参与机制和专家库，邀请相关领域的专家参与调查、评审、政策咨询等工作"⟩
theorem rule_b5d83e6244aa_8 (e : Evidence) (f : String → Fact) :
    ((review check_b5d83e6244aa_8 e).1 = .recorded ↔
      check_b5d83e6244aa_8.verbs ≠ [] ∧ e.scope check_b5d83e6244aa_8.context = .yes ∧
      e.sameSubject check_b5d83e6244aa_8.subject = .yes ∧
      ∀ v ∈ check_b5d83e6244aa_8.verbs, e.measure v check_b5d83e6244aa_8.subject = .yes) ∧
    review check_b5d83e6244aa_8 {e with outcome := f} = ((review check_b5d83e6244aa_8 e).1, f check_b5d83e6244aa_8.subject) :=
  ⟨recorded_iff check_b5d83e6244aa_8 e, outcome_independent check_b5d83e6244aa_8 e f⟩
example : tests check_b5d83e6244aa_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十五条（节选）　本市鼓励非物质文化遗产交流互鉴，支持举办、参加国内外非物质文化遗产宣传、展示、传播和交流活动。
工作措施与目标分列核对
-/
def check_b5d83e6244aa_55 : Rule :=
  ⟨"本市", ["鼓励"], "非物质文化遗产交流互鉴，支持举办、参加国内外非物质文化遗产宣传、展示、传播和交流活动"⟩
theorem rule_b5d83e6244aa_55 (e : Evidence) (f : String → Fact) :
    ((review check_b5d83e6244aa_55 e).1 = .recorded ↔
      check_b5d83e6244aa_55.verbs ≠ [] ∧ e.scope check_b5d83e6244aa_55.context = .yes ∧
      e.sameSubject check_b5d83e6244aa_55.subject = .yes ∧
      ∀ v ∈ check_b5d83e6244aa_55.verbs, e.measure v check_b5d83e6244aa_55.subject = .yes) ∧
    review check_b5d83e6244aa_55 {e with outcome := f} = ((review check_b5d83e6244aa_55 e).1, f check_b5d83e6244aa_55.subject) :=
  ⟨recorded_iff check_b5d83e6244aa_55 e, outcome_independent check_b5d83e6244aa_55 e f⟩
example : tests check_b5d83e6244aa_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
