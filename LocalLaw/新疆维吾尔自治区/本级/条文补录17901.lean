import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十二条（节选）　支持自贸试验区扩大周边国家优质农产品和食品进口，探索开展进口大麦加工为饲用芽苗的闭环监管，扩大周边国家特色中药材等进口贸易。
制度和政策行动的记录与成效分核
-/
def check_c8ed213a6287_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区扩大周边国家优质农产品和食品进口，探索开展进口大麦加工为饲用芽苗的闭环监管，扩大周边国家特色中药材等进口贸易"⟩
theorem rule_c8ed213a6287_22 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_22 e).1 = .recorded ↔
      check_c8ed213a6287_22.verbs ≠ [] ∧ e.scope check_c8ed213a6287_22.context = .yes ∧
      e.sameSubject check_c8ed213a6287_22.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_22.verbs, e.measure v check_c8ed213a6287_22.subject = .yes) ∧
    review check_c8ed213a6287_22 {e with outcome := f} = ((review check_c8ed213a6287_22 e).1, f check_c8ed213a6287_22.subject) :=
  ⟨recorded_iff check_c8ed213a6287_22 e, outcome_independent check_c8ed213a6287_22 e f⟩
example : tests check_c8ed213a6287_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十七条（节选）　支持自贸试验区开展内外贸一体化先行先试，鼓励企业统筹开展国际贸易和国内贸易，构建特色产品全产业链标准体系，形成以技术、品牌、质量、服务为核心的竞争优势。
制度和政策行动的记录与成效分核
-/
def check_c8ed213a6287_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区开展内外贸一体化先行先试，鼓励企业统筹开展国际贸易和国内贸易，构建特色产品全产业链标准体系，形成以技术、品牌、质量、服务为核心的竞争优势"⟩
theorem rule_c8ed213a6287_27 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_27 e).1 = .recorded ↔
      check_c8ed213a6287_27.verbs ≠ [] ∧ e.scope check_c8ed213a6287_27.context = .yes ∧
      e.sameSubject check_c8ed213a6287_27.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_27.verbs, e.measure v check_c8ed213a6287_27.subject = .yes) ∧
    review check_c8ed213a6287_27 {e with outcome := f} = ((review check_c8ed213a6287_27 e).1, f check_c8ed213a6287_27.subject) :=
  ⟨recorded_iff check_c8ed213a6287_27 e, outcome_independent check_c8ed213a6287_27 e f⟩
example : tests check_c8ed213a6287_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十五条（节选）　鼓励自贸试验区与共建“一带一路”国家金融机构创新合作方式、深化交流合作，优化自贸试验区内相关账户的使用政策，支持自贸试验区内金融机构推广境外机构境内银行账户、外币离岸账户业务，支持中哈霍尔果斯国际边境合作中心（以下简称合作中心）提高跨境人民币创新账户的便利化水平。
制度和政策行动的记录与成效分核
-/
def check_c8ed213a6287_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "自贸试验区与共建“一带一路”国家金融机构创新合作方式、深化交流合作，优化自贸试验区内相关账户的使用政策，支持自贸试验区内金融机构推广境外机构境内银行账户、外币离岸账户业务，支持中哈霍尔果斯国际边境合作中心（以下简称合作中心）提高跨境人民币创新账户的便利化水平"⟩
theorem rule_c8ed213a6287_35 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_35 e).1 = .recorded ↔
      check_c8ed213a6287_35.verbs ≠ [] ∧ e.scope check_c8ed213a6287_35.context = .yes ∧
      e.sameSubject check_c8ed213a6287_35.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_35.verbs, e.measure v check_c8ed213a6287_35.subject = .yes) ∧
    review check_c8ed213a6287_35 {e with outcome := f} = ((review check_c8ed213a6287_35 e).1, f check_c8ed213a6287_35.subject) :=
  ⟨recorded_iff check_c8ed213a6287_35 e, outcome_independent check_c8ed213a6287_35 e f⟩
example : tests check_c8ed213a6287_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十七条（节选）　支持自贸试验区加强与周边国家和地区开展合格评定国际合作，鼓励认证检测检验机构参与国际合作交流，推动合格评定结果互信互认。
制度和政策行动的记录与成效分核
-/
def check_c8ed213a6287_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区加强与周边国家和地区开展合格评定国际合作，鼓励认证检测检验机构参与国际合作交流，推动合格评定结果互信互认"⟩
theorem rule_c8ed213a6287_47 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_47 e).1 = .recorded ↔
      check_c8ed213a6287_47.verbs ≠ [] ∧ e.scope check_c8ed213a6287_47.context = .yes ∧
      e.sameSubject check_c8ed213a6287_47.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_47.verbs, e.measure v check_c8ed213a6287_47.subject = .yes) ∧
    review check_c8ed213a6287_47 {e with outcome := f} = ((review check_c8ed213a6287_47 e).1, f check_c8ed213a6287_47.subject) :=
  ⟨recorded_iff check_c8ed213a6287_47 e, outcome_independent check_c8ed213a6287_47 e f⟩
example : tests check_c8ed213a6287_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十八条（节选）　鼓励自贸试验区与共建“一带一路”国家合作，研究制定医药产品国际注册标准，促进监管协同。
制度和政策行动的记录与成效分核
-/
def check_c8ed213a6287_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "自贸试验区与共建“一带一路”国家合作，研究制定医药产品国际注册标准，促进监管协同"⟩
theorem rule_c8ed213a6287_48 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_48 e).1 = .recorded ↔
      check_c8ed213a6287_48.verbs ≠ [] ∧ e.scope check_c8ed213a6287_48.context = .yes ∧
      e.sameSubject check_c8ed213a6287_48.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_48.verbs, e.measure v check_c8ed213a6287_48.subject = .yes) ∧
    review check_c8ed213a6287_48 {e with outcome := f} = ((review check_c8ed213a6287_48 e).1, f check_c8ed213a6287_48.subject) :=
  ⟨recorded_iff check_c8ed213a6287_48 e, outcome_independent check_c8ed213a6287_48 e f⟩
example : tests check_c8ed213a6287_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第四条（节选）　开发区的规划、建设、发展和管理，坚持政策引导、市场运作，重点突破、分步实施，内引外联、产业驱动，生态优先、统筹协调，创新机制、融合发展的原则，按照封闭式管理、开放式运营、自主式开发、一站式服务机制运行。
制度和政策行动的记录与成效分核
-/
def check_71aceb39468a_4 : Rule :=
  ⟨"开发区的规划、建设、发展和管理，", ["坚持"], "政策引导、市场运作，重点突破、分步实施，内引外联、产业驱动，生态优先、统筹协调，创新机制、融合发展的原则，按照封闭式管理、开放式运营、自主式开发、一站式服务机制运行"⟩
theorem rule_71aceb39468a_4 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_4 e).1 = .recorded ↔
      check_71aceb39468a_4.verbs ≠ [] ∧ e.scope check_71aceb39468a_4.context = .yes ∧
      e.sameSubject check_71aceb39468a_4.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_4.verbs, e.measure v check_71aceb39468a_4.subject = .yes) ∧
    review check_71aceb39468a_4 {e with outcome := f} = ((review check_71aceb39468a_4 e).1, f check_71aceb39468a_4.subject) :=
  ⟨recorded_iff check_71aceb39468a_4 e, outcome_independent check_71aceb39468a_4 e f⟩
example : tests check_71aceb39468a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十八条（节选）　开发区创建国家级高新技术产业园区和中亚科技合作平台，推进高新技术成果转化和产业发展。
制度和政策行动的记录与成效分核
-/
def check_71aceb39468a_28 : Rule :=
  ⟨"开发区创建国家级高新技术产业园区和中亚科技合作平台，", ["推进"], "高新技术成果转化和产业发展"⟩
theorem rule_71aceb39468a_28 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_28 e).1 = .recorded ↔
      check_71aceb39468a_28.verbs ≠ [] ∧ e.scope check_71aceb39468a_28.context = .yes ∧
      e.sameSubject check_71aceb39468a_28.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_28.verbs, e.measure v check_71aceb39468a_28.subject = .yes) ∧
    review check_71aceb39468a_28 {e with outcome := f} = ((review check_71aceb39468a_28 e).1, f check_71aceb39468a_28.subject) :=
  ⟨recorded_iff check_71aceb39468a_28 e, outcome_independent check_71aceb39468a_28 e f⟩
