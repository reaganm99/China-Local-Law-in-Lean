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
第四十七条（节选）　支持知识城的企业加大研发投入，开展国际合作，提升原始创新、集成创新、引进消化吸收和再创新的能力。
地方行动与政策成效分开记录
-/
def check_49c462488d24_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "知识城的企业加大研发投入，开展国际合作，提升原始创新、集成创新、引进消化吸收和再创新的能力"⟩
theorem rule_49c462488d24_47 (e : Evidence) (f : String → Fact) :
    ((review check_49c462488d24_47 e).1 = .recorded ↔
      check_49c462488d24_47.verbs ≠ [] ∧ e.scope check_49c462488d24_47.context = .yes ∧
      e.sameSubject check_49c462488d24_47.subject = .yes ∧
      ∀ v ∈ check_49c462488d24_47.verbs, e.measure v check_49c462488d24_47.subject = .yes) ∧
    review check_49c462488d24_47 {e with outcome := f} = ((review check_49c462488d24_47 e).1, f check_49c462488d24_47.subject) :=
  ⟨recorded_iff check_49c462488d24_47 e, outcome_independent check_49c462488d24_47 e f⟩
example : tests check_49c462488d24_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十条（节选）　本市鼓励发展养老服务产业，培育养老新兴业态，依靠科技、制度、业态、管理等全方位创新，推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用，提高养老产品科技含量，增加养老产品的有效供给，推动养老事业和养老产业协调发展，满足老年人多层次、多样化的养老产品和服务需求。
地方行动与政策成效分开记录
-/
def check_9082bdd79955_50 : Rule :=
  ⟨"本市", ["鼓励"], "发展养老服务产业，培育养老新兴业态，依靠科技、制度、业态、管理等全方位创新，推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用，提高养老产品科技含量，增加养老产品的有效供给，推动养老事业和养老产业协调发展，满足老年人多层次、多样化的养老产品和服务需求"⟩
theorem rule_9082bdd79955_50 (e : Evidence) (f : String → Fact) :
    ((review check_9082bdd79955_50 e).1 = .recorded ↔
      check_9082bdd79955_50.verbs ≠ [] ∧ e.scope check_9082bdd79955_50.context = .yes ∧
      e.sameSubject check_9082bdd79955_50.subject = .yes ∧
      ∀ v ∈ check_9082bdd79955_50.verbs, e.measure v check_9082bdd79955_50.subject = .yes) ∧
    review check_9082bdd79955_50 {e with outcome := f} = ((review check_9082bdd79955_50 e).1, f check_9082bdd79955_50.subject) :=
  ⟨recorded_iff check_9082bdd79955_50 e, outcome_independent check_9082bdd79955_50 e f⟩
example : tests check_9082bdd79955_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十三条（节选）　鼓励养老产品生产企业科技创新，围绕养老产业创新的关键问题和共性问题，开展基础研究、产品开发、标准化等方面的合作，扶持和孵化养老产品高新技术企业，培育养老产业龙头企业、打造养老产业知名品牌，依法加强养老产业企业商标和品牌保护，提升养老产业的核心竞争力。
地方行动与政策成效分开记录
-/
def check_9082bdd79955_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "养老产品生产企业科技创新，围绕养老产业创新的关键问题和共性问题，开展基础研究、产品开发、标准化等方面的合作，扶持和孵化养老产品高新技术企业，培育养老产业龙头企业、打造养老产业知名品牌，依法加强养老产业企业商标和品牌保护，提升养老产业的核心竞争力"⟩
theorem rule_9082bdd79955_53 (e : Evidence) (f : String → Fact) :
    ((review check_9082bdd79955_53 e).1 = .recorded ↔
      check_9082bdd79955_53.verbs ≠ [] ∧ e.scope check_9082bdd79955_53.context = .yes ∧
      e.sameSubject check_9082bdd79955_53.subject = .yes ∧
      ∀ v ∈ check_9082bdd79955_53.verbs, e.measure v check_9082bdd79955_53.subject = .yes) ∧
    review check_9082bdd79955_53 {e with outcome := f} = ((review check_9082bdd79955_53 e).1, f check_9082bdd79955_53.subject) :=
  ⟨recorded_iff check_9082bdd79955_53 e, outcome_independent check_9082bdd79955_53 e f⟩
