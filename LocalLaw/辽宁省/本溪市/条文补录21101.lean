import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十六条（节选）　市、自治县（区）人民政府要公开投资目录和许可程序，保护中小企业依法参与市场公平竞争的权利。
地方治理明确措施的记录
-/
def check_3f46e00aabba_26 : Rule :=
  ⟨"市、自治县（区）人民政府要公开投资目录和许可程序，", ["保护"], "中小企业依法参与市场公平竞争的权利"⟩
theorem rule_3f46e00aabba_26 (e : Evidence) (f : String → Fact) :
    ((review check_3f46e00aabba_26 e).1 = .recorded ↔
      check_3f46e00aabba_26.verbs ≠ [] ∧ e.scope check_3f46e00aabba_26.context = .yes ∧
      e.sameSubject check_3f46e00aabba_26.subject = .yes ∧
      ∀ v ∈ check_3f46e00aabba_26.verbs, e.measure v check_3f46e00aabba_26.subject = .yes) ∧
    review check_3f46e00aabba_26 {e with outcome := f} = ((review check_3f46e00aabba_26 e).1, f check_3f46e00aabba_26.subject) :=
  ⟨recorded_iff check_3f46e00aabba_26 e, outcome_independent check_3f46e00aabba_26 e f⟩
example : tests check_3f46e00aabba_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第一条（节选）　为减轻公共场所吸烟危害，保障人体健康，保持公共场所环境卫生，预防火灾，根据《辽宁省爱国卫生管理条例》，结合本市实际制定本规定。
地方治理明确措施的记录
-/
def check_00c9a1bca066_1 : Rule :=
  ⟨"为减轻公共场所吸烟危害，", ["保障"], "人体健康"⟩
theorem rule_00c9a1bca066_1 (e : Evidence) (f : String → Fact) :
    ((review check_00c9a1bca066_1 e).1 = .recorded ↔
      check_00c9a1bca066_1.verbs ≠ [] ∧ e.scope check_00c9a1bca066_1.context = .yes ∧
      e.sameSubject check_00c9a1bca066_1.subject = .yes ∧
      ∀ v ∈ check_00c9a1bca066_1.verbs, e.measure v check_00c9a1bca066_1.subject = .yes) ∧
    review check_00c9a1bca066_1 {e with outcome := f} = ((review check_00c9a1bca066_1 e).1, f check_00c9a1bca066_1.subject) :=
  ⟨recorded_iff check_00c9a1bca066_1 e, outcome_independent check_00c9a1bca066_1 e f⟩
example : tests check_00c9a1bca066_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第四条（节选）　森林采伐更新要贯彻“以营林为基础，普遍护林，大力造林，采育结合，永续利用”的林业建设方针，执行森林经营方案，实行限额采伐，发挥森林的生态效益、经济效益和社会效益。
地方治理明确措施的记录
-/
def check_fcf47e6b22a1_4 : Rule :=
  ⟨"森林采伐更新要贯彻“以营林为基础，普遍护林，大力造林，采育结合，永续利用”的林业建设方针，", ["执行"], "森林经营方案"⟩
theorem rule_fcf47e6b22a1_4 (e : Evidence) (f : String → Fact) :
    ((review check_fcf47e6b22a1_4 e).1 = .recorded ↔
      check_fcf47e6b22a1_4.verbs ≠ [] ∧ e.scope check_fcf47e6b22a1_4.context = .yes ∧
      e.sameSubject check_fcf47e6b22a1_4.subject = .yes ∧
      ∀ v ∈ check_fcf47e6b22a1_4.verbs, e.measure v check_fcf47e6b22a1_4.subject = .yes) ∧
    review check_fcf47e6b22a1_4 {e with outcome := f} = ((review check_fcf47e6b22a1_4 e).1, f check_fcf47e6b22a1_4.subject) :=
  ⟨recorded_iff check_fcf47e6b22a1_4 e, outcome_independent check_fcf47e6b22a1_4 e f⟩
example : tests check_fcf47e6b22a1_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十八条（节选）　设有殡仪服务中心（站）的地区，提倡在殡仪服务中心（站）举办殡仪活动。
鼓励和支持措施的记录
-/
def check_8e4aec44149c_28 : Rule :=
  ⟨"设有殡仪服务中心（站）的地区，", ["提倡"], "在殡仪服务中心（站）举办殡仪活动"⟩
theorem rule_8e4aec44149c_28 (e : Evidence) (f : String → Fact) :
    ((review check_8e4aec44149c_28 e).1 = .recorded ↔
      check_8e4aec44149c_28.verbs ≠ [] ∧ e.scope check_8e4aec44149c_28.context = .yes ∧
      e.sameSubject check_8e4aec44149c_28.subject = .yes ∧
      ∀ v ∈ check_8e4aec44149c_28.verbs, e.measure v check_8e4aec44149c_28.subject = .yes) ∧
    review check_8e4aec44149c_28 {e with outcome := f} = ((review check_8e4aec44149c_28 e).1, f check_8e4aec44149c_28.subject) :=
  ⟨recorded_iff check_8e4aec44149c_28 e, outcome_independent check_8e4aec44149c_28 e f⟩