example : tests check_71aceb39468a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第六条（节选）　鼓励境内外企业及其他组织和个人在试验区内投资、兴办企业或者设立机构。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "境内外企业及其他组织和个人在试验区内投资、兴办企业或者设立机构"⟩
theorem rule_8f1bbb8eef54_6 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_6 e).1 = .recorded ↔
      check_8f1bbb8eef54_6.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_6.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_6.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_6.verbs, e.measure v check_8f1bbb8eef54_6.subject = .yes) ∧
    review check_8f1bbb8eef54_6 {e with outcome := f} = ((review check_8f1bbb8eef54_6 e).1, f check_8f1bbb8eef54_6.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_6 e, outcome_independent check_8f1bbb8eef54_6 e f⟩
example : tests check_8f1bbb8eef54_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第七条（节选）　鼓励试验区先行先试和制度创新，鼓励公民、法人和其他组织在试验区开展创新活动，充分激发各类市场主体活力。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "试验区先行先试和制度创新，鼓励公民、法人和其他组织在试验区开展创新活动，充分激发各类市场主体活力"⟩
theorem rule_8f1bbb8eef54_7 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_7 e).1 = .recorded ↔
      check_8f1bbb8eef54_7.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_7.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_7.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_7.verbs, e.measure v check_8f1bbb8eef54_7.subject = .yes) ∧
    review check_8f1bbb8eef54_7 {e with outcome := f} = ((review check_8f1bbb8eef54_7 e).1, f check_8f1bbb8eef54_7.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_7 e, outcome_independent check_8f1bbb8eef54_7 e f⟩
example : tests check_8f1bbb8eef54_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十一条（节选）　试验区的开发建设事项由管委会与所在县（市）人民政府实行双重管理，涉及产业发展、招商引资、平台建设等先行先试事项以管委会为主管理。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_11 : Rule :=
  ⟨"试验区的开发建设事项由管委会与所在县（市）人民政府", ["实行"], "双重管理，涉及产业发展、招商引资、平台建设等先行先试事项以管委会为主管理"⟩
theorem rule_8f1bbb8eef54_11 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_11 e).1 = .recorded ↔
      check_8f1bbb8eef54_11.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_11.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_11.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_11.verbs, e.measure v check_8f1bbb8eef54_11.subject = .yes) ∧
    review check_8f1bbb8eef54_11 {e with outcome := f} = ((review check_8f1bbb8eef54_11 e).1, f check_8f1bbb8eef54_11.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_11 e, outcome_independent check_8f1bbb8eef54_11 e f⟩
example : tests check_8f1bbb8eef54_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十四条（节选）　试验区建立决策咨询机制，加强与智库、高校、科研机构的沟通合作，组织开展前瞻性研究和重大创新举措论证，为试验区建设提供智力支持和决策参考。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_14 : Rule :=
  ⟨"试验区", ["建立"], "决策咨询机制，加强与智库、高校、科研机构的沟通合作，组织开展前瞻性研究和重大创新举措论证，为试验区建设提供智力支持和决策参考"⟩
theorem rule_8f1bbb8eef54_14 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_14 e).1 = .recorded ↔
      check_8f1bbb8eef54_14.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_14.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_14.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_14.verbs, e.measure v check_8f1bbb8eef54_14.subject = .yes) ∧
    review check_8f1bbb8eef54_14 {e with outcome := f} = ((review check_8f1bbb8eef54_14 e).1, f check_8f1bbb8eef54_14.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_14 e, outcome_independent check_8f1bbb8eef54_14 e f⟩
example : tests check_8f1bbb8eef54_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十五条（节选）　试验区建立统计监测制度，定期对经济运行情况开展统计监测和分析。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_15 : Rule :=
  ⟨"试验区", ["建立"], "统计监测制度，定期对经济运行情况开展统计监测和分析"⟩
theorem rule_8f1bbb8eef54_15 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_15 e).1 = .recorded ↔
      check_8f1bbb8eef54_15.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_15.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_15.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_15.verbs, e.measure v check_8f1bbb8eef54_15.subject = .yes) ∧
    review check_8f1bbb8eef54_15 {e with outcome := f} = ((review check_8f1bbb8eef54_15 e).1, f check_8f1bbb8eef54_15.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_15 e, outcome_independent check_8f1bbb8eef54_15 e f⟩
example : tests check_8f1bbb8eef54_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十七条（节选）　试验区建立投诉受理机制，畅通投诉渠道，采取多种方式听取市场主体的反映和诉求，及时受理和处理投诉。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_17 : Rule :=
  ⟨"试验区", ["建立"], "投诉受理机制，畅通投诉渠道，采取多种方式听取市场主体的反映和诉求，及时受理和处理投诉"⟩
theorem rule_8f1bbb8eef54_17 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_17 e).1 = .recorded ↔
      check_8f1bbb8eef54_17.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_17.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_17.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_17.verbs, e.measure v check_8f1bbb8eef54_17.subject = .yes) ∧
    review check_8f1bbb8eef54_17 {e with outcome := f} = ((review check_8f1bbb8eef54_17 e).1, f check_8f1bbb8eef54_17.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_17 e, outcome_independent check_8f1bbb8eef54_17 e f⟩
example : tests check_8f1bbb8eef54_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十八条（节选）　试验区加强信息化、数字化基础设施建设，推动5G、大数据、工业互联网、物联网、云计算等新一代信息技术融合创新和发展应用，推进试验区智慧城市、智慧园区、智慧口岸、智慧景区、智慧农业建设。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_28 : Rule :=
  ⟨"试验区", ["加强"], "信息化、数字化基础设施建设，推动5G、大数据、工业互联网、物联网、云计算等新一代信息技术融合创新和发展应用，推进试验区智慧城市、智慧园区、智慧口岸、智慧景区、智慧农业建设"⟩
theorem rule_8f1bbb8eef54_28 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_28 e).1 = .recorded ↔
      check_8f1bbb8eef54_28.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_28.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_28.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_28.verbs, e.measure v check_8f1bbb8eef54_28.subject = .yes) ∧
    review check_8f1bbb8eef54_28 {e with outcome := f} = ((review check_8f1bbb8eef54_28 e).1, f check_8f1bbb8eef54_28.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_28 e, outcome_independent check_8f1bbb8eef54_28 e f⟩
example : tests check_8f1bbb8eef54_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十九条（节选）　试验区根据水资源承载能力，依托绿色无污染农牧业资源优势，建设高品质粮食产业示范基地、优势作物种植示范基地、优质畜禽养殖产业示范基地，推进农业结构优化升级，引导智慧农业发展，促进农业生产数字化转型，构建现代绿色农业发展体系。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_29 : Rule :=
  ⟨"试验区根据水资源承载能力，依托绿色无污染农牧业资源优势，建设高品质粮食产业示范基地、优势作物种植示范基地、优质畜禽养殖产业示范基地，", ["推进"], "农业结构优化升级，引导智慧农业发展，促进农业生产数字化转型，构建现代绿色农业发展体系"⟩
theorem rule_8f1bbb8eef54_29 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_29 e).1 = .recorded ↔
      check_8f1bbb8eef54_29.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_29.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_29.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_29.verbs, e.measure v check_8f1bbb8eef54_29.subject = .yes) ∧
    review check_8f1bbb8eef54_29 {e with outcome := f} = ((review check_8f1bbb8eef54_29 e).1, f check_8f1bbb8eef54_29.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_29 e, outcome_independent check_8f1bbb8eef54_29 e f⟩
example : tests check_8f1bbb8eef54_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十五条（节选）　试验区设立投资建设发展公司以及其他投资开发主体，通过发行企业债券、中期票据等方式募集资金，通过融资担保、投贷保联动等方式，拓宽企业融资渠道。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_35 : Rule :=
  ⟨"试验区", ["设立"], "投资建设发展公司以及其他投资开发主体，通过发行企业债券、中期票据等方式募集资金，通过融资担保、投贷保联动等方式，拓宽企业融资渠道"⟩
theorem rule_8f1bbb8eef54_35 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_35 e).1 = .recorded ↔
      check_8f1bbb8eef54_35.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_35.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_35.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_35.verbs, e.measure v check_8f1bbb8eef54_35.subject = .yes) ∧
    review check_8f1bbb8eef54_35 {e with outcome := f} = ((review check_8f1bbb8eef54_35 e).1, f check_8f1bbb8eef54_35.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_35 e, outcome_independent check_8f1bbb8eef54_35 e f⟩
example : tests check_8f1bbb8eef54_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十六条（节选）　试验区培育上市后备资源，扶持企业通过挂牌、上市等方式融资。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_36 : Rule :=
  ⟨"试验区培育上市后备资源，", ["扶持"], "企业通过挂牌、上市等方式融资"⟩
theorem rule_8f1bbb8eef54_36 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_36 e).1 = .recorded ↔
      check_8f1bbb8eef54_36.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_36.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_36.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_36.verbs, e.measure v check_8f1bbb8eef54_36.subject = .yes) ∧
    review check_8f1bbb8eef54_36 {e with outcome := f} = ((review check_8f1bbb8eef54_36 e).1, f check_8f1bbb8eef54_36.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_36 e, outcome_independent check_8f1bbb8eef54_36 e f⟩
example : tests check_8f1bbb8eef54_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十九条（节选）　支持征信、会计、审计、评估、法律、咨询、知识产权保护等高端商务服务企业入驻试验区，推动生产性服务业向专业化和价值链高端延伸。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "征信、会计、审计、评估、法律、咨询、知识产权保护等高端商务服务企业入驻试验区，推动生产性服务业向专业化和价值链高端延伸"⟩
theorem rule_8f1bbb8eef54_39 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_39 e).1 = .recorded ↔
      check_8f1bbb8eef54_39.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_39.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_39.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_39.verbs, e.measure v check_8f1bbb8eef54_39.subject = .yes) ∧
    review check_8f1bbb8eef54_39 {e with outcome := f} = ((review check_8f1bbb8eef54_39 e).1, f check_8f1bbb8eef54_39.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_39 e, outcome_independent check_8f1bbb8eef54_39 e f⟩
example : tests check_8f1bbb8eef54_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十二条（节选）　试验区创新人员和货物通关模式，推进智慧口岸建设，推动实施出入境车辆自助通关模式，实现车辆出入境智能化管理，优化完善出入境服务管理措施，提高口岸通关效率。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_42 : Rule :=
  ⟨"试验区创新人员和货物通关模式，", ["推进"], "智慧口岸建设，推动实施出入境车辆自助通关模式，实现车辆出入境智能化管理，优化完善出入境服务管理措施，提高口岸通关效率"⟩
theorem rule_8f1bbb8eef54_42 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_42 e).1 = .recorded ↔
      check_8f1bbb8eef54_42.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_42.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_42.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_42.verbs, e.measure v check_8f1bbb8eef54_42.subject = .yes) ∧
    review check_8f1bbb8eef54_42 {e with outcome := f} = ((review check_8f1bbb8eef54_42 e).1, f check_8f1bbb8eef54_42.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_42 e, outcome_independent check_8f1bbb8eef54_42 e f⟩
example : tests check_8f1bbb8eef54_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十三条（节选）　试验区优化边民互市贸易交易及监管流程，开展边民互市进口商品落地加工试点，培育发展边境贸易商品市场和商贸中心，建设多功能商贸物流园区、边民互市进口商品落地加工产业园，推进边民互市智能化、信息化平台建设，促进边境贸易创新发展。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_43 : Rule :=
  ⟨"试验区", ["优化"], "边民互市贸易交易及监管流程，开展边民互市进口商品落地加工试点，培育发展边境贸易商品市场和商贸中心，建设多功能商贸物流园区、边民互市进口商品落地加工产业园，推进边民互市智能化、信息化平台建设，促进边境贸易创新发展"⟩
theorem rule_8f1bbb8eef54_43 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_43 e).1 = .recorded ↔
      check_8f1bbb8eef54_43.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_43.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_43.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_43.verbs, e.measure v check_8f1bbb8eef54_43.subject = .yes) ∧
    review check_8f1bbb8eef54_43 {e with outcome := f} = ((review check_8f1bbb8eef54_43 e).1, f check_8f1bbb8eef54_43.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_43 e, outcome_independent check_8f1bbb8eef54_43 e f⟩
example : tests check_8f1bbb8eef54_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十四条（节选）　试验区推动综合保税区或者保税物流中心、跨境电子商务综合试验区等对外开放平台建设，复制推广自贸试验区改革试点经验，配套建设相关物流设施与大宗商品交易场所，推动全方位高水平对外开放。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_44 : Rule :=
  ⟨"试验区", ["推动"], "综合保税区或者保税物流中心、跨境电子商务综合试验区等对外开放平台建设，复制推广自贸试验区改革试点经验，配套建设相关物流设施与大宗商品交易场所，推动全方位高水平对外开放"⟩
theorem rule_8f1bbb8eef54_44 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_44 e).1 = .recorded ↔
      check_8f1bbb8eef54_44.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_44.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_44.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_44.verbs, e.measure v check_8f1bbb8eef54_44.subject = .yes) ∧
    review check_8f1bbb8eef54_44 {e with outcome := f} = ((review check_8f1bbb8eef54_44 e).1, f check_8f1bbb8eef54_44.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_44 e, outcome_independent check_8f1bbb8eef54_44 e f⟩
example : tests check_8f1bbb8eef54_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十六条（节选）　试验区营造市场化、法治化、国际化营商环境，完善公共服务体系，建立统一、高效、便利的政务服务平台，优化行政许可和服务流程，推行一个窗口受理、集中办理、限时办结，为企业和投资者提供优质便捷服务。
制度和政策行动的记录与成效分核
-/
def check_8f1bbb8eef54_46 : Rule :=
  ⟨"试验区营造市场化、法治化、国际化营商环境，", ["完善"], "公共服务体系，建立统一、高效、便利的政务服务平台，优化行政许可和服务流程，推行一个窗口受理、集中办理、限时办结，为企业和投资者提供优质便捷服务"⟩
theorem rule_8f1bbb8eef54_46 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_46 e).1 = .recorded ↔
      check_8f1bbb8eef54_46.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_46.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_46.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_46.verbs, e.measure v check_8f1bbb8eef54_46.subject = .yes) ∧
    review check_8f1bbb8eef54_46 {e with outcome := f} = ((review check_8f1bbb8eef54_46 e).1, f check_8f1bbb8eef54_46.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_46 e, outcome_independent check_8f1bbb8eef54_46 e f⟩
example : tests check_8f1bbb8eef54_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四条（节选）　乡、民族乡、镇人民代表大会及其主席团坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，贯彻落实新时代党的治疆方略，围绕中心、服务大局，以实现维护发展最广大人民根本利益为出发点和落脚点。
制度和政策行动的记录与成效分核
-/
def check_6407868738d0_4 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会及其主席团", ["坚持"], "党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，贯彻落实新时代党的治疆方略，围绕中心、服务大局，以实现维护发展最广大人民根本利益为出发点和落脚点"⟩
theorem rule_6407868738d0_4 (e : Evidence) (f : String → Fact) :
    ((review check_6407868738d0_4 e).1 = .recorded ↔
      check_6407868738d0_4.verbs ≠ [] ∧ e.scope check_6407868738d0_4.context = .yes ∧
      e.sameSubject check_6407868738d0_4.subject = .yes ∧
      ∀ v ∈ check_6407868738d0_4.verbs, e.measure v check_6407868738d0_4.subject = .yes) ∧
    review check_6407868738d0_4 {e with outcome := f} = ((review check_6407868738d0_4 e).1, f check_6407868738d0_4.subject) :=
  ⟨recorded_iff check_6407868738d0_4 e, outcome_independent check_6407868738d0_4 e f⟩
example : tests check_6407868738d0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第五条（节选）　乡村振兴促进工作实行自治区负总责，州（市、地）、县（市、区）抓落实，乡（镇）、村抓落地的工作体制和机制。
制度和政策行动的记录与成效分核
-/
def check_bf45ff4b7389_5 : Rule :=
  ⟨"乡村振兴促进工作", ["实行"], "自治区负总责，州（市、地）、县（市、区）抓落实，乡（镇）、村抓落地的工作体制和机制"⟩
theorem rule_bf45ff4b7389_5 (e : Evidence) (f : String → Fact) :
    ((review check_bf45ff4b7389_5 e).1 = .recorded ↔
      check_bf45ff4b7389_5.verbs ≠ [] ∧ e.scope check_bf45ff4b7389_5.context = .yes ∧
      e.sameSubject check_bf45ff4b7389_5.subject = .yes ∧
      ∀ v ∈ check_bf45ff4b7389_5.verbs, e.measure v check_bf45ff4b7389_5.subject = .yes) ∧
    review check_bf45ff4b7389_5 {e with outcome := f} = ((review check_bf45ff4b7389_5 e).1, f check_bf45ff4b7389_5.subject) :=
  ⟨recorded_iff check_bf45ff4b7389_5 e, outcome_independent check_bf45ff4b7389_5 e f⟩
example : tests check_bf45ff4b7389_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二条（节选）　代表建议、批评和意见办理工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，发展全过程人民民主，着力推动解决人民群众最关心最直接最现实的利益问题。
制度和政策行动的记录与成效分核
-/
def check_2f7eb99c2b52_2 : Rule :=
  ⟨"代表建议、批评和意见办理工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，发展全过程人民民主，着力推动解决人民群众最关心最直接最现实的利益问题"⟩
theorem rule_2f7eb99c2b52_2 (e : Evidence) (f : String → Fact) :
    ((review check_2f7eb99c2b52_2 e).1 = .recorded ↔
      check_2f7eb99c2b52_2.verbs ≠ [] ∧ e.scope check_2f7eb99c2b52_2.context = .yes ∧
      e.sameSubject check_2f7eb99c2b52_2.subject = .yes ∧
      ∀ v ∈ check_2f7eb99c2b52_2.verbs, e.measure v check_2f7eb99c2b52_2.subject = .yes) ∧
    review check_2f7eb99c2b52_2 {e with outcome := f} = ((review check_2f7eb99c2b52_2 e).1, f check_2f7eb99c2b52_2.subject) :=
  ⟨recorded_iff check_2f7eb99c2b52_2 e, outcome_independent check_2f7eb99c2b52_2 e f⟩
example : tests check_2f7eb99c2b52_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第二条（节选）　代表议案要以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，围绕党中央治疆方略，特别是社会稳定和长治久安总目标，保障代表依法履行职责。
制度和政策行动的记录与成效分核
-/
def check_3f47d77c3759_2 : Rule :=
  ⟨"代表议案要以习近平新时代中国特色社会主义思想为指导，", ["坚持"], "党的领导、人民当家作主、依法治国有机统一，围绕党中央治疆方略，特别是社会稳定和长治久安总目标，保障代表依法履行职责"⟩
theorem rule_3f47d77c3759_2 (e : Evidence) (f : String → Fact) :
    ((review check_3f47d77c3759_2 e).1 = .recorded ↔
      check_3f47d77c3759_2.verbs ≠ [] ∧ e.scope check_3f47d77c3759_2.context = .yes ∧
      e.sameSubject check_3f47d77c3759_2.subject = .yes ∧
      ∀ v ∈ check_3f47d77c3759_2.verbs, e.measure v check_3f47d77c3759_2.subject = .yes) ∧
    review check_3f47d77c3759_2 {e with outcome := f} = ((review check_3f47d77c3759_2 e).1, f check_3f47d77c3759_2.subject) :=
  ⟨recorded_iff check_3f47d77c3759_2 e, outcome_independent check_3f47d77c3759_2 e f⟩
example : tests check_3f47d77c3759_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第二条（节选）　新疆维吾尔自治区人民代表大会常务委员会在和田、喀什、阿克苏、吐鲁番、哈密地区设立工作委员会；
制度和政策行动的记录与成效分核
-/
def check_949dfec127d7_2 : Rule :=
  ⟨"新疆维吾尔自治区人民代表大会常务委员会在和田、喀什、阿克苏、吐鲁番、哈密地区", ["设立"], "工作委员会"⟩
theorem rule_949dfec127d7_2 (e : Evidence) (f : String → Fact) :
    ((review check_949dfec127d7_2 e).1 = .recorded ↔
      check_949dfec127d7_2.verbs ≠ [] ∧ e.scope check_949dfec127d7_2.context = .yes ∧
      e.sameSubject check_949dfec127d7_2.subject = .yes ∧
      ∀ v ∈ check_949dfec127d7_2.verbs, e.measure v check_949dfec127d7_2.subject = .yes) ∧
    review check_949dfec127d7_2 {e with outcome := f} = ((review check_949dfec127d7_2 e).1, f check_949dfec127d7_2.subject) :=
  ⟨recorded_iff check_949dfec127d7_2 e, outcome_independent check_949dfec127d7_2 e f⟩
example : tests check_949dfec127d7_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三条（节选）　优化营商环境工作坚持中国共产党的领导，坚持“两个毫不动摇”，坚持市场化、法治化、国际化原则，以经营主体需求为导向，以转变政府职能为核心，践行“无事不扰、有求必应”的服务理念，打造市场竞争公平、政务服务高效、要素支撑充分、贸易投资便利和法治保障完善的一流营商环境。
制度和政策行动的记录与成效分核
-/
def check_a23cba3fdac8_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "营商环境工作坚持中国共产党的领导，坚持“两个毫不动摇”，坚持市场化、法治化、国际化原则，以经营主体需求为导向，以转变政府职能为核心，践行“无事不扰、有求必应”的服务理念，打造市场竞争公平、政务服务高效、要素支撑充分、贸易投资便利和法治保障完善的一流营商环境"⟩
theorem rule_a23cba3fdac8_3 (e : Evidence) (f : String → Fact) :
    ((review check_a23cba3fdac8_3 e).1 = .recorded ↔
      check_a23cba3fdac8_3.verbs ≠ [] ∧ e.scope check_a23cba3fdac8_3.context = .yes ∧
      e.sameSubject check_a23cba3fdac8_3.subject = .yes ∧
      ∀ v ∈ check_a23cba3fdac8_3.verbs, e.measure v check_a23cba3fdac8_3.subject = .yes) ∧
    review check_a23cba3fdac8_3 {e with outcome := f} = ((review check_a23cba3fdac8_3 e).1, f check_a23cba3fdac8_3.subject) :=
  ⟨recorded_iff check_a23cba3fdac8_3 e, outcome_independent check_a23cba3fdac8_3 e f⟩
example : tests check_a23cba3fdac8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三条（节选）　体育工作坚持以开展全民健身活动为基础，提高竞技体育水平，发展体育产业和体育文化，促进体育事业协调发展。
制度和政策行动的记录与成效分核
-/
def check_bd907d978046_3 : Rule :=
  ⟨"体育工作", ["坚持"], "以开展全民健身活动为基础，提高竞技体育水平，发展体育产业和体育文化，促进体育事业协调发展"⟩
theorem rule_bd907d978046_3 (e : Evidence) (f : String → Fact) :
    ((review check_bd907d978046_3 e).1 = .recorded ↔
      check_bd907d978046_3.verbs ≠ [] ∧ e.scope check_bd907d978046_3.context = .yes ∧
      e.sameSubject check_bd907d978046_3.subject = .yes ∧
      ∀ v ∈ check_bd907d978046_3.verbs, e.measure v check_bd907d978046_3.subject = .yes) ∧
    review check_bd907d978046_3 {e with outcome := f} = ((review check_bd907d978046_3 e).1, f check_bd907d978046_3.subject) :=
  ⟨recorded_iff check_bd907d978046_3 e, outcome_independent check_bd907d978046_3 e f⟩
example : tests check_bd907d978046_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三条（节选）　保密工作坚持中国共产党的领导，坚持总体国家安全观，以铸牢中华民族共同体意识为主线，维护国家秘密安全，推进保密事业高质量发展。
制度和政策行动的记录与成效分核
-/
def check_9e7a6b658a8c_3 : Rule :=
  ⟨"保密工作", ["坚持"], "中国共产党的领导，坚持总体国家安全观，以铸牢中华民族共同体意识为主线，维护国家秘密安全，推进保密事业高质量发展"⟩
theorem rule_9e7a6b658a8c_3 (e : Evidence) (f : String → Fact) :
    ((review check_9e7a6b658a8c_3 e).1 = .recorded ↔
      check_9e7a6b658a8c_3.verbs ≠ [] ∧ e.scope check_9e7a6b658a8c_3.context = .yes ∧
      e.sameSubject check_9e7a6b658a8c_3.subject = .yes ∧
      ∀ v ∈ check_9e7a6b658a8c_3.verbs, e.measure v check_9e7a6b658a8c_3.subject = .yes) ∧
    review check_9e7a6b658a8c_3 {e with outcome := f} = ((review check_9e7a6b658a8c_3 e).1, f check_9e7a6b658a8c_3.subject) :=
  ⟨recorded_iff check_9e7a6b658a8c_3 e, outcome_independent check_9e7a6b658a8c_3 e f⟩
example : tests check_9e7a6b658a8c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第九条（节选）　农田水利工程建设实行政府投入和社会力量投入相结合的方式。
制度和政策行动的记录与成效分核
-/
def check_9c89897a85b7_9 : Rule :=
  ⟨"农田水利工程建设", ["实行"], "政府投入和社会力量投入相结合的方式"⟩
theorem rule_9c89897a85b7_9 (e : Evidence) (f : String → Fact) :
    ((review check_9c89897a85b7_9 e).1 = .recorded ↔
      check_9c89897a85b7_9.verbs ≠ [] ∧ e.scope check_9c89897a85b7_9.context = .yes ∧
      e.sameSubject check_9c89897a85b7_9.subject = .yes ∧
      ∀ v ∈ check_9c89897a85b7_9.verbs, e.measure v check_9c89897a85b7_9.subject = .yes) ∧
    review check_9c89897a85b7_9 {e with outcome := f} = ((review check_9c89897a85b7_9 e).1, f check_9c89897a85b7_9.subject) :=
  ⟨recorded_iff check_9c89897a85b7_9 e, outcome_independent check_9c89897a85b7_9 e f⟩
example : tests check_9c89897a85b7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第四条（节选）　南疆地区高中阶段教育实行免学费、免教科书费、免住宿费，对家庭经济困难学生给予生活费补助。
制度和政策行动的记录与成效分核
-/
def check_b0c8c12349de_4 : Rule :=
  ⟨"南疆地区高中阶段教育", ["实行"], "免学费、免教科书费、免住宿费，对家庭经济困难学生给予生活费补助"⟩
theorem rule_b0c8c12349de_4 (e : Evidence) (f : String → Fact) :
    ((review check_b0c8c12349de_4 e).1 = .recorded ↔
      check_b0c8c12349de_4.verbs ≠ [] ∧ e.scope check_b0c8c12349de_4.context = .yes ∧
      e.sameSubject check_b0c8c12349de_4.subject = .yes ∧
      ∀ v ∈ check_b0c8c12349de_4.verbs, e.measure v check_b0c8c12349de_4.subject = .yes) ∧
    review check_b0c8c12349de_4 {e with outcome := f} = ((review check_b0c8c12349de_4 e).1, f check_b0c8c12349de_4.subject) :=
  ⟨recorded_iff check_b0c8c12349de_4 e, outcome_independent check_b0c8c12349de_4 e f⟩
example : tests check_b0c8c12349de_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第五条（节选）　去极端化工作实行领导责任制和年度目标责任考核制。
制度和政策行动的记录与成效分核
-/
def check_5d58f533b518_5 : Rule :=
  ⟨"去极端化工作", ["实行"], "领导责任制和年度目标责任考核制"⟩
theorem rule_5d58f533b518_5 (e : Evidence) (f : String → Fact) :
    ((review check_5d58f533b518_5 e).1 = .recorded ↔
      check_5d58f533b518_5.verbs ≠ [] ∧ e.scope check_5d58f533b518_5.context = .yes ∧
      e.sameSubject check_5d58f533b518_5.subject = .yes ∧
      ∀ v ∈ check_5d58f533b518_5.verbs, e.measure v check_5d58f533b518_5.subject = .yes) ∧
    review check_5d58f533b518_5 {e with outcome := f} = ((review check_5d58f533b518_5 e).1, f check_5d58f533b518_5.subject) :=
  ⟨recorded_iff check_5d58f533b518_5 e, outcome_independent check_5d58f533b518_5 e f⟩
example : tests check_5d58f533b518_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三条（节选）　城镇生活垃圾管理遵循政府推动、全民参与、因地制宜、简便易行的原则。
制度和政策行动的记录与成效分核
-/
def check_75d4392dc205_3 : Rule :=
  ⟨"城镇生活垃圾管理", ["遵循"], "政府推动、全民参与、因地制宜、简便易行的原则"⟩
theorem rule_75d4392dc205_3 (e : Evidence) (f : String → Fact) :
    ((review check_75d4392dc205_3 e).1 = .recorded ↔
      check_75d4392dc205_3.verbs ≠ [] ∧ e.scope check_75d4392dc205_3.context = .yes ∧
      e.sameSubject check_75d4392dc205_3.subject = .yes ∧
      ∀ v ∈ check_75d4392dc205_3.verbs, e.measure v check_75d4392dc205_3.subject = .yes) ∧
    review check_75d4392dc205_3 {e with outcome := f} = ((review check_75d4392dc205_3 e).1, f check_75d4392dc205_3.subject) :=
  ⟨recorded_iff check_75d4392dc205_3 e, outcome_independent check_75d4392dc205_3 e f⟩
example : tests check_75d4392dc205_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二条（节选）　妇女权益保障工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，建立政府主导、各方协同、社会参与的工作机制，引导妇女在思想观念、精神情趣、生活方式、就业创业上向现代化迈进。
制度和政策行动的记录与成效分核
-/
def check_6f3e0f6994b1_2 : Rule :=
  ⟨"妇女权益保障工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，建立政府主导、各方协同、社会参与的工作机制，引导妇女在思想观念、精神情趣、生活方式、就业创业上向现代化迈进"⟩
theorem rule_6f3e0f6994b1_2 (e : Evidence) (f : String → Fact) :
    ((review check_6f3e0f6994b1_2 e).1 = .recorded ↔
      check_6f3e0f6994b1_2.verbs ≠ [] ∧ e.scope check_6f3e0f6994b1_2.context = .yes ∧
      e.sameSubject check_6f3e0f6994b1_2.subject = .yes ∧
      ∀ v ∈ check_6f3e0f6994b1_2.verbs, e.measure v check_6f3e0f6994b1_2.subject = .yes) ∧
    review check_6f3e0f6994b1_2 {e with outcome := f} = ((review check_6f3e0f6994b1_2 e).1, f check_6f3e0f6994b1_2.subject) :=
  ⟨recorded_iff check_6f3e0f6994b1_2 e, outcome_independent check_6f3e0f6994b1_2 e f⟩
example : tests check_6f3e0f6994b1_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三条（节选）　建立健全以企业为主体、市场为导向、产学研等多方协同的科技成果转化机制；
制度和政策行动的记录与成效分核
-/
def check_949a73e321a1_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以企业为主体、市场为导向、产学研等多方协同的科技成果转化机制"⟩
theorem rule_949a73e321a1_3 (e : Evidence) (f : String → Fact) :
    ((review check_949a73e321a1_3 e).1 = .recorded ↔
      check_949a73e321a1_3.verbs ≠ [] ∧ e.scope check_949a73e321a1_3.context = .yes ∧
      e.sameSubject check_949a73e321a1_3.subject = .yes ∧
      ∀ v ∈ check_949a73e321a1_3.verbs, e.measure v check_949a73e321a1_3.subject = .yes) ∧
    review check_949a73e321a1_3 {e with outcome := f} = ((review check_949a73e321a1_3 e).1, f check_949a73e321a1_3.subject) :=
  ⟨recorded_iff check_949a73e321a1_3 e, outcome_independent check_949a73e321a1_3 e f⟩
example : tests check_949a73e321a1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十一条（节选）　加强对政治安全领域国家安全形势的分析研判，防范其他各领域风险向政治安全领域传导；
制度和政策行动的记录与成效分核
-/
def check_3eae60db6476_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对政治安全领域国家安全形势的分析研判，防范其他各领域风险向政治安全领域传导"⟩
theorem rule_3eae60db6476_11 (e : Evidence) (f : String → Fact) :
    ((review check_3eae60db6476_11 e).1 = .recorded ↔
      check_3eae60db6476_11.verbs ≠ [] ∧ e.scope check_3eae60db6476_11.context = .yes ∧
      e.sameSubject check_3eae60db6476_11.subject = .yes ∧
      ∀ v ∈ check_3eae60db6476_11.verbs, e.measure v check_3eae60db6476_11.subject = .yes) ∧
    review check_3eae60db6476_11 {e with outcome := f} = ((review check_3eae60db6476_11 e).1, f check_3eae60db6476_11.subject) :=
  ⟨recorded_iff check_3eae60db6476_11 e, outcome_independent check_3eae60db6476_11 e f⟩
example : tests check_3eae60db6476_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二条（节选）　居民委员会是居民实行自我管理、自我教育、自我服务的基层群众性自治组织。
制度和政策行动的记录与成效分核
-/
def check_e7cb6bfaa6d1_2 : Rule :=
  ⟨"居民委员会是居民", ["实行"], "自我管理、自我教育、自我服务的基层群众性自治组织"⟩
theorem rule_e7cb6bfaa6d1_2 (e : Evidence) (f : String → Fact) :
    ((review check_e7cb6bfaa6d1_2 e).1 = .recorded ↔
      check_e7cb6bfaa6d1_2.verbs ≠ [] ∧ e.scope check_e7cb6bfaa6d1_2.context = .yes ∧
      e.sameSubject check_e7cb6bfaa6d1_2.subject = .yes ∧
      ∀ v ∈ check_e7cb6bfaa6d1_2.verbs, e.measure v check_e7cb6bfaa6d1_2.subject = .yes) ∧
    review check_e7cb6bfaa6d1_2 {e with outcome := f} = ((review check_e7cb6bfaa6d1_2 e).1, f check_e7cb6bfaa6d1_2.subject) :=
  ⟨recorded_iff check_e7cb6bfaa6d1_2 e, outcome_independent check_e7cb6bfaa6d1_2 e f⟩
example : tests check_e7cb6bfaa6d1_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三条（节选）　节能工作遵循节约优先、政府引导、市场调节、科技推动、政策激励和社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_9c5d8ecfc70d_3 : Rule :=
  ⟨"节能工作", ["遵循"], "节约优先、政府引导、市场调节、科技推动、政策激励和社会参与的原则"⟩
theorem rule_9c5d8ecfc70d_3 (e : Evidence) (f : String → Fact) :
    ((review check_9c5d8ecfc70d_3 e).1 = .recorded ↔
      check_9c5d8ecfc70d_3.verbs ≠ [] ∧ e.scope check_9c5d8ecfc70d_3.context = .yes ∧
      e.sameSubject check_9c5d8ecfc70d_3.subject = .yes ∧
      ∀ v ∈ check_9c5d8ecfc70d_3.verbs, e.measure v check_9c5d8ecfc70d_3.subject = .yes) ∧
    review check_9c5d8ecfc70d_3 {e with outcome := f} = ((review check_9c5d8ecfc70d_3 e).1, f check_9c5d8ecfc70d_3.subject) :=
  ⟨recorded_iff check_9c5d8ecfc70d_3 e, outcome_independent check_9c5d8ecfc70d_3 e f⟩
example : tests check_9c5d8ecfc70d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二条（节选）　平安建设工作坚持以习近平新时代中国特色社会主义思想为指导，坚持总体国家安全观，完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，以市域社会治理现代化、基层社会治理创新、平安创建活动为着力点，推进理念思路、体制机制、方法手段创新，推进社会治理体系和治理能力现代化，全面提升各族群众的获得感、幸福感和安全感。
制度和政策行动的记录与成效分核
-/
def check_3daff42bd4b6_2 : Rule :=
  ⟨"平安建设工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持总体国家安全观，完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，以市域社会治理现代化、基层社会治理创新、平安创建活动为着力点，推进理念思路、体制机制、方法手段创新，推进社会治理体系和治理能力现代化，全面提升各族群众的获得感、幸福感和安全感"⟩
theorem rule_3daff42bd4b6_2 (e : Evidence) (f : String → Fact) :
    ((review check_3daff42bd4b6_2 e).1 = .recorded ↔
      check_3daff42bd4b6_2.verbs ≠ [] ∧ e.scope check_3daff42bd4b6_2.context = .yes ∧
      e.sameSubject check_3daff42bd4b6_2.subject = .yes ∧
      ∀ v ∈ check_3daff42bd4b6_2.verbs, e.measure v check_3daff42bd4b6_2.subject = .yes) ∧
    review check_3daff42bd4b6_2 {e with outcome := f} = ((review check_3daff42bd4b6_2 e).1, f check_3daff42bd4b6_2.subject) :=
  ⟨recorded_iff check_3daff42bd4b6_2 e, outcome_independent check_3daff42bd4b6_2 e f⟩
example : tests check_3daff42bd4b6_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十八条（节选）　平安建设工作实行目标管理责任制。
制度和政策行动的记录与成效分核
-/
def check_3daff42bd4b6_48 : Rule :=
  ⟨"平安建设工作", ["实行"], "目标管理责任制"⟩
theorem rule_3daff42bd4b6_48 (e : Evidence) (f : String → Fact) :
    ((review check_3daff42bd4b6_48 e).1 = .recorded ↔
      check_3daff42bd4b6_48.verbs ≠ [] ∧ e.scope check_3daff42bd4b6_48.context = .yes ∧
      e.sameSubject check_3daff42bd4b6_48.subject = .yes ∧
      ∀ v ∈ check_3daff42bd4b6_48.verbs, e.measure v check_3daff42bd4b6_48.subject = .yes) ∧
    review check_3daff42bd4b6_48 {e with outcome := f} = ((review check_3daff42bd4b6_48 e).1, f check_3daff42bd4b6_48.subject) :=
  ⟨recorded_iff check_3daff42bd4b6_48 e, outcome_independent check_3daff42bd4b6_48 e f⟩
example : tests check_3daff42bd4b6_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十条（节选）　鼓励中国（新疆）自由贸易试验区探索数据跨境安全有序流动。
制度和政策行动的记录与成效分核
-/
def check_2f1dadf24251_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "中国（新疆）自由贸易试验区探索数据跨境安全有序流动"⟩
theorem rule_2f1dadf24251_40 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_40 e).1 = .recorded ↔
      check_2f1dadf24251_40.verbs ≠ [] ∧ e.scope check_2f1dadf24251_40.context = .yes ∧
      e.sameSubject check_2f1dadf24251_40.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_40.verbs, e.measure v check_2f1dadf24251_40.subject = .yes) ∧
    review check_2f1dadf24251_40 {e with outcome := f} = ((review check_2f1dadf24251_40 e).1, f check_2f1dadf24251_40.subject) :=
  ⟨recorded_iff check_2f1dadf24251_40 e, outcome_independent check_2f1dadf24251_40 e f⟩