example : tests check_9082bdd79955_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十六条（节选）　深化养老服务合作，鼓励和引导本市养老服务组织探索跨市域的养老服务设施建设、管理、技术研究、服务技能、人才培养、养老产品开发生产等领域合作。
地方行动与政策成效分开记录
-/
def check_9082bdd79955_56 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "养老服务合作，鼓励和引导本市养老服务组织探索跨市域的养老服务设施建设、管理、技术研究、服务技能、人才培养、养老产品开发生产等领域合作"⟩
theorem rule_9082bdd79955_56 (e : Evidence) (f : String → Fact) :
    ((review check_9082bdd79955_56 e).1 = .recorded ↔
      check_9082bdd79955_56.verbs ≠ [] ∧ e.scope check_9082bdd79955_56.context = .yes ∧
      e.sameSubject check_9082bdd79955_56.subject = .yes ∧
      ∀ v ∈ check_9082bdd79955_56.verbs, e.measure v check_9082bdd79955_56.subject = .yes) ∧
    review check_9082bdd79955_56 {e with outcome := f} = ((review check_9082bdd79955_56 e).1, f check_9082bdd79955_56.subject) :=
  ⟨recorded_iff check_9082bdd79955_56 e, outcome_independent check_9082bdd79955_56 e f⟩
example : tests check_9082bdd79955_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三条（节选）　本市坚持创新在现代化建设全局中的核心地位，强化科技自立自强战略支撑，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，汇聚国家战略科技力量，提升企业技术创新能力，激发人才创新活力，促进科技成果转化，改革科技创新的体制机制，完善区域创新体系。
地方行动与政策成效分开记录
-/
def check_ff3556877d73_3 : Rule :=
  ⟨"本市", ["坚持"], "创新在现代化建设全局中的核心地位，强化科技自立自强战略支撑，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，汇聚国家战略科技力量，提升企业技术创新能力，激发人才创新活力，促进科技成果转化，改革科技创新的体制机制，完善区域创新体系"⟩
theorem rule_ff3556877d73_3 (e : Evidence) (f : String → Fact) :
    ((review check_ff3556877d73_3 e).1 = .recorded ↔
      check_ff3556877d73_3.verbs ≠ [] ∧ e.scope check_ff3556877d73_3.context = .yes ∧
      e.sameSubject check_ff3556877d73_3.subject = .yes ∧
      ∀ v ∈ check_ff3556877d73_3.verbs, e.measure v check_ff3556877d73_3.subject = .yes) ∧
    review check_ff3556877d73_3 {e with outcome := f} = ((review check_ff3556877d73_3 e).1, f check_ff3556877d73_3.subject) :=
  ⟨recorded_iff check_ff3556877d73_3 e, outcome_independent check_ff3556877d73_3 e f⟩
