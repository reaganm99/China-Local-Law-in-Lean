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
第十九条（节选）　健全外商投资保障机制，保障外商投资企业在要素获取、资质许可、经营运行、知识产权保护、标准制定、招标投标、政府采购等方面的国民待遇，支持参与产业链上下游配套协作。
地方行动与政策成效分开记录
-/
def check_c8ed213a6287_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "外商投资保障机制，保障外商投资企业在要素获取、资质许可、经营运行、知识产权保护、标准制定、招标投标、政府采购等方面的国民待遇，支持参与产业链上下游配套协作"⟩
theorem rule_c8ed213a6287_19 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_19 e).1 = .recorded ↔
      check_c8ed213a6287_19.verbs ≠ [] ∧ e.scope check_c8ed213a6287_19.context = .yes ∧
      e.sameSubject check_c8ed213a6287_19.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_19.verbs, e.measure v check_c8ed213a6287_19.subject = .yes) ∧
    review check_c8ed213a6287_19 {e with outcome := f} = ((review check_c8ed213a6287_19 e).1, f check_c8ed213a6287_19.subject) :=
  ⟨recorded_iff check_c8ed213a6287_19 e, outcome_independent check_c8ed213a6287_19 e f⟩
example : tests check_c8ed213a6287_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十条（节选）　支持建设国别产业合作园区，深化产业、人才、技术、经贸合作。
地方行动与政策成效分开记录
-/
def check_c8ed213a6287_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "建设国别产业合作园区，深化产业、人才、技术、经贸合作"⟩
theorem rule_c8ed213a6287_20 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_20 e).1 = .recorded ↔
      check_c8ed213a6287_20.verbs ≠ [] ∧ e.scope check_c8ed213a6287_20.context = .yes ∧
      e.sameSubject check_c8ed213a6287_20.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_20.verbs, e.measure v check_c8ed213a6287_20.subject = .yes) ∧
    review check_c8ed213a6287_20 {e with outcome := f} = ((review check_c8ed213a6287_20 e).1, f check_c8ed213a6287_20.subject) :=
  ⟨recorded_iff check_c8ed213a6287_20 e, outcome_independent check_c8ed213a6287_20 e f⟩
example : tests check_c8ed213a6287_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十四条（节选）　推行海关特殊监管区域货物通关便利化监管措施，推动实施货物按状态分类监管制度。
地方行动与政策成效分开记录
-/
def check_c8ed213a6287_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "海关特殊监管区域货物通关便利化监管措施，推动实施货物按状态分类监管制度"⟩
theorem rule_c8ed213a6287_24 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_24 e).1 = .recorded ↔
      check_c8ed213a6287_24.verbs ≠ [] ∧ e.scope check_c8ed213a6287_24.context = .yes ∧
      e.sameSubject check_c8ed213a6287_24.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_24.verbs, e.measure v check_c8ed213a6287_24.subject = .yes) ∧
    review check_c8ed213a6287_24 {e with outcome := f} = ((review check_c8ed213a6287_24 e).1, f check_c8ed213a6287_24.subject) :=
  ⟨recorded_iff check_c8ed213a6287_24 e, outcome_independent check_c8ed213a6287_24 e f⟩
example : tests check_c8ed213a6287_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十二条（节选）　加快推动数字产业化、产业数字化，支持传统产业转型升级，催生新产业、新业态、新模式。
地方行动与政策成效分开记录
-/
def check_c8ed213a6287_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "推动数字产业化、产业数字化，支持传统产业转型升级，催生新产业、新业态、新模式"⟩
theorem rule_c8ed213a6287_32 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_32 e).1 = .recorded ↔
      check_c8ed213a6287_32.verbs ≠ [] ∧ e.scope check_c8ed213a6287_32.context = .yes ∧
      e.sameSubject check_c8ed213a6287_32.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_32.verbs, e.measure v check_c8ed213a6287_32.subject = .yes) ∧
    review check_c8ed213a6287_32 {e with outcome := f} = ((review check_c8ed213a6287_32 e).1, f check_c8ed213a6287_32.subject) :=
  ⟨recorded_iff check_c8ed213a6287_32 e, outcome_independent check_c8ed213a6287_32 e f⟩
example : tests check_c8ed213a6287_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十五条（节选）　鼓励高等学校、科研院所等开展国际科技创新合作与交流，探索建立符合国际通行规则的跨国技术转移和知识产权分享机制。
地方行动与政策成效分开记录
-/
def check_c8ed213a6287_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等学校、科研院所等开展国际科技创新合作与交流，探索建立符合国际通行规则的跨国技术转移和知识产权分享机制"⟩
theorem rule_c8ed213a6287_45 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_45 e).1 = .recorded ↔
      check_c8ed213a6287_45.verbs ≠ [] ∧ e.scope check_c8ed213a6287_45.context = .yes ∧
      e.sameSubject check_c8ed213a6287_45.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_45.verbs, e.measure v check_c8ed213a6287_45.subject = .yes) ∧
    review check_c8ed213a6287_45 {e with outcome := f} = ((review check_c8ed213a6287_45 e).1, f check_c8ed213a6287_45.subject) :=
  ⟨recorded_iff check_c8ed213a6287_45 e, outcome_independent check_c8ed213a6287_45 e f⟩
example : tests check_c8ed213a6287_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十六条（节选）　鼓励法律服务机构与高等学校、科研院所开展合作，建立法律人才实习实训基地，加强涉外法律人才培养。
地方行动与政策成效分开记录
-/
def check_c8ed213a6287_56 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "法律服务机构与高等学校、科研院所开展合作，建立法律人才实习实训基地，加强涉外法律人才培养"⟩
theorem rule_c8ed213a6287_56 (e : Evidence) (f : String → Fact) :
    ((review check_c8ed213a6287_56 e).1 = .recorded ↔
      check_c8ed213a6287_56.verbs ≠ [] ∧ e.scope check_c8ed213a6287_56.context = .yes ∧
      e.sameSubject check_c8ed213a6287_56.subject = .yes ∧
      ∀ v ∈ check_c8ed213a6287_56.verbs, e.measure v check_c8ed213a6287_56.subject = .yes) ∧
    review check_c8ed213a6287_56 {e with outcome := f} = ((review check_c8ed213a6287_56 e).1, f check_c8ed213a6287_56.subject) :=
  ⟨recorded_iff check_c8ed213a6287_56 e, outcome_independent check_c8ed213a6287_56 e f⟩
example : tests check_c8ed213a6287_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十八条（节选）　开发区设立开发建设投资经营公司以及其它投资开发主体，参与开发区开发建设和投资经营。
地方行动与政策成效分开记录
-/
def check_71aceb39468a_18 : Rule :=
  ⟨"开发区", ["设立"], "开发建设投资经营公司以及其它投资开发主体，参与开发区开发建设和投资经营"⟩
theorem rule_71aceb39468a_18 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_18 e).1 = .recorded ↔
      check_71aceb39468a_18.verbs ≠ [] ∧ e.scope check_71aceb39468a_18.context = .yes ∧
      e.sameSubject check_71aceb39468a_18.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_18.verbs, e.measure v check_71aceb39468a_18.subject = .yes) ∧
    review check_71aceb39468a_18 {e with outcome := f} = ((review check_71aceb39468a_18 e).1, f check_71aceb39468a_18.subject) :=
  ⟨recorded_iff check_71aceb39468a_18 e, outcome_independent check_71aceb39468a_18 e f⟩
example : tests check_71aceb39468a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十一条（节选）　开发区设立专项发展资金，用于产业扶持、人才服务、科研资助、创业扶持、基础设施和公共设施建设等支出。
地方行动与政策成效分开记录
-/
def check_71aceb39468a_31 : Rule :=
  ⟨"开发区", ["设立"], "专项发展资金，用于产业扶持、人才服务、科研资助、创业扶持、基础设施和公共设施建设等支出"⟩