example : tests check_2f1dadf24251_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十六条（节选）　实施企业标准“领跑者”制度，支持拥有自主创新技术、取得良好实施效益的企业标准成为本行业“领跑者”标准。
制度和政策行动的记录与成效分核
-/
def check_6faa9a96f8e2_36 : Rule :=
  ⟨"实施企业标准“领跑者”制度，", ["支持"], "拥有自主创新技术、取得良好实施效益的企业标准成为本行业“领跑者”标准"⟩
theorem rule_6faa9a96f8e2_36 (e : Evidence) (f : String → Fact) :
    ((review check_6faa9a96f8e2_36 e).1 = .recorded ↔
      check_6faa9a96f8e2_36.verbs ≠ [] ∧ e.scope check_6faa9a96f8e2_36.context = .yes ∧
      e.sameSubject check_6faa9a96f8e2_36.subject = .yes ∧
      ∀ v ∈ check_6faa9a96f8e2_36.verbs, e.measure v check_6faa9a96f8e2_36.subject = .yes) ∧
    review check_6faa9a96f8e2_36 {e with outcome := f} = ((review check_6faa9a96f8e2_36 e).1, f check_6faa9a96f8e2_36.subject) :=
  ⟨recorded_iff check_6faa9a96f8e2_36 e, outcome_independent check_6faa9a96f8e2_36 e f⟩
