import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_2a43a59234a9_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_2a43a59234a9_3 (e : Evidence) (f : String → Fact) :
    ((review check_2a43a59234a9_3 e).1 = .recorded ↔
      check_2a43a59234a9_3.verbs ≠ [] ∧ e.scope check_2a43a59234a9_3.context = .yes ∧
      e.sameSubject check_2a43a59234a9_3.subject = .yes ∧
      ∀ v ∈ check_2a43a59234a9_3.verbs, e.measure v check_2a43a59234a9_3.subject = .yes) ∧
    review check_2a43a59234a9_3 {e with outcome := f} = ((review check_2a43a59234a9_3 e).1, f check_2a43a59234a9_3.subject) :=
  ⟨recorded_iff check_2a43a59234a9_3 e, outcome_independent check_2a43a59234a9_3 e f⟩
example : tests check_2a43a59234a9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十三条（节选）　支持发展适宜老年人的中医药技术、方法和中医药特色医养康养结合机构，支持中医医疗和预防保健延伸到社区，为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，鼓励中医医疗机构开展养老、康复、护理、养生专业服务。
地方行动与政策成效分开记录
-/
def check_314241a8136c_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "发展适宜老年人的中医药技术、方法和中医药特色医养康养结合机构，支持中医医疗和预防保健延伸到社区，为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，鼓励中医医疗机构开展养老、康复、护理、养生专业服务"⟩
theorem rule_314241a8136c_33 (e : Evidence) (f : String → Fact) :
    ((review check_314241a8136c_33 e).1 = .recorded ↔
      check_314241a8136c_33.verbs ≠ [] ∧ e.scope check_314241a8136c_33.context = .yes ∧
      e.sameSubject check_314241a8136c_33.subject = .yes ∧
      ∀ v ∈ check_314241a8136c_33.verbs, e.measure v check_314241a8136c_33.subject = .yes) ∧
    review check_314241a8136c_33 {e with outcome := f} = ((review check_314241a8136c_33 e).1, f check_314241a8136c_33.subject) :=
  ⟨recorded_iff check_314241a8136c_33 e, outcome_independent check_314241a8136c_33 e f⟩
example : tests check_314241a8136c_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第九条（节选）　建立自然资源和地理空间数据库，采用先进科学技术，合理开发利用地上地下空间，创新管理模式，增强城乡规划的科学性、前瞻性，提高规划制定、实施和监督管理的水平和效能。
地方行动与政策成效分开记录
-/
def check_56aa018d56cd_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "自然资源和地理空间数据库，采用先进科学技术，合理开发利用地上地下空间，创新管理模式，增强城乡规划的科学性、前瞻性，提高规划制定、实施和监督管理的水平和效能"⟩
theorem rule_56aa018d56cd_9 (e : Evidence) (f : String → Fact) :
    ((review check_56aa018d56cd_9 e).1 = .recorded ↔
      check_56aa018d56cd_9.verbs ≠ [] ∧ e.scope check_56aa018d56cd_9.context = .yes ∧
      e.sameSubject check_56aa018d56cd_9.subject = .yes ∧
      ∀ v ∈ check_56aa018d56cd_9.verbs, e.measure v check_56aa018d56cd_9.subject = .yes) ∧
    review check_56aa018d56cd_9 {e with outcome := f} = ((review check_56aa018d56cd_9 e).1, f check_56aa018d56cd_9.subject) :=
  ⟨recorded_iff check_56aa018d56cd_9 e, outcome_independent check_56aa018d56cd_9 e f⟩