theorem rule_71aceb39468a_31 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_31 e).1 = .recorded ↔
      check_71aceb39468a_31.verbs ≠ [] ∧ e.scope check_71aceb39468a_31.context = .yes ∧
      e.sameSubject check_71aceb39468a_31.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_31.verbs, e.measure v check_71aceb39468a_31.subject = .yes) ∧
    review check_71aceb39468a_31 {e with outcome := f} = ((review check_71aceb39468a_31 e).1, f check_71aceb39468a_31.subject) :=
  ⟨recorded_iff check_71aceb39468a_31 e, outcome_independent check_71aceb39468a_31 e f⟩
example : tests check_71aceb39468a_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十四条（节选）　开发区培育上市后备资源，支持企业上市、融资。
地方行动与政策成效分开记录
-/
def check_71aceb39468a_34 : Rule :=
  ⟨"开发区", ["培育"], "上市后备资源，支持企业上市、融资"⟩
theorem rule_71aceb39468a_34 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_34 e).1 = .recorded ↔
      check_71aceb39468a_34.verbs ≠ [] ∧ e.scope check_71aceb39468a_34.context = .yes ∧
      e.sameSubject check_71aceb39468a_34.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_34.verbs, e.measure v check_71aceb39468a_34.subject = .yes) ∧
    review check_71aceb39468a_34 {e with outcome := f} = ((review check_71aceb39468a_34 e).1, f check_71aceb39468a_34.subject) :=
  ⟨recorded_iff check_71aceb39468a_34 e, outcome_independent check_71aceb39468a_34 e f⟩