example : tests check_6faa9a96f8e2_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十六条（节选）　民族团结进步工作实行领导责任制和年度目标责任考核制，纳入各级人民政府及其工作部门绩效考核体系。
制度和政策行动的记录与成效分核
-/
def check_8a20a2d4bd7c_46 : Rule :=
  ⟨"民族团结进步工作", ["实行"], "领导责任制和年度目标责任考核制，纳入各级人民政府及其工作部门绩效考核体系"⟩
theorem rule_8a20a2d4bd7c_46 (e : Evidence) (f : String → Fact) :
    ((review check_8a20a2d4bd7c_46 e).1 = .recorded ↔
      check_8a20a2d4bd7c_46.verbs ≠ [] ∧ e.scope check_8a20a2d4bd7c_46.context = .yes ∧
      e.sameSubject check_8a20a2d4bd7c_46.subject = .yes ∧
      ∀ v ∈ check_8a20a2d4bd7c_46.verbs, e.measure v check_8a20a2d4bd7c_46.subject = .yes) ∧
    review check_8a20a2d4bd7c_46 {e with outcome := f} = ((review check_8a20a2d4bd7c_46 e).1, f check_8a20a2d4bd7c_46.subject) :=
  ⟨recorded_iff check_8a20a2d4bd7c_46 e, outcome_independent check_8a20a2d4bd7c_46 e f⟩