example : tests check_56aa018d56cd_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十一条（节选）　鼓励为老年人、未成年人、残疾人、优抚对象、突发事件的受难者以及其他需要帮助的社会群体和个人提供志愿服务。
地方行动与政策成效分开记录
-/
def check_1c29325dfb70_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "为老年人、未成年人、残疾人、优抚对象、突发事件的受难者以及其他需要帮助的社会群体和个人提供志愿服务"⟩
theorem rule_1c29325dfb70_21 (e : Evidence) (f : String → Fact) :
    ((review check_1c29325dfb70_21 e).1 = .recorded ↔
      check_1c29325dfb70_21.verbs ≠ [] ∧ e.scope check_1c29325dfb70_21.context = .yes ∧
      e.sameSubject check_1c29325dfb70_21.subject = .yes ∧
      ∀ v ∈ check_1c29325dfb70_21.verbs, e.measure v check_1c29325dfb70_21.subject = .yes) ∧
    review check_1c29325dfb70_21 {e with outcome := f} = ((review check_1c29325dfb70_21 e).1, f check_1c29325dfb70_21.subject) :=
  ⟨recorded_iff check_1c29325dfb70_21 e, outcome_independent check_1c29325dfb70_21 e f⟩
example : tests check_1c29325dfb70_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十四条（节选）　建立城乡居民基本医疗保险风险储备金。
地方行动与政策成效分开记录
-/
def check_b32455d340b4_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "城乡居民基本医疗保险风险储备金"⟩
theorem rule_b32455d340b4_24 (e : Evidence) (f : String → Fact) :
    ((review check_b32455d340b4_24 e).1 = .recorded ↔
      check_b32455d340b4_24.verbs ≠ [] ∧ e.scope check_b32455d340b4_24.context = .yes ∧
      e.sameSubject check_b32455d340b4_24.subject = .yes ∧
      ∀ v ∈ check_b32455d340b4_24.verbs, e.measure v check_b32455d340b4_24.subject = .yes) ∧
    review check_b32455d340b4_24 {e with outcome := f} = ((review check_b32455d340b4_24 e).1, f check_b32455d340b4_24.subject) :=
  ⟨recorded_iff check_b32455d340b4_24 e, outcome_independent check_b32455d340b4_24 e f⟩
example : tests check_b32455d340b4_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十二条（节选）　积极推进社会医疗保险支付方式改革，引导定点医疗机构合理控制医疗费用，提高社会医疗保险基金使用效率。
地方行动与政策成效分开记录
-/
def check_b32455d340b4_32 : Rule :=
  ⟨"积极", ["推进"], "社会医疗保险支付方式改革，引导定点医疗机构合理控制医疗费用，提高社会医疗保险基金使用效率"⟩
theorem rule_b32455d340b4_32 (e : Evidence) (f : String → Fact) :
    ((review check_b32455d340b4_32 e).1 = .recorded ↔
      check_b32455d340b4_32.verbs ≠ [] ∧ e.scope check_b32455d340b4_32.context = .yes ∧
      e.sameSubject check_b32455d340b4_32.subject = .yes ∧
      ∀ v ∈ check_b32455d340b4_32.verbs, e.measure v check_b32455d340b4_32.subject = .yes) ∧
    review check_b32455d340b4_32 {e with outcome := f} = ((review check_b32455d340b4_32 e).1, f check_b32455d340b4_32.subject) :=
  ⟨recorded_iff check_b32455d340b4_32 e, outcome_independent check_b32455d340b4_32 e f⟩
example : tests check_b32455d340b4_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第四条（节选）　完善高效、协同、开放的创新体系，推进区域创新体系建设，加强基础研究、应用研究和成果转化融通发展，构建以应用基础研究、技术创新、成果转化、科技金融、人才支撑为重点的创新链，推进产业创新集群融合发展。
地方行动与政策成效分开记录
-/
def check_9a320f1e1525_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "高效、协同、开放的创新体系，推进区域创新体系建设，加强基础研究、应用研究和成果转化融通发展，构建以应用基础研究、技术创新、成果转化、科技金融、人才支撑为重点的创新链，推进产业创新集群融合发展"⟩
theorem rule_9a320f1e1525_4 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_4 e).1 = .recorded ↔
      check_9a320f1e1525_4.verbs ≠ [] ∧ e.scope check_9a320f1e1525_4.context = .yes ∧
      e.sameSubject check_9a320f1e1525_4.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_4.verbs, e.measure v check_9a320f1e1525_4.subject = .yes) ∧
    review check_9a320f1e1525_4 {e with outcome := f} = ((review check_9a320f1e1525_4 e).1, f check_9a320f1e1525_4.subject) :=
  ⟨recorded_iff check_9a320f1e1525_4 e, outcome_independent check_9a320f1e1525_4 e f⟩
