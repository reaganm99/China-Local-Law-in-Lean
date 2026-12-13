import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第三条（节选）　建立健全社区（村）党组织领导下的居（村）民委员会、业主委员会、物业服务企业、业主等共同参与的住宅小区治理架构，推动在业主委员会、物业管理委员会、物业服务企业中建立党组织，发挥党建引领作用。
地方行动与政策成效分开记录
-/
def check_b8e68550ffb2_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区（村）党组织领导下的居（村）民委员会、业主委员会、物业服务企业、业主等共同参与的住宅小区治理架构，推动在业主委员会、物业管理委员会、物业服务企业中建立党组织，发挥党建引领作用"⟩
theorem rule_b8e68550ffb2_3 (e : Evidence) (f : String → Fact) :
    ((review check_b8e68550ffb2_3 e).1 = .recorded ↔
      check_b8e68550ffb2_3.verbs ≠ [] ∧ e.scope check_b8e68550ffb2_3.context = .yes ∧
      e.sameSubject check_b8e68550ffb2_3.subject = .yes ∧
      ∀ v ∈ check_b8e68550ffb2_3.verbs, e.measure v check_b8e68550ffb2_3.subject = .yes) ∧
    review check_b8e68550ffb2_3 {e with outcome := f} = ((review check_b8e68550ffb2_3 e).1, f check_b8e68550ffb2_3.subject) :=
  ⟨recorded_iff check_b8e68550ffb2_3 e, outcome_independent check_b8e68550ffb2_3 e f⟩
example : tests check_b8e68550ffb2_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十八条（节选）　本市开展儿童友好示范点建设，鼓励社区、学校、医院、公园、商场、企业等开展儿童友好建设，探索并积累儿童友好建设模式、经验，发挥示范引领作用。
地方行动与政策成效分开记录
-/
def check_d3c245e3de8e_38 : Rule :=
  ⟨"本市", ["开展"], "儿童友好示范点建设，鼓励社区、学校、医院、公园、商场、企业等开展儿童友好建设，探索并积累儿童友好建设模式、经验，发挥示范引领作用"⟩
theorem rule_d3c245e3de8e_38 (e : Evidence) (f : String → Fact) :
    ((review check_d3c245e3de8e_38 e).1 = .recorded ↔
      check_d3c245e3de8e_38.verbs ≠ [] ∧ e.scope check_d3c245e3de8e_38.context = .yes ∧
      e.sameSubject check_d3c245e3de8e_38.subject = .yes ∧
      ∀ v ∈ check_d3c245e3de8e_38.verbs, e.measure v check_d3c245e3de8e_38.subject = .yes) ∧
    review check_d3c245e3de8e_38 {e with outcome := f} = ((review check_d3c245e3de8e_38 e).1, f check_d3c245e3de8e_38.subject) :=
  ⟨recorded_iff check_d3c245e3de8e_38 e, outcome_independent check_d3c245e3de8e_38 e f⟩
example : tests check_d3c245e3de8e_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第二十二条（节选）　推进保护区矿山宕口的整治、修复，恢复宕口周围植被。
地方行动与政策成效分开记录
-/
def check_766cd8f4d8c7_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "保护区矿山宕口的整治、修复，恢复宕口周围植被"⟩
theorem rule_766cd8f4d8c7_22 (e : Evidence) (f : String → Fact) :
    ((review check_766cd8f4d8c7_22 e).1 = .recorded ↔
      check_766cd8f4d8c7_22.verbs ≠ [] ∧ e.scope check_766cd8f4d8c7_22.context = .yes ∧
      e.sameSubject check_766cd8f4d8c7_22.subject = .yes ∧
      ∀ v ∈ check_766cd8f4d8c7_22.verbs, e.measure v check_766cd8f4d8c7_22.subject = .yes) ∧
    review check_766cd8f4d8c7_22 {e with outcome := f} = ((review check_766cd8f4d8c7_22 e).1, f check_766cd8f4d8c7_22.subject) :=
  ⟨recorded_iff check_766cd8f4d8c7_22 e, outcome_independent check_766cd8f4d8c7_22 e f⟩