example : tests check_71aceb39468a_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十四条（节选）　支持外汇市场建设，推动与中亚国家按规定开展人民币双向贷款、境外放款、境外融资和人民币购售业务。
地方行动与政策成效分开记录
-/
def check_8f1bbb8eef54_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "外汇市场建设，推动与中亚国家按规定开展人民币双向贷款、境外放款、境外融资和人民币购售业务"⟩
theorem rule_8f1bbb8eef54_34 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_34 e).1 = .recorded ↔
      check_8f1bbb8eef54_34.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_34.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_34.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_34.verbs, e.measure v check_8f1bbb8eef54_34.subject = .yes) ∧
    review check_8f1bbb8eef54_34 {e with outcome := f} = ((review check_8f1bbb8eef54_34 e).1, f check_8f1bbb8eef54_34.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_34 e, outcome_independent check_8f1bbb8eef54_34 e f⟩
example : tests check_8f1bbb8eef54_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十七条（节选）　支持产业链龙头企业和领军型企业联合上下游，整合创新资源要素，促进产业链与创新链融合，提高企业自主创新能力、资源整合力、企业家影响力以及品牌知名度。
地方行动与政策成效分开记录
-/
def check_8f1bbb8eef54_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "产业链龙头企业和领军型企业联合上下游，整合创新资源要素，促进产业链与创新链融合，提高企业自主创新能力、资源整合力、企业家影响力以及品牌知名度"⟩
theorem rule_8f1bbb8eef54_37 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_37 e).1 = .recorded ↔
      check_8f1bbb8eef54_37.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_37.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_37.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_37.verbs, e.measure v check_8f1bbb8eef54_37.subject = .yes) ∧
    review check_8f1bbb8eef54_37 {e with outcome := f} = ((review check_8f1bbb8eef54_37 e).1, f check_8f1bbb8eef54_37.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_37 e, outcome_independent check_8f1bbb8eef54_37 e f⟩
example : tests check_8f1bbb8eef54_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四十五条（节选）　鼓励创新合作方式，加强与中亚国家经贸、投资、产业、人文合作交流，开展安全、文化、旅游、医疗（康养）、教育、科技等多领域、多层次的合作。
地方行动与政策成效分开记录
-/
def check_8f1bbb8eef54_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "创新合作方式，加强与中亚国家经贸、投资、产业、人文合作交流，开展安全、文化、旅游、医疗（康养）、教育、科技等多领域、多层次的合作"⟩
theorem rule_8f1bbb8eef54_45 (e : Evidence) (f : String → Fact) :
    ((review check_8f1bbb8eef54_45 e).1 = .recorded ↔
      check_8f1bbb8eef54_45.verbs ≠ [] ∧ e.scope check_8f1bbb8eef54_45.context = .yes ∧
      e.sameSubject check_8f1bbb8eef54_45.subject = .yes ∧
      ∀ v ∈ check_8f1bbb8eef54_45.verbs, e.measure v check_8f1bbb8eef54_45.subject = .yes) ∧
    review check_8f1bbb8eef54_45 {e with outcome := f} = ((review check_8f1bbb8eef54_45 e).1, f check_8f1bbb8eef54_45.subject) :=
  ⟨recorded_iff check_8f1bbb8eef54_45 e, outcome_independent check_8f1bbb8eef54_45 e f⟩
example : tests check_8f1bbb8eef54_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十四条（节选）　支持基层医疗卫生机构按照国家规定的服务标准和规范开展针对老年人、儿童、妇女、慢病患者的中医药健康管理服务。
地方行动与政策成效分开记录
-/
def check_731d4972a73f_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "基层医疗卫生机构按照国家规定的服务标准和规范开展针对老年人、儿童、妇女、慢病患者的中医药健康管理服务"⟩
theorem rule_731d4972a73f_14 (e : Evidence) (f : String → Fact) :
    ((review check_731d4972a73f_14 e).1 = .recorded ↔
      check_731d4972a73f_14.verbs ≠ [] ∧ e.scope check_731d4972a73f_14.context = .yes ∧
      e.sameSubject check_731d4972a73f_14.subject = .yes ∧
      ∀ v ∈ check_731d4972a73f_14.verbs, e.measure v check_731d4972a73f_14.subject = .yes) ∧
    review check_731d4972a73f_14 {e with outcome := f} = ((review check_731d4972a73f_14 e).1, f check_731d4972a73f_14.subject) :=
  ⟨recorded_iff check_731d4972a73f_14 e, outcome_independent check_731d4972a73f_14 e f⟩
example : tests check_731d4972a73f_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十七条（节选）　鼓励对已上市中药进行再评价和改良，培育具有竞争力的新疆中药优势品种和特色品牌。
地方行动与政策成效分开记录
-/
def check_731d4972a73f_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "对已上市中药进行再评价和改良，培育具有竞争力的新疆中药优势品种和特色品牌"⟩
theorem rule_731d4972a73f_37 (e : Evidence) (f : String → Fact) :
    ((review check_731d4972a73f_37 e).1 = .recorded ↔
      check_731d4972a73f_37.verbs ≠ [] ∧ e.scope check_731d4972a73f_37.context = .yes ∧
      e.sameSubject check_731d4972a73f_37.subject = .yes ∧
      ∀ v ∈ check_731d4972a73f_37.verbs, e.measure v check_731d4972a73f_37.subject = .yes) ∧
    review check_731d4972a73f_37 {e with outcome := f} = ((review check_731d4972a73f_37 e).1, f check_731d4972a73f_37.subject) :=
  ⟨recorded_iff check_731d4972a73f_37 e, outcome_independent check_731d4972a73f_37 e f⟩
example : tests check_731d4972a73f_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二条（节选）　常务委员会坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，完整准确贯彻新时代党的治疆方略，依照法定职权、法定程序举行会议、行使职权，履行职责、开展工作，保证宪法、法律和法规在自治区行政区域内的实施。
地方行动与政策成效分开记录
-/
def check_f9fdba8a2601_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，完整准确贯彻新时代党的治疆方略，依照法定职权、法定程序举行会议、行使职权，履行职责、开展工作，保证宪法、法律和法规在自治区行政区域内的实施"⟩
theorem rule_f9fdba8a2601_2 (e : Evidence) (f : String → Fact) :
    ((review check_f9fdba8a2601_2 e).1 = .recorded ↔
      check_f9fdba8a2601_2.verbs ≠ [] ∧ e.scope check_f9fdba8a2601_2.context = .yes ∧
      e.sameSubject check_f9fdba8a2601_2.subject = .yes ∧
      ∀ v ∈ check_f9fdba8a2601_2.verbs, e.measure v check_f9fdba8a2601_2.subject = .yes) ∧
    review check_f9fdba8a2601_2 {e with outcome := f} = ((review check_f9fdba8a2601_2 e).1, f check_f9fdba8a2601_2.subject) :=
  ⟨recorded_iff check_f9fdba8a2601_2 e, outcome_independent check_f9fdba8a2601_2 e f⟩
example : tests check_f9fdba8a2601_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，听取和反映人民的意见和要求，体现人民意志，保障人民权益，始终同人民保持密切联系，为人民服务、对人民负责、受人民监督。
地方行动与政策成效分开记录
-/
def check_f9fdba8a2601_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，听取和反映人民的意见和要求，体现人民意志，保障人民权益，始终同人民保持密切联系，为人民服务、对人民负责、受人民监督"⟩
theorem rule_f9fdba8a2601_3 (e : Evidence) (f : String → Fact) :
    ((review check_f9fdba8a2601_3 e).1 = .recorded ↔
      check_f9fdba8a2601_3.verbs ≠ [] ∧ e.scope check_f9fdba8a2601_3.context = .yes ∧
      e.sameSubject check_f9fdba8a2601_3.subject = .yes ∧
      ∀ v ∈ check_f9fdba8a2601_3.verbs, e.measure v check_f9fdba8a2601_3.subject = .yes) ∧
    review check_f9fdba8a2601_3 {e with outcome := f} = ((review check_f9fdba8a2601_3 e).1, f check_f9fdba8a2601_3.subject) :=
  ⟨recorded_iff check_f9fdba8a2601_3 e, outcome_independent check_f9fdba8a2601_3 e f⟩
example : tests check_f9fdba8a2601_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十二条（节选）　鼓励和支持在区内外开展保密工作交流与合作。
同一事项的两项地方行动记录
-/
def check_9e7a6b658a8c_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "在区内外开展保密工作交流与合作"⟩
theorem rule_9e7a6b658a8c_12 (e : Evidence) (f : String → Fact) :
    ((review check_9e7a6b658a8c_12 e).1 = .recorded ↔
      check_9e7a6b658a8c_12.verbs ≠ [] ∧ e.scope check_9e7a6b658a8c_12.context = .yes ∧
      e.sameSubject check_9e7a6b658a8c_12.subject = .yes ∧
      ∀ v ∈ check_9e7a6b658a8c_12.verbs, e.measure v check_9e7a6b658a8c_12.subject = .yes) ∧
    review check_9e7a6b658a8c_12 {e with outcome := f} = ((review check_9e7a6b658a8c_12 e).1, f check_9e7a6b658a8c_12.subject) :=
  ⟨recorded_iff check_9e7a6b658a8c_12 e, outcome_independent check_9e7a6b658a8c_12 e f⟩
example : tests check_9e7a6b658a8c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十四条（节选）　保密行政管理部门加强对机关、单位信息汇聚、关联后保密工作的指导。
地方行动与政策成效分开记录
-/
def check_9e7a6b658a8c_24 : Rule :=
  ⟨"保密行政管理部门", ["加强"], "对机关、单位信息汇聚、关联后保密工作的指导"⟩
theorem rule_9e7a6b658a8c_24 (e : Evidence) (f : String → Fact) :
    ((review check_9e7a6b658a8c_24 e).1 = .recorded ↔
      check_9e7a6b658a8c_24.verbs ≠ [] ∧ e.scope check_9e7a6b658a8c_24.context = .yes ∧
      e.sameSubject check_9e7a6b658a8c_24.subject = .yes ∧
      ∀ v ∈ check_9e7a6b658a8c_24.verbs, e.measure v check_9e7a6b658a8c_24.subject = .yes) ∧
    review check_9e7a6b658a8c_24 {e with outcome := f} = ((review check_9e7a6b658a8c_24 e).1, f check_9e7a6b658a8c_24.subject) :=
  ⟨recorded_iff check_9e7a6b658a8c_24 e, outcome_independent check_9e7a6b658a8c_24 e f⟩
example : tests check_9e7a6b658a8c_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十六条（节选）　自治区保密行政管理部门设立举报平台，畅通举报渠道，完善奖励机制。
地方行动与政策成效分开记录
-/
def check_9e7a6b658a8c_36 : Rule :=
  ⟨"自治区保密行政管理部门", ["设立"], "举报平台，畅通举报渠道，完善奖励机制"⟩
theorem rule_9e7a6b658a8c_36 (e : Evidence) (f : String → Fact) :
    ((review check_9e7a6b658a8c_36 e).1 = .recorded ↔
      check_9e7a6b658a8c_36.verbs ≠ [] ∧ e.scope check_9e7a6b658a8c_36.context = .yes ∧
      e.sameSubject check_9e7a6b658a8c_36.subject = .yes ∧
      ∀ v ∈ check_9e7a6b658a8c_36.verbs, e.measure v check_9e7a6b658a8c_36.subject = .yes) ∧
    review check_9e7a6b658a8c_36 {e with outcome := f} = ((review check_9e7a6b658a8c_36 e).1, f check_9e7a6b658a8c_36.subject) :=
  ⟨recorded_iff check_9e7a6b658a8c_36 e, outcome_independent check_9e7a6b658a8c_36 e f⟩
example : tests check_9e7a6b658a8c_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十七条（节选）　自治区支持兵团和地方融合发展口岸经济，完善人才交流机制，推动交通、能源、信息、水利等基础设施互联互通，教育、医疗、社会保障等公共服务共建共享，建立健全兵地一体的公共服务体系。
地方行动与政策成效分开记录
-/
def check_a60e4d438bfa_17 : Rule :=
  ⟨"自治区", ["支持"], "兵团和地方融合发展口岸经济，完善人才交流机制，推动交通、能源、信息、水利等基础设施互联互通，教育、医疗、社会保障等公共服务共建共享，建立健全兵地一体的公共服务体系"⟩
theorem rule_a60e4d438bfa_17 (e : Evidence) (f : String → Fact) :
    ((review check_a60e4d438bfa_17 e).1 = .recorded ↔
      check_a60e4d438bfa_17.verbs ≠ [] ∧ e.scope check_a60e4d438bfa_17.context = .yes ∧
      e.sameSubject check_a60e4d438bfa_17.subject = .yes ∧
      ∀ v ∈ check_a60e4d438bfa_17.verbs, e.measure v check_a60e4d438bfa_17.subject = .yes) ∧
    review check_a60e4d438bfa_17 {e with outcome := f} = ((review check_a60e4d438bfa_17 e).1, f check_a60e4d438bfa_17.subject) :=
  ⟨recorded_iff check_a60e4d438bfa_17 e, outcome_independent check_a60e4d438bfa_17 e f⟩
example : tests check_a60e4d438bfa_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十四条（节选）　鼓励境内企业通过合资、合作、并购、参股等多种方式，与共建“一带一路”国家在能源资源、新材料、特色医药、农产品种植等领域开展投资合作。
地方行动与政策成效分开记录
-/
def check_a60e4d438bfa_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "境内企业通过合资、合作、并购、参股等多种方式，与共建“一带一路”国家在能源资源、新材料、特色医药、农产品种植等领域开展投资合作"⟩
theorem rule_a60e4d438bfa_24 (e : Evidence) (f : String → Fact) :
    ((review check_a60e4d438bfa_24 e).1 = .recorded ↔
      check_a60e4d438bfa_24.verbs ≠ [] ∧ e.scope check_a60e4d438bfa_24.context = .yes ∧
      e.sameSubject check_a60e4d438bfa_24.subject = .yes ∧
      ∀ v ∈ check_a60e4d438bfa_24.verbs, e.measure v check_a60e4d438bfa_24.subject = .yes) ∧
    review check_a60e4d438bfa_24 {e with outcome := f} = ((review check_a60e4d438bfa_24 e).1, f check_a60e4d438bfa_24.subject) :=
  ⟨recorded_iff check_a60e4d438bfa_24 e, outcome_independent check_a60e4d438bfa_24 e f⟩
example : tests check_a60e4d438bfa_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十六条（节选）　鼓励和支持行业协会、商会等社会组织参与促进口岸经济发展工作，利用中国—亚欧博览会等展会平台，与共建“一带一路”国家开展经贸、投资、金融、人才、法律实务等方面的交流。
同一事项的两项地方行动记录
-/
def check_a60e4d438bfa_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "行业协会、商会等社会组织参与促进口岸经济发展工作，利用中国—亚欧博览会等展会平台，与共建“一带一路”国家开展经贸、投资、金融、人才、法律实务等方面的交流"⟩
theorem rule_a60e4d438bfa_26 (e : Evidence) (f : String → Fact) :
    ((review check_a60e4d438bfa_26 e).1 = .recorded ↔
      check_a60e4d438bfa_26.verbs ≠ [] ∧ e.scope check_a60e4d438bfa_26.context = .yes ∧
      e.sameSubject check_a60e4d438bfa_26.subject = .yes ∧
      ∀ v ∈ check_a60e4d438bfa_26.verbs, e.measure v check_a60e4d438bfa_26.subject = .yes) ∧
    review check_a60e4d438bfa_26 {e with outcome := f} = ((review check_a60e4d438bfa_26 e).1, f check_a60e4d438bfa_26.subject) :=
  ⟨recorded_iff check_a60e4d438bfa_26 e, outcome_independent check_a60e4d438bfa_26 e f⟩
example : tests check_a60e4d438bfa_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第八条（节选）　鼓励司法鉴定机构开展相关理论研究和技术研发创新，加强技术装备、人才队伍建设和信息化建设，推动司法鉴定机构高水平、高质量发展。
地方行动与政策成效分开记录
-/
def check_4a59f2d6ac94_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "司法鉴定机构开展相关理论研究和技术研发创新，加强技术装备、人才队伍建设和信息化建设，推动司法鉴定机构高水平、高质量发展"⟩
theorem rule_4a59f2d6ac94_8 (e : Evidence) (f : String → Fact) :
    ((review check_4a59f2d6ac94_8 e).1 = .recorded ↔
      check_4a59f2d6ac94_8.verbs ≠ [] ∧ e.scope check_4a59f2d6ac94_8.context = .yes ∧
      e.sameSubject check_4a59f2d6ac94_8.subject = .yes ∧
      ∀ v ∈ check_4a59f2d6ac94_8.verbs, e.measure v check_4a59f2d6ac94_8.subject = .yes) ∧
    review check_4a59f2d6ac94_8 {e with outcome := f} = ((review check_4a59f2d6ac94_8 e).1, f check_4a59f2d6ac94_8.subject) :=
  ⟨recorded_iff check_4a59f2d6ac94_8 e, outcome_independent check_4a59f2d6ac94_8 e f⟩
example : tests check_4a59f2d6ac94_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十四条（节选）　塔委会、执行委员会开展工作所需行政经费列入自治区财政预算。
地方行动与政策成效分开记录
-/
def check_8786994bacf9_14 : Rule :=
  ⟨"塔委会、执行委员会", ["开展"], "工作所需行政经费列入自治区财政预算"⟩
theorem rule_8786994bacf9_14 (e : Evidence) (f : String → Fact) :
    ((review check_8786994bacf9_14 e).1 = .recorded ↔
      check_8786994bacf9_14.verbs ≠ [] ∧ e.scope check_8786994bacf9_14.context = .yes ∧
      e.sameSubject check_8786994bacf9_14.subject = .yes ∧
      ∀ v ∈ check_8786994bacf9_14.verbs, e.measure v check_8786994bacf9_14.subject = .yes) ∧
    review check_8786994bacf9_14 {e with outcome := f} = ((review check_8786994bacf9_14 e).1, f check_8786994bacf9_14.subject) :=
  ⟨recorded_iff check_8786994bacf9_14 e, outcome_independent check_8786994bacf9_14 e f⟩
example : tests check_8786994bacf9_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十九条（节选）　鼓励男女双方进行婚前医学检查或者相关健康体检。
地方行动与政策成效分开记录
-/
def check_6f3e0f6994b1_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "男女双方进行婚前医学检查或者相关健康体检"⟩
theorem rule_6f3e0f6994b1_29 (e : Evidence) (f : String → Fact) :
    ((review check_6f3e0f6994b1_29 e).1 = .recorded ↔
      check_6f3e0f6994b1_29.verbs ≠ [] ∧ e.scope check_6f3e0f6994b1_29.context = .yes ∧
      e.sameSubject check_6f3e0f6994b1_29.subject = .yes ∧
      ∀ v ∈ check_6f3e0f6994b1_29.verbs, e.measure v check_6f3e0f6994b1_29.subject = .yes) ∧
    review check_6f3e0f6994b1_29 {e with outcome := f} = ((review check_6f3e0f6994b1_29 e).1, f check_6f3e0f6994b1_29.subject) :=
  ⟨recorded_iff check_6f3e0f6994b1_29 e, outcome_independent check_6f3e0f6994b1_29 e f⟩
example : tests check_6f3e0f6994b1_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十六条（节选）　鼓励和支持农民专业合作社建立健全农产品生产检测、记录以及包装或者附加标识等质量安全追溯管理制度。
同一事项的两项地方行动记录
-/
def check_1bb28c7ffae0_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "农民专业合作社建立健全农产品生产检测、记录以及包装或者附加标识等质量安全追溯管理制度"⟩
theorem rule_1bb28c7ffae0_36 (e : Evidence) (f : String → Fact) :
    ((review check_1bb28c7ffae0_36 e).1 = .recorded ↔
      check_1bb28c7ffae0_36.verbs ≠ [] ∧ e.scope check_1bb28c7ffae0_36.context = .yes ∧
      e.sameSubject check_1bb28c7ffae0_36.subject = .yes ∧
      ∀ v ∈ check_1bb28c7ffae0_36.verbs, e.measure v check_1bb28c7ffae0_36.subject = .yes) ∧
    review check_1bb28c7ffae0_36 {e with outcome := f} = ((review check_1bb28c7ffae0_36 e).1, f check_1bb28c7ffae0_36.subject) :=
  ⟨recorded_iff check_1bb28c7ffae0_36 e, outcome_independent check_1bb28c7ffae0_36 e f⟩
example : tests check_1bb28c7ffae0_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十二条（节选）　自治区鼓励符合国家规定条件的人员考取执业兽医资格证书；
地方行动与政策成效分开记录
-/
def check_63e1be03f22c_32 : Rule :=
  ⟨"自治区", ["鼓励"], "符合国家规定条件的人员考取执业兽医资格证书"⟩
theorem rule_63e1be03f22c_32 (e : Evidence) (f : String → Fact) :
    ((review check_63e1be03f22c_32 e).1 = .recorded ↔
      check_63e1be03f22c_32.verbs ≠ [] ∧ e.scope check_63e1be03f22c_32.context = .yes ∧
      e.sameSubject check_63e1be03f22c_32.subject = .yes ∧
      ∀ v ∈ check_63e1be03f22c_32.verbs, e.measure v check_63e1be03f22c_32.subject = .yes) ∧
    review check_63e1be03f22c_32 {e with outcome := f} = ((review check_63e1be03f22c_32 e).1, f check_63e1be03f22c_32.subject) :=
  ⟨recorded_iff check_63e1be03f22c_32 e, outcome_independent check_63e1be03f22c_32 e f⟩
example : tests check_63e1be03f22c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十七条（节选）　鼓励和支持高等院校、职业学校设立档案学等相关专业，建设档案人才培养培训基地和职业技能实训基地，加强创新型、管理型、技能型档案专业人才培养培训。
同一事项的两项地方行动记录
-/
def check_0a95932082e7_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "高等院校、职业学校设立档案学等相关专业，建设档案人才培养培训基地和职业技能实训基地，加强创新型、管理型、技能型档案专业人才培养培训"⟩
theorem rule_0a95932082e7_17 (e : Evidence) (f : String → Fact) :
    ((review check_0a95932082e7_17 e).1 = .recorded ↔
      check_0a95932082e7_17.verbs ≠ [] ∧ e.scope check_0a95932082e7_17.context = .yes ∧
      e.sameSubject check_0a95932082e7_17.subject = .yes ∧
      ∀ v ∈ check_0a95932082e7_17.verbs, e.measure v check_0a95932082e7_17.subject = .yes) ∧
    review check_0a95932082e7_17 {e with outcome := f} = ((review check_0a95932082e7_17 e).1, f check_0a95932082e7_17.subject) :=
  ⟨recorded_iff check_0a95932082e7_17 e, outcome_independent check_0a95932082e7_17 e f⟩
example : tests check_0a95932082e7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第三条（节选）　鼓励和支持开展野生动物科学研究与应用，秉持生态文明理念，推动绿色发展。
同一事项的两项地方行动记录
-/
def check_305ee87dcfeb_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "开展野生动物科学研究与应用，秉持生态文明理念，推动绿色发展"⟩
theorem rule_305ee87dcfeb_3 (e : Evidence) (f : String → Fact) :
    ((review check_305ee87dcfeb_3 e).1 = .recorded ↔
      check_305ee87dcfeb_3.verbs ≠ [] ∧ e.scope check_305ee87dcfeb_3.context = .yes ∧
      e.sameSubject check_305ee87dcfeb_3.subject = .yes ∧
      ∀ v ∈ check_305ee87dcfeb_3.verbs, e.measure v check_305ee87dcfeb_3.subject = .yes) ∧
    review check_305ee87dcfeb_3 {e with outcome := f} = ((review check_305ee87dcfeb_3 e).1, f check_305ee87dcfeb_3.subject) :=
  ⟨recorded_iff check_305ee87dcfeb_3 e, outcome_independent check_305ee87dcfeb_3 e f⟩
example : tests check_305ee87dcfeb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第七条（节选）　鼓励公民、法人和其他组织依法通过捐赠、资助、志愿服务等方式参与野生动物保护活动，支持野生动物保护公益事业。
地方行动与政策成效分开记录
-/
def check_305ee87dcfeb_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民、法人和其他组织依法通过捐赠、资助、志愿服务等方式参与野生动物保护活动，支持野生动物保护公益事业"⟩
theorem rule_305ee87dcfeb_7 (e : Evidence) (f : String → Fact) :
    ((review check_305ee87dcfeb_7 e).1 = .recorded ↔
      check_305ee87dcfeb_7.verbs ≠ [] ∧ e.scope check_305ee87dcfeb_7.context = .yes ∧
      e.sameSubject check_305ee87dcfeb_7.subject = .yes ∧
      ∀ v ∈ check_305ee87dcfeb_7.verbs, e.measure v check_305ee87dcfeb_7.subject = .yes) ∧
    review check_305ee87dcfeb_7 {e with outcome := f} = ((review check_305ee87dcfeb_7 e).1, f check_305ee87dcfeb_7.subject) :=
  ⟨recorded_iff check_305ee87dcfeb_7 e, outcome_independent check_305ee87dcfeb_7 e f⟩
example : tests check_305ee87dcfeb_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十六条（节选）　建立完善扫黑除恶常态化机制，持续加强行业领域监管和整治，保障人民群众安居乐业。
地方行动与政策成效分开记录
-/
def check_3daff42bd4b6_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善扫黑除恶常态化机制，持续加强行业领域监管和整治，保障人民群众安居乐业"⟩
theorem rule_3daff42bd4b6_16 (e : Evidence) (f : String → Fact) :
    ((review check_3daff42bd4b6_16 e).1 = .recorded ↔
      check_3daff42bd4b6_16.verbs ≠ [] ∧ e.scope check_3daff42bd4b6_16.context = .yes ∧
      e.sameSubject check_3daff42bd4b6_16.subject = .yes ∧
      ∀ v ∈ check_3daff42bd4b6_16.verbs, e.measure v check_3daff42bd4b6_16.subject = .yes) ∧
    review check_3daff42bd4b6_16 {e with outcome := f} = ((review check_3daff42bd4b6_16 e).1, f check_3daff42bd4b6_16.subject) :=
  ⟨recorded_iff check_3daff42bd4b6_16 e, outcome_independent check_3daff42bd4b6_16 e f⟩
example : tests check_3daff42bd4b6_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十三条（节选）　县级以上人民政府农业农村、工业和信息化、发展改革部门支持、引导棉花生产经营者开展棉花产业技术交流与合作，鼓励种植、采收、加工设备更新改造和转型升级，优化加工工艺，推广应用智能化、绿色化装备。
同一事项的两项地方行动记录
-/
def check_f236b964ad48_23 : Rule :=
  ⟨"县级以上人民政府农业农村、工业和信息化、发展改革部门", ["支持", "引导"], "棉花生产经营者开展棉花产业技术交流与合作，鼓励种植、采收、加工设备更新改造和转型升级，优化加工工艺，推广应用智能化、绿色化装备"⟩
theorem rule_f236b964ad48_23 (e : Evidence) (f : String → Fact) :
    ((review check_f236b964ad48_23 e).1 = .recorded ↔
      check_f236b964ad48_23.verbs ≠ [] ∧ e.scope check_f236b964ad48_23.context = .yes ∧
      e.sameSubject check_f236b964ad48_23.subject = .yes ∧
      ∀ v ∈ check_f236b964ad48_23.verbs, e.measure v check_f236b964ad48_23.subject = .yes) ∧
    review check_f236b964ad48_23 {e with outcome := f} = ((review check_f236b964ad48_23 e).1, f check_f236b964ad48_23.subject) :=
  ⟨recorded_iff check_f236b964ad48_23 e, outcome_independent check_f236b964ad48_23 e f⟩
example : tests check_f236b964ad48_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十四条（节选）　自治区实施“新疆棉花”品牌战略，推进新疆棉花棉纺优质品牌培育，建立健全棉花质量认证体系，协同提升“新疆棉花”公共品牌价值，拓展棉花棉纺国内外市场。
地方行动与政策成效分开记录
-/
def check_f236b964ad48_24 : Rule :=
  ⟨"自治区", ["实施"], "“新疆棉花”品牌战略，推进新疆棉花棉纺优质品牌培育，建立健全棉花质量认证体系，协同提升“新疆棉花”公共品牌价值，拓展棉花棉纺国内外市场"⟩
theorem rule_f236b964ad48_24 (e : Evidence) (f : String → Fact) :
    ((review check_f236b964ad48_24 e).1 = .recorded ↔
      check_f236b964ad48_24.verbs ≠ [] ∧ e.scope check_f236b964ad48_24.context = .yes ∧
      e.sameSubject check_f236b964ad48_24.subject = .yes ∧
      ∀ v ∈ check_f236b964ad48_24.verbs, e.measure v check_f236b964ad48_24.subject = .yes) ∧
    review check_f236b964ad48_24 {e with outcome := f} = ((review check_f236b964ad48_24 e).1, f check_f236b964ad48_24.subject) :=
  ⟨recorded_iff check_f236b964ad48_24 e, outcome_independent check_f236b964ad48_24 e f⟩
example : tests check_f236b964ad48_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十八条（节选）　鼓励棉花企业、科研院所、高等学校、检验检测机构等开展质量追溯等关键技术攻关，协同推动科技赋能，构建新疆棉花产业安全保障体系。
地方行动与政策成效分开记录
-/
def check_f236b964ad48_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "棉花企业、科研院所、高等学校、检验检测机构等开展质量追溯等关键技术攻关，协同推动科技赋能，构建新疆棉花产业安全保障体系"⟩
theorem rule_f236b964ad48_28 (e : Evidence) (f : String → Fact) :
    ((review check_f236b964ad48_28 e).1 = .recorded ↔
      check_f236b964ad48_28.verbs ≠ [] ∧ e.scope check_f236b964ad48_28.context = .yes ∧
      e.sameSubject check_f236b964ad48_28.subject = .yes ∧
      ∀ v ∈ check_f236b964ad48_28.verbs, e.measure v check_f236b964ad48_28.subject = .yes) ∧
    review check_f236b964ad48_28 {e with outcome := f} = ((review check_f236b964ad48_28 e).1, f check_f236b964ad48_28.subject) :=
  ⟨recorded_iff check_f236b964ad48_28 e, outcome_independent check_f236b964ad48_28 e f⟩
example : tests check_f236b964ad48_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第七条（节选）　自治区支持高等学校、科研机构、企业和社会组织开展湿地保护科学技术研究和成果转化应用，加强湿地保护科技交流和人才培养，提高湿地保护科学技术水平。
地方行动与政策成效分开记录
-/
def check_a8a0ffc29d56_7 : Rule :=
  ⟨"自治区", ["支持"], "高等学校、科研机构、企业和社会组织开展湿地保护科学技术研究和成果转化应用，加强湿地保护科技交流和人才培养，提高湿地保护科学技术水平"⟩
theorem rule_a8a0ffc29d56_7 (e : Evidence) (f : String → Fact) :
    ((review check_a8a0ffc29d56_7 e).1 = .recorded ↔
      check_a8a0ffc29d56_7.verbs ≠ [] ∧ e.scope check_a8a0ffc29d56_7.context = .yes ∧
      e.sameSubject check_a8a0ffc29d56_7.subject = .yes ∧
      ∀ v ∈ check_a8a0ffc29d56_7.verbs, e.measure v check_a8a0ffc29d56_7.subject = .yes) ∧
    review check_a8a0ffc29d56_7 {e with outcome := f} = ((review check_a8a0ffc29d56_7 e).1, f check_a8a0ffc29d56_7.subject) :=
  ⟨recorded_iff check_a8a0ffc29d56_7 e, outcome_independent check_a8a0ffc29d56_7 e f⟩
example : tests check_a8a0ffc29d56_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十六条（节选）　倡导公民树立全面、均衡、适量、科学的饮食习惯，革除滥食野生动物陋习，控烟限酒，适量运动，避免沉溺电子产品，保持充足睡眠。
地方行动与政策成效分开记录
-/
def check_a50b22545b23_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "公民树立全面、均衡、适量、科学的饮食习惯，革除滥食野生动物陋习，控烟限酒，适量运动，避免沉溺电子产品，保持充足睡眠"⟩
theorem rule_a50b22545b23_26 (e : Evidence) (f : String → Fact) :
    ((review check_a50b22545b23_26 e).1 = .recorded ↔
      check_a50b22545b23_26.verbs ≠ [] ∧ e.scope check_a50b22545b23_26.context = .yes ∧
      e.sameSubject check_a50b22545b23_26.subject = .yes ∧
      ∀ v ∈ check_a50b22545b23_26.verbs, e.measure v check_a50b22545b23_26.subject = .yes) ∧
    review check_a50b22545b23_26 {e with outcome := f} = ((review check_a50b22545b23_26 e).1, f check_a50b22545b23_26.subject) :=
  ⟨recorded_iff check_a50b22545b23_26 e, outcome_independent check_a50b22545b23_26 e f⟩
example : tests check_a50b22545b23_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十五条（节选）　鼓励保险企业开展环境污染责任保险；
地方行动与政策成效分开记录
-/
def check_b58c4cce1097_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "保险企业开展环境污染责任保险"⟩
theorem rule_b58c4cce1097_55 (e : Evidence) (f : String → Fact) :
    ((review check_b58c4cce1097_55 e).1 = .recorded ↔
      check_b58c4cce1097_55.verbs ≠ [] ∧ e.scope check_b58c4cce1097_55.context = .yes ∧
      e.sameSubject check_b58c4cce1097_55.subject = .yes ∧
      ∀ v ∈ check_b58c4cce1097_55.verbs, e.measure v check_b58c4cce1097_55.subject = .yes) ∧
    review check_b58c4cce1097_55 {e with outcome := f} = ((review check_b58c4cce1097_55 e).1, f check_b58c4cce1097_55.subject) :=
  ⟨recorded_iff check_b58c4cce1097_55 e, outcome_independent check_b58c4cce1097_55 e f⟩
example : tests check_b58c4cce1097_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第七条（节选）　各级人民政府保障国有矿业经济的巩固和发展，对集体矿山企业和个体采矿实行积极扶持、合理规划、正确引导、加强管理的方针，鼓励国内外投资者依法进行矿产资源勘查和开办矿山企业，保护探矿权人和采矿权人的合法权益不受侵犯，维护依法划定的勘查作业区和矿山企业矿区范围内正常的工作、生产秩序。
地方行动与政策成效分开记录
-/
def check_262cd64c1084_7 : Rule :=
  ⟨"各级人民政府", ["保障"], "国有矿业经济的巩固和发展，对集体矿山企业和个体采矿实行积极扶持、合理规划、正确引导、加强管理的方针，鼓励国内外投资者依法进行矿产资源勘查和开办矿山企业，保护探矿权人和采矿权人的合法权益不受侵犯，维护依法划定的勘查作业区和矿山企业矿区范围内正常的工作、生产秩序"⟩
theorem rule_262cd64c1084_7 (e : Evidence) (f : String → Fact) :
    ((review check_262cd64c1084_7 e).1 = .recorded ↔
      check_262cd64c1084_7.verbs ≠ [] ∧ e.scope check_262cd64c1084_7.context = .yes ∧
      e.sameSubject check_262cd64c1084_7.subject = .yes ∧
      ∀ v ∈ check_262cd64c1084_7.verbs, e.measure v check_262cd64c1084_7.subject = .yes) ∧
    review check_262cd64c1084_7 {e with outcome := f} = ((review check_262cd64c1084_7 e).1, f check_262cd64c1084_7.subject) :=
  ⟨recorded_iff check_262cd64c1084_7 e, outcome_independent check_262cd64c1084_7 e f⟩
example : tests check_262cd64c1084_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第十五条（节选）　自治区人民政府加强对重点领域项目、人才、基地、资金一体化配置，推动产学研用紧密合作，统筹优势科研力量实施国家和自治区重大科研项目，组织开展关键核心技术攻关，推进关键核心技术自主可控，保障产业链供应链安全，推动构建新发展格局的战略支点。
地方行动与政策成效分开记录
-/
def check_a983a44f3999_15 : Rule :=
  ⟨"自治区人民政府", ["加强"], "对重点领域项目、人才、基地、资金一体化配置，推动产学研用紧密合作，统筹优势科研力量实施国家和自治区重大科研项目，组织开展关键核心技术攻关，推进关键核心技术自主可控，保障产业链供应链安全，推动构建新发展格局的战略支点"⟩
theorem rule_a983a44f3999_15 (e : Evidence) (f : String → Fact) :
    ((review check_a983a44f3999_15 e).1 = .recorded ↔
      check_a983a44f3999_15.verbs ≠ [] ∧ e.scope check_a983a44f3999_15.context = .yes ∧
      e.sameSubject check_a983a44f3999_15.subject = .yes ∧
      ∀ v ∈ check_a983a44f3999_15.verbs, e.measure v check_a983a44f3999_15.subject = .yes) ∧
    review check_a983a44f3999_15 {e with outcome := f} = ((review check_a983a44f3999_15 e).1, f check_a983a44f3999_15.subject) :=
  ⟨recorded_iff check_a983a44f3999_15 e, outcome_independent check_a983a44f3999_15 e f⟩
example : tests check_a983a44f3999_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十一条（节选）　县级以上人民政府及有关部门支持首台（套）重大技术装备、首批次新材料、首版次软件的研发应用，完善研制、使用单位在产品创新、保险保障等方面的激励机制。
地方行动与政策成效分开记录
-/
def check_a983a44f3999_21 : Rule :=
  ⟨"县级以上人民政府及有关部门", ["支持"], "首台（套）重大技术装备、首批次新材料、首版次软件的研发应用，完善研制、使用单位在产品创新、保险保障等方面的激励机制"⟩
theorem rule_a983a44f3999_21 (e : Evidence) (f : String → Fact) :
    ((review check_a983a44f3999_21 e).1 = .recorded ↔
      check_a983a44f3999_21.verbs ≠ [] ∧ e.scope check_a983a44f3999_21.context = .yes ∧
      e.sameSubject check_a983a44f3999_21.subject = .yes ∧
      ∀ v ∈ check_a983a44f3999_21.verbs, e.measure v check_a983a44f3999_21.subject = .yes) ∧
    review check_a983a44f3999_21 {e with outcome := f} = ((review check_a983a44f3999_21 e).1, f check_a983a44f3999_21.subject) :=
  ⟨recorded_iff check_a983a44f3999_21 e, outcome_independent check_a983a44f3999_21 e f⟩
example : tests check_a983a44f3999_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第三十四条（节选）　自治区支持高等学校围绕一流大学和一流学科建设，建立科技发展、国家和自治区战略需求牵引的学科设置调整机制，优化学科设置和布局，加强基础学科建设，支持重点学科、特色学科和新兴学科发展，推动学科交叉融合和跨学科研究，构建均衡发展、优势突出的学科体系。
地方行动与政策成效分开记录
-/
def check_a983a44f3999_34 : Rule :=
  ⟨"自治区", ["支持"], "高等学校围绕一流大学和一流学科建设，建立科技发展、国家和自治区战略需求牵引的学科设置调整机制，优化学科设置和布局，加强基础学科建设，支持重点学科、特色学科和新兴学科发展，推动学科交叉融合和跨学科研究，构建均衡发展、优势突出的学科体系"⟩
theorem rule_a983a44f3999_34 (e : Evidence) (f : String → Fact) :
    ((review check_a983a44f3999_34 e).1 = .recorded ↔
      check_a983a44f3999_34.verbs ≠ [] ∧ e.scope check_a983a44f3999_34.context = .yes ∧
      e.sameSubject check_a983a44f3999_34.subject = .yes ∧
      ∀ v ∈ check_a983a44f3999_34.verbs, e.measure v check_a983a44f3999_34.subject = .yes) ∧
    review check_a983a44f3999_34 {e with outcome := f} = ((review check_a983a44f3999_34 e).1, f check_a983a44f3999_34.subject) :=
  ⟨recorded_iff check_a983a44f3999_34 e, outcome_independent check_a983a44f3999_34 e f⟩
example : tests check_a983a44f3999_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第三十五条（节选）　自治区统筹推进教育科技人才体制机制一体改革，创新引进人才方式方法，培养造就更多战略科学家、科技领军人才、卓越工程师、大国工匠、高技能人才等各类人才，支持科学技术研究开发机构、高等学校、企业和社会组织等培养和引进高层次、急需紧缺科技人才，支持用人单位在区外设立研发中心等“人才飞地”。
地方行动与政策成效分开记录
-/
def check_a983a44f3999_35 : Rule :=
  ⟨"自治区", ["统筹"], "推进教育科技人才体制机制一体改革，创新引进人才方式方法，培养造就更多战略科学家、科技领军人才、卓越工程师、大国工匠、高技能人才等各类人才，支持科学技术研究开发机构、高等学校、企业和社会组织等培养和引进高层次、急需紧缺科技人才，支持用人单位在区外设立研发中心等“人才飞地”"⟩
theorem rule_a983a44f3999_35 (e : Evidence) (f : String → Fact) :
    ((review check_a983a44f3999_35 e).1 = .recorded ↔
      check_a983a44f3999_35.verbs ≠ [] ∧ e.scope check_a983a44f3999_35.context = .yes ∧
      e.sameSubject check_a983a44f3999_35.subject = .yes ∧
      ∀ v ∈ check_a983a44f3999_35.verbs, e.measure v check_a983a44f3999_35.subject = .yes) ∧
    review check_a983a44f3999_35 {e with outcome := f} = ((review check_a983a44f3999_35 e).1, f check_a983a44f3999_35.subject) :=
  ⟨recorded_iff check_a983a44f3999_35 e, outcome_independent check_a983a44f3999_35 e f⟩
example : tests check_a983a44f3999_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十条（节选）　鼓励科学技术研究开发机构、高等学校、企业和社会组织等加强国际科技人文交流，联合开展科技攻关、人才培养和技术转移活动。
地方行动与政策成效分开记录
-/
def check_a983a44f3999_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科学技术研究开发机构、高等学校、企业和社会组织等加强国际科技人文交流，联合开展科技攻关、人才培养和技术转移活动"⟩
theorem rule_a983a44f3999_50 (e : Evidence) (f : String → Fact) :
    ((review check_a983a44f3999_50 e).1 = .recorded ↔
      check_a983a44f3999_50.verbs ≠ [] ∧ e.scope check_a983a44f3999_50.context = .yes ∧
      e.sameSubject check_a983a44f3999_50.subject = .yes ∧
      ∀ v ∈ check_a983a44f3999_50.verbs, e.measure v check_a983a44f3999_50.subject = .yes) ∧
    review check_a983a44f3999_50 {e with outcome := f} = ((review check_a983a44f3999_50 e).1, f check_a983a44f3999_50.subject) :=
  ⟨recorded_iff check_a983a44f3999_50 e, outcome_independent check_a983a44f3999_50 e f⟩
example : tests check_a983a44f3999_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十七条（节选）　鼓励高等院校、科研机构、企业、社会组织等加强人才培养、开发，建设产学研用融合的网络文明新型智库，开展网络文明建设方面的研究，推动优秀项目落地和成果转化。
地方行动与政策成效分开记录
-/
def check_d5b18d4c8fee_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等院校、科研机构、企业、社会组织等加强人才培养、开发，建设产学研用融合的网络文明新型智库，开展网络文明建设方面的研究，推动优秀项目落地和成果转化"⟩
theorem rule_d5b18d4c8fee_17 (e : Evidence) (f : String → Fact) :
    ((review check_d5b18d4c8fee_17 e).1 = .recorded ↔
      check_d5b18d4c8fee_17.verbs ≠ [] ∧ e.scope check_d5b18d4c8fee_17.context = .yes ∧
      e.sameSubject check_d5b18d4c8fee_17.subject = .yes ∧
      ∀ v ∈ check_d5b18d4c8fee_17.verbs, e.measure v check_d5b18d4c8fee_17.subject = .yes) ∧
    review check_d5b18d4c8fee_17 {e with outcome := f} = ((review check_d5b18d4c8fee_17 e).1, f check_d5b18d4c8fee_17.subject) :=
  ⟨recorded_iff check_d5b18d4c8fee_17 e, outcome_independent check_d5b18d4c8fee_17 e f⟩
example : tests check_d5b18d4c8fee_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第五条（节选）　职工代表大会实行民主集中制。
地方行动与政策成效分开记录
-/
def check_f5bd4de48afe_5 : Rule :=
  ⟨"职工代表大会", ["实行"], "民主集中制"⟩
theorem rule_f5bd4de48afe_5 (e : Evidence) (f : String → Fact) :
    ((review check_f5bd4de48afe_5 e).1 = .recorded ↔
      check_f5bd4de48afe_5.verbs ≠ [] ∧ e.scope check_f5bd4de48afe_5.context = .yes ∧
      e.sameSubject check_f5bd4de48afe_5.subject = .yes ∧
      ∀ v ∈ check_f5bd4de48afe_5.verbs, e.measure v check_f5bd4de48afe_5.subject = .yes) ∧
    review check_f5bd4de48afe_5 {e with outcome := f} = ((review check_f5bd4de48afe_5 e).1, f check_f5bd4de48afe_5.subject) :=
  ⟨recorded_iff check_f5bd4de48afe_5 e, outcome_independent check_f5bd4de48afe_5 e f⟩
example : tests check_f5bd4de48afe_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十九条（节选）　鼓励高速公路经营者依托服务区相关设施，表现和展示中华文化符号和中华民族形象，宣传和推广中华优秀传统文化，促进民族团结进步，将服务区打造为有形有感有效铸牢中华民族共同体意识的重要载体，成为展示新疆形象、讲好新疆故事的重要窗口。
地方行动与政策成效分开记录
-/
def check_da3c012ad40b_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高速公路经营者依托服务区相关设施，表现和展示中华文化符号和中华民族形象，宣传和推广中华优秀传统文化，促进民族团结进步，将服务区打造为有形有感有效铸牢中华民族共同体意识的重要载体，成为展示新疆形象、讲好新疆故事的重要窗口"⟩
theorem rule_da3c012ad40b_29 (e : Evidence) (f : String → Fact) :
    ((review check_da3c012ad40b_29 e).1 = .recorded ↔
      check_da3c012ad40b_29.verbs ≠ [] ∧ e.scope check_da3c012ad40b_29.context = .yes ∧
      e.sameSubject check_da3c012ad40b_29.subject = .yes ∧
      ∀ v ∈ check_da3c012ad40b_29.verbs, e.measure v check_da3c012ad40b_29.subject = .yes) ∧
    review check_da3c012ad40b_29 {e with outcome := f} = ((review check_da3c012ad40b_29 e).1, f check_da3c012ad40b_29.subject) :=
  ⟨recorded_iff check_da3c012ad40b_29 e, outcome_independent check_da3c012ad40b_29 e f⟩
example : tests check_da3c012ad40b_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第六条（节选）　石河子市人民政府设立石河子经济技术开发区管理委员会（以下简称开发区管委会），作为石河子市人民政府的派出机构，代表市人民政府对开发区实行统一领导和管理。
地方行动与政策成效分开记录
-/
def check_a07bc7351f03_6 : Rule :=
  ⟨"石河子市人民政府", ["设立"], "石河子经济技术开发区管理委员会（以下简称开发区管委会），作为石河子市人民政府的派出机构，代表市人民政府对开发区实行统一领导和管理"⟩
theorem rule_a07bc7351f03_6 (e : Evidence) (f : String → Fact) :
    ((review check_a07bc7351f03_6 e).1 = .recorded ↔
      check_a07bc7351f03_6.verbs ≠ [] ∧ e.scope check_a07bc7351f03_6.context = .yes ∧
      e.sameSubject check_a07bc7351f03_6.subject = .yes ∧
      ∀ v ∈ check_a07bc7351f03_6.verbs, e.measure v check_a07bc7351f03_6.subject = .yes) ∧
    review check_a07bc7351f03_6 {e with outcome := f} = ((review check_a07bc7351f03_6 e).1, f check_a07bc7351f03_6.subject) :=
  ⟨recorded_iff check_a07bc7351f03_6 e, outcome_independent check_a07bc7351f03_6 e f⟩
example : tests check_a07bc7351f03_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十八条（节选）　开发区鼓励公民、法人、和其它组织开办符合国家产业政策和产业导向的技术先进和新兴的工业企业。
地方行动与政策成效分开记录
-/
def check_a07bc7351f03_18 : Rule :=
  ⟨"开发区", ["鼓励"], "公民、法人、和其它组织开办符合国家产业政策和产业导向的技术先进和新兴的工业企业"⟩
theorem rule_a07bc7351f03_18 (e : Evidence) (f : String → Fact) :
    ((review check_a07bc7351f03_18 e).1 = .recorded ↔
      check_a07bc7351f03_18.verbs ≠ [] ∧ e.scope check_a07bc7351f03_18.context = .yes ∧
      e.sameSubject check_a07bc7351f03_18.subject = .yes ∧
      ∀ v ∈ check_a07bc7351f03_18.verbs, e.measure v check_a07bc7351f03_18.subject = .yes) ∧
    review check_a07bc7351f03_18 {e with outcome := f} = ((review check_a07bc7351f03_18 e).1, f check_a07bc7351f03_18.subject) :=
  ⟨recorded_iff check_a07bc7351f03_18 e, outcome_independent check_a07bc7351f03_18 e f⟩
example : tests check_a07bc7351f03_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十九条（节选）　开发区鼓励企业、高等院校、科研机构以及其他社会组织和个人，兴办科技园、创业园、创业中心等各种形式的企业孵化器，并对其建设和经营给予扶持，推动高新技术成果转化和产业发展。
地方行动与政策成效分开记录
-/
def check_8dbf4e1cf7ea_29 : Rule :=
  ⟨"开发区", ["鼓励"], "企业、高等院校、科研机构以及其他社会组织和个人，兴办科技园、创业园、创业中心等各种形式的企业孵化器，并对其建设和经营给予扶持，推动高新技术成果转化和产业发展"⟩
theorem rule_8dbf4e1cf7ea_29 (e : Evidence) (f : String → Fact) :
    ((review check_8dbf4e1cf7ea_29 e).1 = .recorded ↔
      check_8dbf4e1cf7ea_29.verbs ≠ [] ∧ e.scope check_8dbf4e1cf7ea_29.context = .yes ∧
      e.sameSubject check_8dbf4e1cf7ea_29.subject = .yes ∧
      ∀ v ∈ check_8dbf4e1cf7ea_29.verbs, e.measure v check_8dbf4e1cf7ea_29.subject = .yes) ∧
    review check_8dbf4e1cf7ea_29 {e with outcome := f} = ((review check_8dbf4e1cf7ea_29 e).1, f check_8dbf4e1cf7ea_29.subject) :=
  ⟨recorded_iff check_8dbf4e1cf7ea_29 e, outcome_independent check_8dbf4e1cf7ea_29 e f⟩
example : tests check_8dbf4e1cf7ea_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十六条（节选）　开发区培育上市后备资源，扶持企业通过挂牌、上市等方式融资。
地方行动与政策成效分开记录
-/
def check_8dbf4e1cf7ea_36 : Rule :=
  ⟨"开发区", ["培育"], "上市后备资源，扶持企业通过挂牌、上市等方式融资"⟩
theorem rule_8dbf4e1cf7ea_36 (e : Evidence) (f : String → Fact) :
    ((review check_8dbf4e1cf7ea_36 e).1 = .recorded ↔
      check_8dbf4e1cf7ea_36.verbs ≠ [] ∧ e.scope check_8dbf4e1cf7ea_36.context = .yes ∧
      e.sameSubject check_8dbf4e1cf7ea_36.subject = .yes ∧
      ∀ v ∈ check_8dbf4e1cf7ea_36.verbs, e.measure v check_8dbf4e1cf7ea_36.subject = .yes) ∧
    review check_8dbf4e1cf7ea_36 {e with outcome := f} = ((review check_8dbf4e1cf7ea_36 e).1, f check_8dbf4e1cf7ea_36.subject) :=
  ⟨recorded_iff check_8dbf4e1cf7ea_36 e, outcome_independent check_8dbf4e1cf7ea_36 e f⟩
example : tests check_8dbf4e1cf7ea_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十六条（节选）　中哈合作中心内的金融机构探索离岸金融创新业务，开展金融市场利率市场化、人民币跨境使用、企业跨境融资自由化等方面的先行先试工作。
地方行动与政策成效分开记录
-/
def check_8dbf4e1cf7ea_46 : Rule :=
  ⟨"中哈合作中心内的金融机构", ["探索"], "离岸金融创新业务，开展金融市场利率市场化、人民币跨境使用、企业跨境融资自由化等方面的先行先试工作"⟩
theorem rule_8dbf4e1cf7ea_46 (e : Evidence) (f : String → Fact) :
    ((review check_8dbf4e1cf7ea_46 e).1 = .recorded ↔
      check_8dbf4e1cf7ea_46.verbs ≠ [] ∧ e.scope check_8dbf4e1cf7ea_46.context = .yes ∧
      e.sameSubject check_8dbf4e1cf7ea_46.subject = .yes ∧
      ∀ v ∈ check_8dbf4e1cf7ea_46.verbs, e.measure v check_8dbf4e1cf7ea_46.subject = .yes) ∧
    review check_8dbf4e1cf7ea_46 {e with outcome := f} = ((review check_8dbf4e1cf7ea_46 e).1, f check_8dbf4e1cf7ea_46.subject) :=
  ⟨recorded_iff check_8dbf4e1cf7ea_46 e, outcome_independent check_8dbf4e1cf7ea_46 e f⟩
example : tests check_8dbf4e1cf7ea_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