example : tests check_9a320f1e1525_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十条（节选）　健全科技安全治理体系，提升科技安全风险防范能力，强化重点创新链、产业链安全管理和保障。
地方行动与政策成效分开记录
-/
def check_9a320f1e1525_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "科技安全治理体系，提升科技安全风险防范能力，强化重点创新链、产业链安全管理和保障"⟩
theorem rule_9a320f1e1525_10 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_10 e).1 = .recorded ↔
      check_9a320f1e1525_10.verbs ≠ [] ∧ e.scope check_9a320f1e1525_10.context = .yes ∧
      e.sameSubject check_9a320f1e1525_10.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_10.verbs, e.measure v check_9a320f1e1525_10.subject = .yes) ∧
    review check_9a320f1e1525_10 {e with outcome := f} = ((review check_9a320f1e1525_10 e).1, f check_9a320f1e1525_10.subject) :=
  ⟨recorded_iff check_9a320f1e1525_10 e, outcome_independent check_9a320f1e1525_10 e f⟩
example : tests check_9a320f1e1525_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十一条（节选）　加强科学技术普及工作，支持专业科普场馆和特色科普示范基地建设，开展多种形式的科普活动，提高全民特别是青少年的科学文化素质。
地方行动与政策成效分开记录
-/
def check_9a320f1e1525_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "科学技术普及工作，支持专业科普场馆和特色科普示范基地建设，开展多种形式的科普活动，提高全民特别是青少年的科学文化素质"⟩
theorem rule_9a320f1e1525_11 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_11 e).1 = .recorded ↔
      check_9a320f1e1525_11.verbs ≠ [] ∧ e.scope check_9a320f1e1525_11.context = .yes ∧
      e.sameSubject check_9a320f1e1525_11.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_11.verbs, e.measure v check_9a320f1e1525_11.subject = .yes) ∧
    review check_9a320f1e1525_11 {e with outcome := f} = ((review check_9a320f1e1525_11 e).1, f check_9a320f1e1525_11.subject) :=
  ⟨recorded_iff check_9a320f1e1525_11 e, outcome_independent check_9a320f1e1525_11 e f⟩
example : tests check_9a320f1e1525_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十二条（节选）　建立健全重点突出和梯次完善的科技型企业培育体系，推动构建以科技型中小企业为基础，以高新技术企业为主体，以专精特新企业等为标杆的科技企业梯队，培育具有影响力和竞争力的科技领军企业。
地方行动与政策成效分开记录
-/
def check_9a320f1e1525_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "重点突出和梯次完善的科技型企业培育体系，推动构建以科技型中小企业为基础，以高新技术企业为主体，以专精特新企业等为标杆的科技企业梯队，培育具有影响力和竞争力的科技领军企业"⟩
theorem rule_9a320f1e1525_22 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_22 e).1 = .recorded ↔
      check_9a320f1e1525_22.verbs ≠ [] ∧ e.scope check_9a320f1e1525_22.context = .yes ∧
      e.sameSubject check_9a320f1e1525_22.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_22.verbs, e.measure v check_9a320f1e1525_22.subject = .yes) ∧
    review check_9a320f1e1525_22 {e with outcome := f} = ((review check_9a320f1e1525_22 e).1, f check_9a320f1e1525_22.subject) :=
  ⟨recorded_iff check_9a320f1e1525_22 e, outcome_independent check_9a320f1e1525_22 e f⟩