example : tests check_8a20a2d4bd7c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五条（节选）　民族团结进步模范区创建，坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持中国特色社会主义道路，坚持民族区域自治制度，坚持完整准确贯彻新时代党的治疆方略，坚持社会稳定和长治久安总目标，坚持依法治疆、团结稳疆、文化润疆、富民兴疆、长期建疆，坚持各民族一律平等，坚持依法治理民族事务，坚持巩固发展平等团结互助和谐的社会主义民族关系。
制度和政策行动的记录与成效分核
-/
def check_4959a571f2ad_5 : Rule :=
  ⟨"民族团结进步模范区创建，", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持中国特色社会主义道路，坚持民族区域自治制度，坚持完整准确贯彻新时代党的治疆方略，坚持社会稳定和长治久安总目标，坚持依法治疆、团结稳疆、文化润疆、富民兴疆、长期建疆，坚持各民族一律平等，坚持依法治理民族事务，坚持巩固发展平等团结互助和谐的社会主义民族关系"⟩
theorem rule_4959a571f2ad_5 (e : Evidence) (f : String → Fact) :
    ((review check_4959a571f2ad_5 e).1 = .recorded ↔
      check_4959a571f2ad_5.verbs ≠ [] ∧ e.scope check_4959a571f2ad_5.context = .yes ∧
      e.sameSubject check_4959a571f2ad_5.subject = .yes ∧
      ∀ v ∈ check_4959a571f2ad_5.verbs, e.measure v check_4959a571f2ad_5.subject = .yes) ∧
    review check_4959a571f2ad_5 {e with outcome := f} = ((review check_4959a571f2ad_5 e).1, f check_4959a571f2ad_5.subject) :=
  ⟨recorded_iff check_4959a571f2ad_5 e, outcome_independent check_4959a571f2ad_5 e f⟩