example : tests check_8e4aec44149c_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十三条（节选）　整治农村人居环境，实施农村生活垃圾治理和村庄清洁工程，防治畜禽养殖污染，实施农村改厕，建设美丽宜居乡村。
地方治理明确措施的记录
-/
def check_bc8565d3c73d_23 : Rule :=
  ⟨"整治农村人居环境，", ["实施"], "农村生活垃圾治理和村庄清洁工程"⟩
theorem rule_bc8565d3c73d_23 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_23 e).1 = .recorded ↔
      check_bc8565d3c73d_23.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_23.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_23.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_23.verbs, e.measure v check_bc8565d3c73d_23.subject = .yes) ∧
    review check_bc8565d3c73d_23 {e with outcome := f} = ((review check_bc8565d3c73d_23 e).1, f check_bc8565d3c73d_23.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_23 e, outcome_independent check_bc8565d3c73d_23 e f⟩
example : tests check_bc8565d3c73d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十条（节选）　编制自然资源资产负债表，实行自然资源资产和环境责任离任审计，建立追责制度。
地方治理明确措施的记录
-/
def check_bc8565d3c73d_50 : Rule :=
  ⟨"编制自然资源资产负债表，", ["实行"], "自然资源资产和环境责任离任审计"⟩
theorem rule_bc8565d3c73d_50 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_50 e).1 = .recorded ↔
      check_bc8565d3c73d_50.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_50.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_50.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_50.verbs, e.measure v check_bc8565d3c73d_50.subject = .yes) ∧
    review check_bc8565d3c73d_50 {e with outcome := f} = ((review check_bc8565d3c73d_50 e).1, f check_bc8565d3c73d_50.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_50 e, outcome_independent check_bc8565d3c73d_50 e f⟩
example : tests check_bc8565d3c73d_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十一条（节选）　依托科研院所和高等院校，组建专家委员会，建立生态立市智库，为科学决策提供智力支持。
地方治理明确措施的记录
-/
def check_bc8565d3c73d_51 : Rule :=
  ⟨"依托科研院所和高等院校，组建专家委员会，", ["建立"], "生态立市智库"⟩
theorem rule_bc8565d3c73d_51 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_51 e).1 = .recorded ↔
      check_bc8565d3c73d_51.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_51.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_51.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_51.verbs, e.measure v check_bc8565d3c73d_51.subject = .yes) ∧
    review check_bc8565d3c73d_51 {e with outcome := f} = ((review check_bc8565d3c73d_51 e).1, f check_bc8565d3c73d_51.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_51 e, outcome_independent check_bc8565d3c73d_51 e f⟩
example : tests check_bc8565d3c73d_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十二条（节选）　各级人民政府应采用现代科学技术和科学管理方法，推进城市基础设施、文化教育、医疗卫生、交通通讯、资源利用、生态和环境保护、灾害监测和防御等方面科学技术的发展和提高。
地方治理明确措施的记录
-/
def check_01507dc4aa16_12 : Rule :=
  ⟨"各级人民政府应采用现代科学技术和科学管理方法，", ["推进"], "城市基础设施、文化教育、医疗卫生、交通通讯、资源利用、生态和环境保护、灾害监测和防御等方面科学技术的发展和提高"⟩
theorem rule_01507dc4aa16_12 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_12 e).1 = .recorded ↔
      check_01507dc4aa16_12.verbs ≠ [] ∧ e.scope check_01507dc4aa16_12.context = .yes ∧
      e.sameSubject check_01507dc4aa16_12.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_12.verbs, e.measure v check_01507dc4aa16_12.subject = .yes) ∧
    review check_01507dc4aa16_12 {e with outcome := f} = ((review check_01507dc4aa16_12 e).1, f check_01507dc4aa16_12.subject) :=
  ⟨recorded_iff check_01507dc4aa16_12 e, outcome_independent check_01507dc4aa16_12 e f⟩
example : tests check_01507dc4aa16_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十六条（节选）　各级人民政府应鼓励引导企业从事高新技术产品开发、生产和经营，建立符合国际规范的管理制度，生产符合国际标准的高新技术产品，参与国际市场竞争，推进高新技术产业的国际化。
鼓励和支持措施的记录
-/
def check_01507dc4aa16_16 : Rule :=
  ⟨"各级人民政府应", ["鼓励"], "引导企业从事高新技术产品开发、生产和经营"⟩
theorem rule_01507dc4aa16_16 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_16 e).1 = .recorded ↔
      check_01507dc4aa16_16.verbs ≠ [] ∧ e.scope check_01507dc4aa16_16.context = .yes ∧
      e.sameSubject check_01507dc4aa16_16.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_16.verbs, e.measure v check_01507dc4aa16_16.subject = .yes) ∧
    review check_01507dc4aa16_16 {e with outcome := f} = ((review check_01507dc4aa16_16 e).1, f check_01507dc4aa16_16.subject) :=
  ⟨recorded_iff check_01507dc4aa16_16 e, outcome_independent check_01507dc4aa16_16 e f⟩