example : tests check_9a320f1e1525_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十五条（节选）　鼓励和支持科学技术研究开发机构、高等学校、企业、社会组织等投资兴办科技企业孵化器、众创空间等创新创业载体。
同一事项的两项地方行动记录
-/
def check_9a320f1e1525_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "科学技术研究开发机构、高等学校、企业、社会组织等投资兴办科技企业孵化器、众创空间等创新创业载体"⟩
theorem rule_9a320f1e1525_25 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_25 e).1 = .recorded ↔
      check_9a320f1e1525_25.verbs ≠ [] ∧ e.scope check_9a320f1e1525_25.context = .yes ∧
      e.sameSubject check_9a320f1e1525_25.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_25.verbs, e.measure v check_9a320f1e1525_25.subject = .yes) ∧
    review check_9a320f1e1525_25 {e with outcome := f} = ((review check_9a320f1e1525_25 e).1, f check_9a320f1e1525_25.subject) :=
  ⟨recorded_iff check_9a320f1e1525_25 e, outcome_independent check_9a320f1e1525_25 e f⟩
example : tests check_9a320f1e1525_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十一条（节选）　实行科学技术人员分类评价制度，完善科学技术人员评价体系。
地方行动与政策成效分开记录
-/
def check_9a320f1e1525_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "科学技术人员分类评价制度，完善科学技术人员评价体系"⟩
theorem rule_9a320f1e1525_31 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_31 e).1 = .recorded ↔
      check_9a320f1e1525_31.verbs ≠ [] ∧ e.scope check_9a320f1e1525_31.context = .yes ∧
      e.sameSubject check_9a320f1e1525_31.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_31.verbs, e.measure v check_9a320f1e1525_31.subject = .yes) ∧
    review check_9a320f1e1525_31 {e with outcome := f} = ((review check_9a320f1e1525_31 e).1, f check_9a320f1e1525_31.subject) :=
  ⟨recorded_iff check_9a320f1e1525_31 e, outcome_independent check_9a320f1e1525_31 e f⟩
example : tests check_9a320f1e1525_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十五条（节选）　加强国际科技创新交流合作，营造开放包容、互惠共享的合作环境，鼓励和支持各类创新主体开展国际科技合作与交流，建设国际科技创新合作平台，开展联合研发、国际技术转移，深化国际科技人才培养。
地方行动与政策成效分开记录
-/
def check_9a320f1e1525_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "国际科技创新交流合作，营造开放包容、互惠共享的合作环境，鼓励和支持各类创新主体开展国际科技合作与交流，建设国际科技创新合作平台，开展联合研发、国际技术转移，深化国际科技人才培养"⟩
theorem rule_9a320f1e1525_35 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_35 e).1 = .recorded ↔
      check_9a320f1e1525_35.verbs ≠ [] ∧ e.scope check_9a320f1e1525_35.context = .yes ∧
      e.sameSubject check_9a320f1e1525_35.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_35.verbs, e.measure v check_9a320f1e1525_35.subject = .yes) ∧
    review check_9a320f1e1525_35 {e with outcome := f} = ((review check_9a320f1e1525_35 e).1, f check_9a320f1e1525_35.subject) :=
  ⟨recorded_iff check_9a320f1e1525_35 e, outcome_independent check_9a320f1e1525_35 e f⟩
example : tests check_9a320f1e1525_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十二条（节选）　鼓励和支持开发应用太阳能、风能、水能、地热能、生物质能等清洁能源、新能源和可再生能源。
同一事项的两项地方行动记录
-/
def check_961704906fb9_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "开发应用太阳能、风能、水能、地热能、生物质能等清洁能源、新能源和可再生能源"⟩
theorem rule_961704906fb9_32 (e : Evidence) (f : String → Fact) :
    ((review check_961704906fb9_32 e).1 = .recorded ↔
      check_961704906fb9_32.verbs ≠ [] ∧ e.scope check_961704906fb9_32.context = .yes ∧
      e.sameSubject check_961704906fb9_32.subject = .yes ∧
      ∀ v ∈ check_961704906fb9_32.verbs, e.measure v check_961704906fb9_32.subject = .yes) ∧
    review check_961704906fb9_32 {e with outcome := f} = ((review check_961704906fb9_32 e).1, f check_961704906fb9_32.subject) :=
  ⟨recorded_iff check_961704906fb9_32 e, outcome_independent check_961704906fb9_32 e f⟩
example : tests check_961704906fb9_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