example : tests check_4959a571f2ad_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十七条（节选）　汛期应掌握好水情、汛情，加强巡堤查险，发现险情，及时采取措施，组织抢护。
制度和政策行动的记录与成效分核
-/
def check_4345d7e6c99b_27 : Rule :=
  ⟨"汛期应掌握好水情、汛情，", ["加强"], "巡堤查险，发现险情，及时采取措施，组织抢护"⟩
theorem rule_4345d7e6c99b_27 (e : Evidence) (f : String → Fact) :
    ((review check_4345d7e6c99b_27 e).1 = .recorded ↔
      check_4345d7e6c99b_27.verbs ≠ [] ∧ e.scope check_4345d7e6c99b_27.context = .yes ∧
      e.sameSubject check_4345d7e6c99b_27.subject = .yes ∧
      ∀ v ∈ check_4345d7e6c99b_27.verbs, e.measure v check_4345d7e6c99b_27.subject = .yes) ∧
    review check_4345d7e6c99b_27 {e with outcome := f} = ((review check_4345d7e6c99b_27 e).1, f check_4345d7e6c99b_27.subject) :=
  ⟨recorded_iff check_4345d7e6c99b_27 e, outcome_independent check_4345d7e6c99b_27 e f⟩
example : tests check_4345d7e6c99b_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第四条（节选）　开展法治宣传教育是全面依法治国的重要基础，是全社会的共同责任。
制度和政策行动的记录与成效分核
-/
def check_ac328a986f09_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "法治宣传教育是全面依法治国的重要基础，是全社会的共同责任"⟩
theorem rule_ac328a986f09_4 (e : Evidence) (f : String → Fact) :
    ((review check_ac328a986f09_4 e).1 = .recorded ↔
      check_ac328a986f09_4.verbs ≠ [] ∧ e.scope check_ac328a986f09_4.context = .yes ∧
      e.sameSubject check_ac328a986f09_4.subject = .yes ∧
      ∀ v ∈ check_ac328a986f09_4.verbs, e.measure v check_ac328a986f09_4.subject = .yes) ∧
    review check_ac328a986f09_4 {e with outcome := f} = ((review check_ac328a986f09_4 e).1, f check_ac328a986f09_4.subject) :=
  ⟨recorded_iff check_ac328a986f09_4 e, outcome_independent check_ac328a986f09_4 e f⟩