example : tests check_ff3556877d73_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十二条（节选）　鼓励高等学校、科研机构、企业、社会组织以及科技人员开展基础研究和应用基础研究，提升原始创新能力，优化学科布局和研发布局，推进学科交叉融合，自由探索未知的科学问题，发现和开拓新的知识领域，完善共性基础技术供给体系，增强本市科技创新策源地功能。
地方行动与政策成效分开记录
-/
def check_ff3556877d73_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高等学校、科研机构、企业、社会组织以及科技人员开展基础研究和应用基础研究，提升原始创新能力，优化学科布局和研发布局，推进学科交叉融合，自由探索未知的科学问题，发现和开拓新的知识领域，完善共性基础技术供给体系，增强本市科技创新策源地功能"⟩
theorem rule_ff3556877d73_12 (e : Evidence) (f : String → Fact) :
    ((review check_ff3556877d73_12 e).1 = .recorded ↔
      check_ff3556877d73_12.verbs ≠ [] ∧ e.scope check_ff3556877d73_12.context = .yes ∧
      e.sameSubject check_ff3556877d73_12.subject = .yes ∧
      ∀ v ∈ check_ff3556877d73_12.verbs, e.measure v check_ff3556877d73_12.subject = .yes) ∧
    review check_ff3556877d73_12 {e with outcome := f} = ((review check_ff3556877d73_12 e).1, f check_ff3556877d73_12.subject) :=
  ⟨recorded_iff check_ff3556877d73_12 e, outcome_independent check_ff3556877d73_12 e f⟩
example : tests check_ff3556877d73_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十四条（节选）　市人民政府设立市自然科学基金或者与国家、省自然科学基金设立联合基金，资助开展基础研究和应用基础研究，培养科技人才，增强原始创新能力和关键核心技术供给能力。
地方行动与政策成效分开记录
-/
def check_ff3556877d73_14 : Rule :=
  ⟨"市人民政府", ["设立"], "市自然科学基金或者与国家、省自然科学基金设立联合基金，资助开展基础研究和应用基础研究，培养科技人才，增强原始创新能力和关键核心技术供给能力"⟩
theorem rule_ff3556877d73_14 (e : Evidence) (f : String → Fact) :
    ((review check_ff3556877d73_14 e).1 = .recorded ↔
      check_ff3556877d73_14.verbs ≠ [] ∧ e.scope check_ff3556877d73_14.context = .yes ∧
      e.sameSubject check_ff3556877d73_14.subject = .yes ∧
      ∀ v ∈ check_ff3556877d73_14.verbs, e.measure v check_ff3556877d73_14.subject = .yes) ∧
    review check_ff3556877d73_14 {e with outcome := f} = ((review check_ff3556877d73_14 e).1, f check_ff3556877d73_14.subject) :=
  ⟨recorded_iff check_ff3556877d73_14 e, outcome_independent check_ff3556877d73_14 e f⟩
example : tests check_ff3556877d73_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十五条（节选）　本市推进粤港澳大湾区国际科技创新中心建设，优化创新制度和政策环境，促进创新要素便捷流动，加强与粤港澳大湾区其他城市科技创新的基础建设、产学研融合、平台共建、成果对接、知识产权保护等合作，推动广州、深圳、香港、澳门科技创新走廊建设，加快构建区域协同创新共同体。
地方行动与政策成效分开记录
-/
def check_ff3556877d73_65 : Rule :=
  ⟨"本市", ["推进"], "粤港澳大湾区国际科技创新中心建设，优化创新制度和政策环境，促进创新要素便捷流动，加强与粤港澳大湾区其他城市科技创新的基础建设、产学研融合、平台共建、成果对接、知识产权保护等合作，推动广州、深圳、香港、澳门科技创新走廊建设，加快构建区域协同创新共同体"⟩
theorem rule_ff3556877d73_65 (e : Evidence) (f : String → Fact) :
    ((review check_ff3556877d73_65 e).1 = .recorded ↔
      check_ff3556877d73_65.verbs ≠ [] ∧ e.scope check_ff3556877d73_65.context = .yes ∧
      e.sameSubject check_ff3556877d73_65.subject = .yes ∧
      ∀ v ∈ check_ff3556877d73_65.verbs, e.measure v check_ff3556877d73_65.subject = .yes) ∧
    review check_ff3556877d73_65 {e with outcome := f} = ((review check_ff3556877d73_65 e).1, f check_ff3556877d73_65.subject) :=
  ⟨recorded_iff check_ff3556877d73_65 e, outcome_independent check_ff3556877d73_65 e f⟩
example : tests check_ff3556877d73_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