example : tests check_01507dc4aa16_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十七条（节选）　各级人民政府应鼓励研究开发机构、大专院校、其他组织和公民，依法创办高新技术企业，跟踪国际先进水平，开展超前性应用研究和开发研究，引进和吸收高新技术。
鼓励和支持措施的记录
-/
def check_01507dc4aa16_17 : Rule :=
  ⟨"各级人民政府应", ["鼓励"], "研究开发机构、大专院校、其他组织和公民"⟩
theorem rule_01507dc4aa16_17 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_17 e).1 = .recorded ↔
      check_01507dc4aa16_17.verbs ≠ [] ∧ e.scope check_01507dc4aa16_17.context = .yes ∧
      e.sameSubject check_01507dc4aa16_17.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_17.verbs, e.measure v check_01507dc4aa16_17.subject = .yes) ∧
    review check_01507dc4aa16_17 {e with outcome := f} = ((review check_01507dc4aa16_17 e).1, f check_01507dc4aa16_17.subject) :=
  ⟨recorded_iff check_01507dc4aa16_17 e, outcome_independent check_01507dc4aa16_17 e f⟩
example : tests check_01507dc4aa16_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十二条（节选）　各级人民政府应鼓励并支持开展国际间的科学技术合作与交流，发展技术贸易，对在国际市场上具有竞争和创汇能力的技术开发项目、产品，按有关规定给予优惠待遇。
地方治理明确措施的记录
-/
def check_01507dc4aa16_22 : Rule :=
  ⟨"各级人民政府应鼓励并支持开展国际间的科学技术合作与交流，", ["发展"], "技术贸易"⟩
theorem rule_01507dc4aa16_22 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_22 e).1 = .recorded ↔
      check_01507dc4aa16_22.verbs ≠ [] ∧ e.scope check_01507dc4aa16_22.context = .yes ∧
      e.sameSubject check_01507dc4aa16_22.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_22.verbs, e.measure v check_01507dc4aa16_22.subject = .yes) ∧
    review check_01507dc4aa16_22 {e with outcome := f} = ((review check_01507dc4aa16_22 e).1, f check_01507dc4aa16_22.subject) :=
  ⟨recorded_iff check_01507dc4aa16_22 e, outcome_independent check_01507dc4aa16_22 e f⟩
example : tests check_01507dc4aa16_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十三条（节选）　企业引进国外先进技术应同国内科学技术攻关相结合，要重视专利技术和技术软件的引进，并在消化与吸收的基础上创新，促进产品结构和技术结构的调整与优化。
地方治理明确措施的记录
-/
def check_01507dc4aa16_23 : Rule :=
  ⟨"企业引进国外先进技术应同国内科学技术攻关相结合，要重视专利技术和技术软件的引进，并在消化与吸收的基础上创新，", ["促进"], "产品结构和技术结构的调整与优化"⟩
theorem rule_01507dc4aa16_23 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_23 e).1 = .recorded ↔
      check_01507dc4aa16_23.verbs ≠ [] ∧ e.scope check_01507dc4aa16_23.context = .yes ∧
      e.sameSubject check_01507dc4aa16_23.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_23.verbs, e.measure v check_01507dc4aa16_23.subject = .yes) ∧
    review check_01507dc4aa16_23 {e with outcome := f} = ((review check_01507dc4aa16_23 e).1, f check_01507dc4aa16_23.subject) :=
  ⟨recorded_iff check_01507dc4aa16_23 e, outcome_independent check_01507dc4aa16_23 e f⟩
example : tests check_01507dc4aa16_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十六条（节选）　各级人民政府应重视和支持科学技术信息及技术经济信息研究，建立科学技术成果、专利和信息的数据库，开展网络化服务，发展信息产业。
地方治理明确措施的记录
-/
def check_01507dc4aa16_26 : Rule :=
  ⟨"各级人民政府应重视和支持科学技术信息及技术经济信息研究，", ["建立"], "科学技术成果、专利和信息的数据库"⟩
theorem rule_01507dc4aa16_26 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_26 e).1 = .recorded ↔
      check_01507dc4aa16_26.verbs ≠ [] ∧ e.scope check_01507dc4aa16_26.context = .yes ∧
      e.sameSubject check_01507dc4aa16_26.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_26.verbs, e.measure v check_01507dc4aa16_26.subject = .yes) ∧
    review check_01507dc4aa16_26 {e with outcome := f} = ((review check_01507dc4aa16_26 e).1, f check_01507dc4aa16_26.subject) :=
  ⟨recorded_iff check_01507dc4aa16_26 e, outcome_independent check_01507dc4aa16_26 e f⟩
example : tests check_01507dc4aa16_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