example : tests check_ac328a986f09_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第三条（节选）　湿地保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻生态文明、绿色发展的理念，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能，推进湿地惠民和可持续发展，筑牢西北生态安全屏障。
制度和政策行动的记录与成效分核
-/
def check_a8a0ffc29d56_3 : Rule :=
  ⟨"湿地保护", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻生态文明、绿色发展的理念，坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，加强原真性和完整性保护，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等多种生态功能，推进湿地惠民和可持续发展，筑牢西北生态安全屏障"⟩
theorem rule_a8a0ffc29d56_3 (e : Evidence) (f : String → Fact) :
    ((review check_a8a0ffc29d56_3 e).1 = .recorded ↔
      check_a8a0ffc29d56_3.verbs ≠ [] ∧ e.scope check_a8a0ffc29d56_3.context = .yes ∧
      e.sameSubject check_a8a0ffc29d56_3.subject = .yes ∧
      ∀ v ∈ check_a8a0ffc29d56_3.verbs, e.measure v check_a8a0ffc29d56_3.subject = .yes) ∧
    review check_a8a0ffc29d56_3 {e with outcome := f} = ((review check_a8a0ffc29d56_3 e).1, f check_a8a0ffc29d56_3.subject) :=
  ⟨recorded_iff check_a8a0ffc29d56_3 e, outcome_independent check_a8a0ffc29d56_3 e f⟩
example : tests check_a8a0ffc29d56_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三条（节选）　鼓励个人自宰自食的畜禽在定点屠宰场所进行屠宰。
制度和政策行动的记录与成效分核
-/
def check_fa1568400a61_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "个人自宰自食的畜禽在定点屠宰场所进行屠宰"⟩
theorem rule_fa1568400a61_3 (e : Evidence) (f : String → Fact) :
    ((review check_fa1568400a61_3 e).1 = .recorded ↔
      check_fa1568400a61_3.verbs ≠ [] ∧ e.scope check_fa1568400a61_3.context = .yes ∧
      e.sameSubject check_fa1568400a61_3.subject = .yes ∧
      ∀ v ∈ check_fa1568400a61_3.verbs, e.measure v check_fa1568400a61_3.subject = .yes) ∧
    review check_fa1568400a61_3 {e with outcome := f} = ((review check_fa1568400a61_3 e).1, f check_fa1568400a61_3.subject) :=
  ⟨recorded_iff check_fa1568400a61_3 e, outcome_independent check_fa1568400a61_3 e f⟩
example : tests check_fa1568400a61_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第六条（节选）　鼓励支持畜禽定点屠宰厂（场）进行技术改造，建立质量安全追溯管理体系，实行规模化、标准化、整洁化管理。
制度和政策行动的记录与成效分核
-/
def check_fa1568400a61_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持畜禽定点屠宰厂（场）进行技术改造，建立质量安全追溯管理体系，实行规模化、标准化、整洁化管理"⟩
theorem rule_fa1568400a61_6 (e : Evidence) (f : String → Fact) :
    ((review check_fa1568400a61_6 e).1 = .recorded ↔
      check_fa1568400a61_6.verbs ≠ [] ∧ e.scope check_fa1568400a61_6.context = .yes ∧
      e.sameSubject check_fa1568400a61_6.subject = .yes ∧
      ∀ v ∈ check_fa1568400a61_6.verbs, e.measure v check_fa1568400a61_6.subject = .yes) ∧
    review check_fa1568400a61_6 {e with outcome := f} = ((review check_fa1568400a61_6 e).1, f check_fa1568400a61_6.subject) :=
  ⟨recorded_iff check_fa1568400a61_6 e, outcome_independent check_fa1568400a61_6 e f⟩
example : tests check_fa1568400a61_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十五条（节选）　鼓励屠宰场所建立动物福利屠宰管理体系。
制度和政策行动的记录与成效分核
-/
def check_fa1568400a61_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "屠宰场所建立动物福利屠宰管理体系"⟩
theorem rule_fa1568400a61_15 (e : Evidence) (f : String → Fact) :
    ((review check_fa1568400a61_15 e).1 = .recorded ↔
      check_fa1568400a61_15.verbs ≠ [] ∧ e.scope check_fa1568400a61_15.context = .yes ∧
      e.sameSubject check_fa1568400a61_15.subject = .yes ∧
      ∀ v ∈ check_fa1568400a61_15.verbs, e.measure v check_fa1568400a61_15.subject = .yes) ∧
    review check_fa1568400a61_15 {e with outcome := f} = ((review check_fa1568400a61_15 e).1, f check_fa1568400a61_15.subject) :=
  ⟨recorded_iff check_fa1568400a61_15 e, outcome_independent check_fa1568400a61_15 e f⟩
example : tests check_fa1568400a61_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十六条（节选）　根据戒毒人员戒毒治疗的阶段和戒毒表现，实行逐步适应社会的分级管理。
制度和政策行动的记录与成效分核
-/
def check_2931ddd6b3a4_36 : Rule :=
  ⟨"根据戒毒人员戒毒治疗的阶段和戒毒表现，", ["实行"], "逐步适应社会的分级管理"⟩
theorem rule_2931ddd6b3a4_36 (e : Evidence) (f : String → Fact) :
    ((review check_2931ddd6b3a4_36 e).1 = .recorded ↔
      check_2931ddd6b3a4_36.verbs ≠ [] ∧ e.scope check_2931ddd6b3a4_36.context = .yes ∧
      e.sameSubject check_2931ddd6b3a4_36.subject = .yes ∧
      ∀ v ∈ check_2931ddd6b3a4_36.verbs, e.measure v check_2931ddd6b3a4_36.subject = .yes) ∧
    review check_2931ddd6b3a4_36 {e with outcome := f} = ((review check_2931ddd6b3a4_36 e).1, f check_2931ddd6b3a4_36.subject) :=
  ⟨recorded_iff check_2931ddd6b3a4_36 e, outcome_independent check_2931ddd6b3a4_36 e f⟩
example : tests check_2931ddd6b3a4_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第三条（节选）　科技创新工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，培育和践行社会主义核心价值观。
制度和政策行动的记录与成效分核
-/
def check_a983a44f3999_3 : Rule :=
  ⟨"科技创新工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，培育和践行社会主义核心价值观"⟩
theorem rule_a983a44f3999_3 (e : Evidence) (f : String → Fact) :
    ((review check_a983a44f3999_3 e).1 = .recorded ↔
      check_a983a44f3999_3.verbs ≠ [] ∧ e.scope check_a983a44f3999_3.context = .yes ∧
      e.sameSubject check_a983a44f3999_3.subject = .yes ∧
      ∀ v ∈ check_a983a44f3999_3.verbs, e.measure v check_a983a44f3999_3.subject = .yes) ∧
    review check_a983a44f3999_3 {e with outcome := f} = ((review check_a983a44f3999_3 e).1, f check_a983a44f3999_3.subject) :=
  ⟨recorded_iff check_a983a44f3999_3 e, outcome_independent check_a983a44f3999_3 e f⟩
example : tests check_a983a44f3999_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第十四条（节选）　州（市、地）、县（市、区）红十字会在自治区红十字会的协调和指导下，开展对外交流与合作。
制度和政策行动的记录与成效分核
-/
def check_e1d3c94569c8_14 : Rule :=
  ⟨"州（市、地）、县（市、区）红十字会在自治区红十字会的协调和指导下，", ["开展"], "对外交流与合作"⟩
theorem rule_e1d3c94569c8_14 (e : Evidence) (f : String → Fact) :
    ((review check_e1d3c94569c8_14 e).1 = .recorded ↔
      check_e1d3c94569c8_14.verbs ≠ [] ∧ e.scope check_e1d3c94569c8_14.context = .yes ∧
      e.sameSubject check_e1d3c94569c8_14.subject = .yes ∧
      ∀ v ∈ check_e1d3c94569c8_14.verbs, e.measure v check_e1d3c94569c8_14.subject = .yes) ∧
    review check_e1d3c94569c8_14 {e with outcome := f} = ((review check_e1d3c94569c8_14 e).1, f check_e1d3c94569c8_14.subject) :=
  ⟨recorded_iff check_e1d3c94569c8_14 e, outcome_independent check_e1d3c94569c8_14 e f⟩
example : tests check_e1d3c94569c8_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第三条（节选）　网络文明建设坚持中国共产党的领导，坚持依法治网和以德润网相结合、发展和治理相统一、网上和网下相融合，广泛凝聚向上向善力量。
制度和政策行动的记录与成效分核
-/
def check_d5b18d4c8fee_3 : Rule :=
  ⟨"网络文明建设", ["坚持"], "中国共产党的领导，坚持依法治网和以德润网相结合、发展和治理相统一、网上和网下相融合，广泛凝聚向上向善力量"⟩