example : tests check_766cd8f4d8c7_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第二十九条（节选）　本市支持新能源企业参与高新技术产品、创新产品和首台（套）重大装备认定，鼓励和支持对新认定的新能源相关产品以及首台（套）重大装备的推广应用。
地方行动与政策成效分开记录
-/
def check_5e1a84009411_29 : Rule :=
  ⟨"本市", ["支持"], "新能源企业参与高新技术产品、创新产品和首台（套）重大装备认定，鼓励和支持对新认定的新能源相关产品以及首台（套）重大装备的推广应用"⟩
theorem rule_5e1a84009411_29 (e : Evidence) (f : String → Fact) :
    ((review check_5e1a84009411_29 e).1 = .recorded ↔
      check_5e1a84009411_29.verbs ≠ [] ∧ e.scope check_5e1a84009411_29.context = .yes ∧
      e.sameSubject check_5e1a84009411_29.subject = .yes ∧
      ∀ v ∈ check_5e1a84009411_29.verbs, e.measure v check_5e1a84009411_29.subject = .yes) ∧
    review check_5e1a84009411_29 {e with outcome := f} = ((review check_5e1a84009411_29 e).1, f check_5e1a84009411_29.subject) :=
  ⟨recorded_iff check_5e1a84009411_29 e, outcome_independent check_5e1a84009411_29 e f⟩
example : tests check_5e1a84009411_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十六条（节选）　本市全面实行河长制，落实河道保护管理地方主体责任，统筹推进水资源保护、水污染防治、水环境治理、水生态修复，维护河道健康生命和河道公共安全，提升河道综合功能。
地方行动与政策成效分开记录
-/
def check_9009cfd5370c_36 : Rule :=
  ⟨"本市全面", ["实行"], "河长制，落实河道保护管理地方主体责任，统筹推进水资源保护、水污染防治、水环境治理、水生态修复，维护河道健康生命和河道公共安全，提升河道综合功能"⟩
theorem rule_9009cfd5370c_36 (e : Evidence) (f : String → Fact) :
    ((review check_9009cfd5370c_36 e).1 = .recorded ↔
      check_9009cfd5370c_36.verbs ≠ [] ∧ e.scope check_9009cfd5370c_36.context = .yes ∧
      e.sameSubject check_9009cfd5370c_36.subject = .yes ∧
      ∀ v ∈ check_9009cfd5370c_36.verbs, e.measure v check_9009cfd5370c_36.subject = .yes) ∧
    review check_9009cfd5370c_36 {e with outcome := f} = ((review check_9009cfd5370c_36 e).1, f check_9009cfd5370c_36.subject) :=
  ⟨recorded_iff check_9009cfd5370c_36 e, outcome_independent check_9009cfd5370c_36 e f⟩
example : tests check_9009cfd5370c_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第八条（节选）　鼓励开展生活垃圾分类科技创新，支持生活垃圾源头减量、分类处理、资源化利用等新技术、新工艺、新材料、新装备的引进、研发与应用。
地方行动与政策成效分开记录
-/
def check_677d81819e91_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展生活垃圾分类科技创新，支持生活垃圾源头减量、分类处理、资源化利用等新技术、新工艺、新材料、新装备的引进、研发与应用"⟩
theorem rule_677d81819e91_8 (e : Evidence) (f : String → Fact) :
    ((review check_677d81819e91_8 e).1 = .recorded ↔
      check_677d81819e91_8.verbs ≠ [] ∧ e.scope check_677d81819e91_8.context = .yes ∧
      e.sameSubject check_677d81819e91_8.subject = .yes ∧
      ∀ v ∈ check_677d81819e91_8.verbs, e.measure v check_677d81819e91_8.subject = .yes) ∧
    review check_677d81819e91_8 {e with outcome := f} = ((review check_677d81819e91_8 e).1, f check_677d81819e91_8.subject) :=
  ⟨recorded_iff check_677d81819e91_8 e, outcome_independent check_677d81819e91_8 e f⟩
example : tests check_677d81819e91_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第八条（节选）　推行电梯安全责任保险，鼓励电梯生产、使用、维护保养等单位和检验检测机构投保电梯安全责任保险。
地方行动与政策成效分开记录
-/
def check_31a59af7b458_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "电梯安全责任保险，鼓励电梯生产、使用、维护保养等单位和检验检测机构投保电梯安全责任保险"⟩
theorem rule_31a59af7b458_8 (e : Evidence) (f : String → Fact) :
    ((review check_31a59af7b458_8 e).1 = .recorded ↔
      check_31a59af7b458_8.verbs ≠ [] ∧ e.scope check_31a59af7b458_8.context = .yes ∧
      e.sameSubject check_31a59af7b458_8.subject = .yes ∧
      ∀ v ∈ check_31a59af7b458_8.verbs, e.measure v check_31a59af7b458_8.subject = .yes) ∧
    review check_31a59af7b458_8 {e with outcome := f} = ((review check_31a59af7b458_8 e).1, f check_31a59af7b458_8.subject) :=
  ⟨recorded_iff check_31a59af7b458_8 e, outcome_independent check_31a59af7b458_8 e f⟩
example : tests check_31a59af7b458_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十条（节选）　本市支持常州科教城教育、科技、人才集聚区建设，深化科技体制机制改革，加快创新平台发展，开放科技资源共享，促进经科教联动、产学研结合、校所企共赢，将其建设成为开放合作、创新研发、成果转化、创业孵化、人才集聚、产业培育的高地，发挥辐射带动作用。
地方行动与政策成效分开记录
-/
def check_b13862ed2e0b_30 : Rule :=
  ⟨"本市", ["支持"], "常州科教城教育、科技、人才集聚区建设，深化科技体制机制改革，加快创新平台发展，开放科技资源共享，促进经科教联动、产学研结合、校所企共赢，将其建设成为开放合作、创新研发、成果转化、创业孵化、人才集聚、产业培育的高地，发挥辐射带动作用"⟩
theorem rule_b13862ed2e0b_30 (e : Evidence) (f : String → Fact) :
    ((review check_b13862ed2e0b_30 e).1 = .recorded ↔
      check_b13862ed2e0b_30.verbs ≠ [] ∧ e.scope check_b13862ed2e0b_30.context = .yes ∧
      e.sameSubject check_b13862ed2e0b_30.subject = .yes ∧
      ∀ v ∈ check_b13862ed2e0b_30.verbs, e.measure v check_b13862ed2e0b_30.subject = .yes) ∧
    review check_b13862ed2e0b_30 {e with outcome := f} = ((review check_b13862ed2e0b_30 e).1, f check_b13862ed2e0b_30.subject) :=
  ⟨recorded_iff check_b13862ed2e0b_30 e, outcome_independent check_b13862ed2e0b_30 e f⟩
example : tests check_b13862ed2e0b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十一条（节选）　推行道路交通事故处理心理危机干预。
地方行动与政策成效分开记录
-/
def check_924585373bff_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "道路交通事故处理心理危机干预"⟩
theorem rule_924585373bff_41 (e : Evidence) (f : String → Fact) :
    ((review check_924585373bff_41 e).1 = .recorded ↔
      check_924585373bff_41.verbs ≠ [] ∧ e.scope check_924585373bff_41.context = .yes ∧
      e.sameSubject check_924585373bff_41.subject = .yes ∧
      ∀ v ∈ check_924585373bff_41.verbs, e.measure v check_924585373bff_41.subject = .yes) ∧
    review check_924585373bff_41 {e with outcome := f} = ((review check_924585373bff_41 e).1, f check_924585373bff_41.subject) :=
  ⟨recorded_iff check_924585373bff_41 e, outcome_independent check_924585373bff_41 e f⟩
example : tests check_924585373bff_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