theorem rule_d5b18d4c8fee_3 (e : Evidence) (f : String → Fact) :
    ((review check_d5b18d4c8fee_3 e).1 = .recorded ↔
      check_d5b18d4c8fee_3.verbs ≠ [] ∧ e.scope check_d5b18d4c8fee_3.context = .yes ∧
      e.sameSubject check_d5b18d4c8fee_3.subject = .yes ∧
      ∀ v ∈ check_d5b18d4c8fee_3.verbs, e.measure v check_d5b18d4c8fee_3.subject = .yes) ∧
    review check_d5b18d4c8fee_3 {e with outcome := f} = ((review check_d5b18d4c8fee_3 e).1, f check_d5b18d4c8fee_3.subject) :=
  ⟨recorded_iff check_d5b18d4c8fee_3 e, outcome_independent check_d5b18d4c8fee_3 e f⟩
example : tests check_d5b18d4c8fee_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第四条（节选）　职工代表大会是企业事业单位、社会组织民主政治建设的基本制度，是协调劳动关系的重要形式，是职工行使民主管理权利的机构，是实行厂务（院、校、所务等）公开的主要载体。
制度和政策行动的记录与成效分核
-/
def check_f5bd4de48afe_4 : Rule :=
  ⟨"职工代表大会是企业事业单位、社会组织民主政治建设的基本制度，是协调劳动关系的重要形式，是职工行使民主管理权利的机构，是", ["实行"], "厂务（院、校、所务等）公开的主要载体"⟩
theorem rule_f5bd4de48afe_4 (e : Evidence) (f : String → Fact) :
    ((review check_f5bd4de48afe_4 e).1 = .recorded ↔
      check_f5bd4de48afe_4.verbs ≠ [] ∧ e.scope check_f5bd4de48afe_4.context = .yes ∧
      e.sameSubject check_f5bd4de48afe_4.subject = .yes ∧
      ∀ v ∈ check_f5bd4de48afe_4.verbs, e.measure v check_f5bd4de48afe_4.subject = .yes) ∧
    review check_f5bd4de48afe_4 {e with outcome := f} = ((review check_f5bd4de48afe_4 e).1, f check_f5bd4de48afe_4.subject) :=
  ⟨recorded_iff check_f5bd4de48afe_4 e, outcome_independent check_f5bd4de48afe_4 e f⟩
example : tests check_f5bd4de48afe_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三条（节选）　艾滋病防治工作坚持预防为主、防治结合、依法防治、科学防治的方针，建立健全政府组织领导、部门各负其责、全社会共同参与的机制，加强宣传教育，采取行为干预和关怀救助等措施，实行综合防治。
制度和政策行动的记录与成效分核
-/
def check_ff72401dd178_3 : Rule :=
  ⟨"艾滋病防治工作", ["坚持"], "预防为主、防治结合、依法防治、科学防治的方针，建立健全政府组织领导、部门各负其责、全社会共同参与的机制，加强宣传教育，采取行为干预和关怀救助等措施，实行综合防治"⟩
theorem rule_ff72401dd178_3 (e : Evidence) (f : String → Fact) :
    ((review check_ff72401dd178_3 e).1 = .recorded ↔
      check_ff72401dd178_3.verbs ≠ [] ∧ e.scope check_ff72401dd178_3.context = .yes ∧
      e.sameSubject check_ff72401dd178_3.subject = .yes ∧
      ∀ v ∈ check_ff72401dd178_3.verbs, e.measure v check_ff72401dd178_3.subject = .yes) ∧
    review check_ff72401dd178_3 {e with outcome := f} = ((review check_ff72401dd178_3 e).1, f check_ff72401dd178_3.subject) :=
  ⟨recorded_iff check_ff72401dd178_3 e, outcome_independent check_ff72401dd178_3 e f⟩
example : tests check_ff72401dd178_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四条（节选）　辅警管理遵循依法规范、责权明晰、严格监督、合理保障的原则。
制度和政策行动的记录与成效分核
-/
def check_9287342dd5f6_4 : Rule :=
  ⟨"辅警管理", ["遵循"], "依法规范、责权明晰、严格监督、合理保障的原则"⟩
theorem rule_9287342dd5f6_4 (e : Evidence) (f : String → Fact) :
    ((review check_9287342dd5f6_4 e).1 = .recorded ↔
      check_9287342dd5f6_4.verbs ≠ [] ∧ e.scope check_9287342dd5f6_4.context = .yes ∧
      e.sameSubject check_9287342dd5f6_4.subject = .yes ∧
      ∀ v ∈ check_9287342dd5f6_4.verbs, e.measure v check_9287342dd5f6_4.subject = .yes) ∧
    review check_9287342dd5f6_4 {e with outcome := f} = ((review check_9287342dd5f6_4 e).1, f check_9287342dd5f6_4.subject) :=
  ⟨recorded_iff check_9287342dd5f6_4 e, outcome_independent check_9287342dd5f6_4 e f⟩
example : tests check_9287342dd5f6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十一条（节选）　开展区域性、行业性集体协商适用本条例规定的集体协商程序。
制度和政策行动的记录与成效分核
-/
def check_505ecf508649_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "区域性、行业性集体协商适用本条例规定的集体协商程序"⟩
theorem rule_505ecf508649_41 (e : Evidence) (f : String → Fact) :
    ((review check_505ecf508649_41 e).1 = .recorded ↔
      check_505ecf508649_41.verbs ≠ [] ∧ e.scope check_505ecf508649_41.context = .yes ∧
      e.sameSubject check_505ecf508649_41.subject = .yes ∧
      ∀ v ∈ check_505ecf508649_41.verbs, e.measure v check_505ecf508649_41.subject = .yes) ∧
    review check_505ecf508649_41 {e with outcome := f} = ((review check_505ecf508649_41 e).1, f check_505ecf508649_41.subject) :=
  ⟨recorded_iff check_505ecf508649_41 e, outcome_independent check_505ecf508649_41 e f⟩
example : tests check_505ecf508649_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三条（节选）　高速公路工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，锚定“五大战略定位”，加强区域统筹、城乡统筹和兵地融合发展，服务人民群众安全、便捷、高效的出行需求，遵循科学规划、便捷顺畅、经济高效、安全可靠、融合衔接、绿色集约、智能先进、建设养护与运营管理服务并重的原则。
制度和政策行动的记录与成效分核
-/
def check_da3c012ad40b_3 : Rule :=
  ⟨"高速公路工作", ["坚持"], "中国共产党的领导，以铸牢中华民族共同体意识为主线，锚定“五大战略定位”，加强区域统筹、城乡统筹和兵地融合发展，服务人民群众安全、便捷、高效的出行需求，遵循科学规划、便捷顺畅、经济高效、安全可靠、融合衔接、绿色集约、智能先进、建设养护与运营管理服务并重的原则"⟩
theorem rule_da3c012ad40b_3 (e : Evidence) (f : String → Fact) :
    ((review check_da3c012ad40b_3 e).1 = .recorded ↔
      check_da3c012ad40b_3.verbs ≠ [] ∧ e.scope check_da3c012ad40b_3.context = .yes ∧
      e.sameSubject check_da3c012ad40b_3.subject = .yes ∧
      ∀ v ∈ check_da3c012ad40b_3.verbs, e.measure v check_da3c012ad40b_3.subject = .yes) ∧
    review check_da3c012ad40b_3 {e with outcome := f} = ((review check_da3c012ad40b_3 e).1, f check_da3c012ad40b_3.subject) :=
  ⟨recorded_iff check_da3c012ad40b_3 e, outcome_independent check_da3c012ad40b_3 e f⟩
example : tests check_da3c012ad40b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第三条（节选）　开发区按照石河子市国民经济和社会发展和规划，坚持科学发展观，坚持以工业项目为主，发展现代制造业、和高附加值服务业，提高招商引资质量，优化出口结构，把开发区建设成为技术先进、环境优良的综合性产业区。
制度和政策行动的记录与成效分核
-/
def check_a07bc7351f03_3 : Rule :=
  ⟨"开发区按照石河子市国民经济和社会发展和规划，", ["坚持"], "科学发展观，坚持以工业项目为主，发展现代制造业、和高附加值服务业，提高招商引资质量，优化出口结构，把开发区建设成为技术先进、环境优良的综合性产业区"⟩
theorem rule_a07bc7351f03_3 (e : Evidence) (f : String → Fact) :
    ((review check_a07bc7351f03_3 e).1 = .recorded ↔
      check_a07bc7351f03_3.verbs ≠ [] ∧ e.scope check_a07bc7351f03_3.context = .yes ∧
      e.sameSubject check_a07bc7351f03_3.subject = .yes ∧
      ∀ v ∈ check_a07bc7351f03_3.verbs, e.measure v check_a07bc7351f03_3.subject = .yes) ∧
    review check_a07bc7351f03_3 {e with outcome := f} = ((review check_a07bc7351f03_3 e).1, f check_a07bc7351f03_3.subject) :=
  ⟨recorded_iff check_a07bc7351f03_3 e, outcome_independent check_a07bc7351f03_3 e f⟩
example : tests check_a07bc7351f03_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
