import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十八条（节选）　鼓励企业事业单位为职业教育机构的学生提供实习场所，鼓励社会力量创办职业教育实习基地。
工作措施与目标分列核对
-/
def check_ab9b3469abc2_28 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位为职业教育机构的学生提供实习场所，鼓励社会力量创办职业教育实习基地"⟩
theorem rule_ab9b3469abc2_28 (e : Evidence) (f : String → Fact) :
    ((review check_ab9b3469abc2_28 e).1 = .recorded ↔
      check_ab9b3469abc2_28.verbs ≠ [] ∧ e.scope check_ab9b3469abc2_28.context = .yes ∧
      e.sameSubject check_ab9b3469abc2_28.subject = .yes ∧
      ∀ v ∈ check_ab9b3469abc2_28.verbs, e.measure v check_ab9b3469abc2_28.subject = .yes) ∧
    review check_ab9b3469abc2_28 {e with outcome := f} = ((review check_ab9b3469abc2_28 e).1, f check_ab9b3469abc2_28.subject) :=
  ⟨recorded_iff check_ab9b3469abc2_28 e, outcome_independent check_ab9b3469abc2_28 e f⟩
example : tests check_ab9b3469abc2_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第三十条（节选）　中等职业教育机构，实行专职和兼职教师聘任制。
工作措施与目标分列核对
-/
def check_ab9b3469abc2_30 : Rule :=
  ⟨"中等职业教育机构，", ["实行"], "专职和兼职教师聘任制"⟩
theorem rule_ab9b3469abc2_30 (e : Evidence) (f : String → Fact) :
    ((review check_ab9b3469abc2_30 e).1 = .recorded ↔
      check_ab9b3469abc2_30.verbs ≠ [] ∧ e.scope check_ab9b3469abc2_30.context = .yes ∧
      e.sameSubject check_ab9b3469abc2_30.subject = .yes ∧
      ∀ v ∈ check_ab9b3469abc2_30.verbs, e.measure v check_ab9b3469abc2_30.subject = .yes) ∧
    review check_ab9b3469abc2_30 {e with outcome := f} = ((review check_ab9b3469abc2_30 e).1, f check_ab9b3469abc2_30.subject) :=
  ⟨recorded_iff check_ab9b3469abc2_30 e, outcome_independent check_ab9b3469abc2_30 e f⟩
example : tests check_ab9b3469abc2_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十六条（节选）　鼓励会展载体、展陈技术、服务模式创新，引导会展企业运用云计算、大数据、物联网、移动互联网等现代信息技术，开展服务与管理创新，发展新兴会展业态。
工作措施与目标分列核对
-/
def check_e3e6db7db8c6_26 : Rule :=
  ⟨"", ["鼓励"], "会展载体、展陈技术、服务模式创新，引导会展企业运用云计算、大数据、物联网、移动互联网等现代信息技术，开展服务与管理创新，发展新兴会展业态"⟩
theorem rule_e3e6db7db8c6_26 (e : Evidence) (f : String → Fact) :
    ((review check_e3e6db7db8c6_26 e).1 = .recorded ↔
      check_e3e6db7db8c6_26.verbs ≠ [] ∧ e.scope check_e3e6db7db8c6_26.context = .yes ∧
      e.sameSubject check_e3e6db7db8c6_26.subject = .yes ∧
      ∀ v ∈ check_e3e6db7db8c6_26.verbs, e.measure v check_e3e6db7db8c6_26.subject = .yes) ∧
    review check_e3e6db7db8c6_26 {e with outcome := f} = ((review check_e3e6db7db8c6_26 e).1, f check_e3e6db7db8c6_26.subject) :=
  ⟨recorded_iff check_e3e6db7db8c6_26 e, outcome_independent check_e3e6db7db8c6_26 e f⟩
example : tests check_e3e6db7db8c6_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第七条（节选）　西安住房公积金管理委员会实行民主决策，对有关事项的决策实行表决制。
工作措施与目标分列核对
-/
def check_aa3fb0c3dd9d_7 : Rule :=
  ⟨"西安住房公积金管理委员会", ["实行"], "民主决策，对有关事项的决策实行表决制"⟩
theorem rule_aa3fb0c3dd9d_7 (e : Evidence) (f : String → Fact) :
    ((review check_aa3fb0c3dd9d_7 e).1 = .recorded ↔
      check_aa3fb0c3dd9d_7.verbs ≠ [] ∧ e.scope check_aa3fb0c3dd9d_7.context = .yes ∧
      e.sameSubject check_aa3fb0c3dd9d_7.subject = .yes ∧
      ∀ v ∈ check_aa3fb0c3dd9d_7.verbs, e.measure v check_aa3fb0c3dd9d_7.subject = .yes) ∧
    review check_aa3fb0c3dd9d_7 {e with outcome := f} = ((review check_aa3fb0c3dd9d_7 e).1, f check_aa3fb0c3dd9d_7.subject) :=
  ⟨recorded_iff check_aa3fb0c3dd9d_7 e, outcome_independent check_aa3fb0c3dd9d_7 e f⟩
example : tests check_aa3fb0c3dd9d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十四条（节选）　鼓励景区每年安排一定时间对公众免费开放。
工作措施与目标分列核对
-/
def check_14146639e4df_44 : Rule :=
  ⟨"", ["鼓励"], "景区每年安排一定时间对公众免费开放"⟩
theorem rule_14146639e4df_44 (e : Evidence) (f : String → Fact) :
    ((review check_14146639e4df_44 e).1 = .recorded ↔
      check_14146639e4df_44.verbs ≠ [] ∧ e.scope check_14146639e4df_44.context = .yes ∧
      e.sameSubject check_14146639e4df_44.subject = .yes ∧
      ∀ v ∈ check_14146639e4df_44.verbs, e.measure v check_14146639e4df_44.subject = .yes) ∧
    review check_14146639e4df_44 {e with outcome := f} = ((review check_14146639e4df_44 e).1, f check_14146639e4df_44.subject) :=
  ⟨recorded_iff check_14146639e4df_44 e, outcome_independent check_14146639e4df_44 e f⟩
example : tests check_14146639e4df_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十八条（节选）　支持旅游行业组织或者景区管理机构建立旅游商品退货机制，鼓励旅游购物场所经营者向旅游者做出一定期限无条件退货的承诺。
工作措施与目标分列核对
-/
def check_14146639e4df_48 : Rule :=
  ⟨"", ["支持"], "旅游行业组织或者景区管理机构建立旅游商品退货机制，鼓励旅游购物场所经营者向旅游者做出一定期限无条件退货的承诺"⟩
theorem rule_14146639e4df_48 (e : Evidence) (f : String → Fact) :
    ((review check_14146639e4df_48 e).1 = .recorded ↔
      check_14146639e4df_48.verbs ≠ [] ∧ e.scope check_14146639e4df_48.context = .yes ∧
      e.sameSubject check_14146639e4df_48.subject = .yes ∧
      ∀ v ∈ check_14146639e4df_48.verbs, e.measure v check_14146639e4df_48.subject = .yes) ∧
    review check_14146639e4df_48 {e with outcome := f} = ((review check_14146639e4df_48 e).1, f check_14146639e4df_48.subject) :=
  ⟨recorded_iff check_14146639e4df_48 e, outcome_independent check_14146639e4df_48 e f⟩
example : tests check_14146639e4df_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五条（节选）　本市建立健全河湖长制，分级分段组织领导、统筹协调河流、湖泊、水库等水资源的保护、水域岸线管理、水污染防治、水环境治理等工作，确保水质改善和水环境安全。
工作措施与目标分列核对
-/
def check_13c7196527c7_5 : Rule :=
  ⟨"本市", ["建立"], "健全河湖长制，分级分段组织领导、统筹协调河流、湖泊、水库等水资源的保护、水域岸线管理、水污染防治、水环境治理等工作，确保水质改善和水环境安全"⟩
theorem rule_13c7196527c7_5 (e : Evidence) (f : String → Fact) :
    ((review check_13c7196527c7_5 e).1 = .recorded ↔
      check_13c7196527c7_5.verbs ≠ [] ∧ e.scope check_13c7196527c7_5.context = .yes ∧
      e.sameSubject check_13c7196527c7_5.subject = .yes ∧
      ∀ v ∈ check_13c7196527c7_5.verbs, e.measure v check_13c7196527c7_5.subject = .yes) ∧
    review check_13c7196527c7_5 {e with outcome := f} = ((review check_13c7196527c7_5 e).1, f check_13c7196527c7_5.subject) :=
  ⟨recorded_iff check_13c7196527c7_5 e, outcome_independent check_13c7196527c7_5 e f⟩
example : tests check_13c7196527c7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第九条（节选）　鼓励水环境保护科学技术研究、开发和应用，支持水环境保护产业发展，促进水环境保护信息化建设，提高水环境保护科学技术水平。
工作措施与目标分列核对
-/
def check_13c7196527c7_9 : Rule :=
  ⟨"", ["鼓励"], "水环境保护科学技术研究、开发和应用，支持水环境保护产业发展，促进水环境保护信息化建设，提高水环境保护科学技术水平"⟩
theorem rule_13c7196527c7_9 (e : Evidence) (f : String → Fact) :
    ((review check_13c7196527c7_9 e).1 = .recorded ↔
      check_13c7196527c7_9.verbs ≠ [] ∧ e.scope check_13c7196527c7_9.context = .yes ∧
      e.sameSubject check_13c7196527c7_9.subject = .yes ∧
      ∀ v ∈ check_13c7196527c7_9.verbs, e.measure v check_13c7196527c7_9.subject = .yes) ∧
    review check_13c7196527c7_9 {e with outcome := f} = ((review check_13c7196527c7_9 e).1, f check_13c7196527c7_9.subject) :=
  ⟨recorded_iff check_13c7196527c7_9 e, outcome_independent check_13c7196527c7_9 e f⟩
example : tests check_13c7196527c7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十七条（节选）　本市实行排污许可管理制度。
工作措施与目标分列核对
-/
def check_13c7196527c7_17 : Rule :=
  ⟨"本市", ["实行"], "排污许可管理制度"⟩
theorem rule_13c7196527c7_17 (e : Evidence) (f : String → Fact) :
    ((review check_13c7196527c7_17 e).1 = .recorded ↔
      check_13c7196527c7_17.verbs ≠ [] ∧ e.scope check_13c7196527c7_17.context = .yes ∧
      e.sameSubject check_13c7196527c7_17.subject = .yes ∧
      ∀ v ∈ check_13c7196527c7_17.verbs, e.measure v check_13c7196527c7_17.subject = .yes) ∧
    review check_13c7196527c7_17 {e with outcome := f} = ((review check_13c7196527c7_17 e).1, f check_13c7196527c7_17.subject) :=
  ⟨recorded_iff check_13c7196527c7_17 e, outcome_independent check_13c7196527c7_17 e f⟩
example : tests check_13c7196527c7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十条（节选）　市、区县人民政府及有关部门、新闻媒体应当组织和开展湿地保护宣传教育，普及湿地保护相关法律法规和科学知识，增强公众湿地保护意识。
两项措施逐项核对
-/
def check_216763adea20_10 : Rule :=
  ⟨"市、区县人民政府及有关部门、新闻媒体应当", ["组织", "开展"], "湿地保护宣传教育，普及湿地保护相关法律法规和科学知识，增强公众湿地保护意识"⟩
theorem rule_216763adea20_10 (e : Evidence) (f : String → Fact) :
    ((review check_216763adea20_10 e).1 = .recorded ↔
      check_216763adea20_10.verbs ≠ [] ∧ e.scope check_216763adea20_10.context = .yes ∧
      e.sameSubject check_216763adea20_10.subject = .yes ∧
      ∀ v ∈ check_216763adea20_10.verbs, e.measure v check_216763adea20_10.subject = .yes) ∧
    review check_216763adea20_10 {e with outcome := f} = ((review check_216763adea20_10 e).1, f check_216763adea20_10.subject) :=
  ⟨recorded_iff check_216763adea20_10 e, outcome_independent check_216763adea20_10 e f⟩
example : tests check_216763adea20_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第二十三条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_bd90f033091b_23 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_bd90f033091b_23 (e : Evidence) (f : String → Fact) :
    ((review check_bd90f033091b_23 e).1 = .recorded ↔
      check_bd90f033091b_23.verbs ≠ [] ∧ e.scope check_bd90f033091b_23.context = .yes ∧
      e.sameSubject check_bd90f033091b_23.subject = .yes ∧
      ∀ v ∈ check_bd90f033091b_23.verbs, e.measure v check_bd90f033091b_23.subject = .yes) ∧
    review check_bd90f033091b_23 {e with outcome := f} = ((review check_bd90f033091b_23 e).1, f check_bd90f033091b_23.subject) :=
  ⟨recorded_iff check_bd90f033091b_23 e, outcome_independent check_bd90f033091b_23 e f⟩
example : tests check_bd90f033091b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十一条（节选）　市人民政府制定促进技术市场发展的政策措施，支持企业、高等学校、科研机构创办从事技术评估、技术交易、技术经纪、技术咨询和创新创业服务等活动的科技中介服务机构。
工作措施与目标分列核对
-/
def check_545fe7bb1520_21 : Rule :=
  ⟨"市人民政府", ["制定"], "促进技术市场发展的政策措施，支持企业、高等学校、科研机构创办从事技术评估、技术交易、技术经纪、技术咨询和创新创业服务等活动的科技中介服务机构"⟩
theorem rule_545fe7bb1520_21 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_21 e).1 = .recorded ↔
      check_545fe7bb1520_21.verbs ≠ [] ∧ e.scope check_545fe7bb1520_21.context = .yes ∧
      e.sameSubject check_545fe7bb1520_21.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_21.verbs, e.measure v check_545fe7bb1520_21.subject = .yes) ∧
    review check_545fe7bb1520_21 {e with outcome := f} = ((review check_545fe7bb1520_21 e).1, f check_545fe7bb1520_21.subject) :=
  ⟨recorded_iff check_545fe7bb1520_21 e, outcome_independent check_545fe7bb1520_21 e f⟩
example : tests check_545fe7bb1520_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十五条（节选）　鼓励高等学校、科研机构等科技创新主体探索通过科技成果转让费用分期支付、延期支付、附条件支付、收益提成支付等方式，优先向中小微企业转移科技成果。
工作措施与目标分列核对
-/
def check_545fe7bb1520_25 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研机构等科技创新主体探索通过科技成果转让费用分期支付、延期支付、附条件支付、收益提成支付等方式，优先向中小微企业转移科技成果"⟩
theorem rule_545fe7bb1520_25 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_25 e).1 = .recorded ↔
      check_545fe7bb1520_25.verbs ≠ [] ∧ e.scope check_545fe7bb1520_25.context = .yes ∧
      e.sameSubject check_545fe7bb1520_25.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_25.verbs, e.measure v check_545fe7bb1520_25.subject = .yes) ∧
    review check_545fe7bb1520_25 {e with outcome := f} = ((review check_545fe7bb1520_25 e).1, f check_545fe7bb1520_25.subject) :=
  ⟨recorded_iff check_545fe7bb1520_25 e, outcome_independent check_545fe7bb1520_25 e f⟩
example : tests check_545fe7bb1520_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十三条（节选）　支持设立科技金融服务机构，鼓励金融机构、金融科技企业创新科技金融产品和服务，为企业在产品研发、生产、销售各环节以及设备更新、算力提升、数据安全、知识产权运用等方面提供融资、保险等服务。
工作措施与目标分列核对
-/
def check_545fe7bb1520_43 : Rule :=
  ⟨"", ["支持"], "设立科技金融服务机构，鼓励金融机构、金融科技企业创新科技金融产品和服务，为企业在产品研发、生产、销售各环节以及设备更新、算力提升、数据安全、知识产权运用等方面提供融资、保险等服务"⟩
theorem rule_545fe7bb1520_43 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_43 e).1 = .recorded ↔
      check_545fe7bb1520_43.verbs ≠ [] ∧ e.scope check_545fe7bb1520_43.context = .yes ∧
      e.sameSubject check_545fe7bb1520_43.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_43.verbs, e.measure v check_545fe7bb1520_43.subject = .yes) ∧
    review check_545fe7bb1520_43 {e with outcome := f} = ((review check_545fe7bb1520_43 e).1, f check_545fe7bb1520_43.subject) :=
  ⟨recorded_iff check_545fe7bb1520_43 e, outcome_independent check_545fe7bb1520_43 e f⟩
example : tests check_545fe7bb1520_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五十条（节选）　市、区县人民政府推进新一代移动通信技术、人工智能、工业互联网、物联网、大数据、智慧交通、云计算、超算、新能源等新型基础设施建设。
工作措施与目标分列核对
-/
def check_545fe7bb1520_50 : Rule :=
  ⟨"市、区县人民政府", ["推进"], "新一代移动通信技术、人工智能、工业互联网、物联网、大数据、智慧交通、云计算、超算、新能源等新型基础设施建设"⟩
theorem rule_545fe7bb1520_50 (e : Evidence) (f : String → Fact) :
    ((review check_545fe7bb1520_50 e).1 = .recorded ↔
      check_545fe7bb1520_50.verbs ≠ [] ∧ e.scope check_545fe7bb1520_50.context = .yes ∧
      e.sameSubject check_545fe7bb1520_50.subject = .yes ∧
      ∀ v ∈ check_545fe7bb1520_50.verbs, e.measure v check_545fe7bb1520_50.subject = .yes) ∧
    review check_545fe7bb1520_50 {e with outcome := f} = ((review check_545fe7bb1520_50 e).1, f check_545fe7bb1520_50.subject) :=
  ⟨recorded_iff check_545fe7bb1520_50 e, outcome_independent check_545fe7bb1520_50 e f⟩
example : tests check_545fe7bb1520_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第九条（节选）　本市实行划区域限制养犬。
工作措施与目标分列核对
-/
def check_763c0c26e42b_9 : Rule :=
  ⟨"本市", ["实行"], "划区域限制养犬"⟩
theorem rule_763c0c26e42b_9 (e : Evidence) (f : String → Fact) :
    ((review check_763c0c26e42b_9 e).1 = .recorded ↔
      check_763c0c26e42b_9.verbs ≠ [] ∧ e.scope check_763c0c26e42b_9.context = .yes ∧
      e.sameSubject check_763c0c26e42b_9.subject = .yes ∧
      ∀ v ∈ check_763c0c26e42b_9.verbs, e.measure v check_763c0c26e42b_9.subject = .yes) ∧
    review check_763c0c26e42b_9 {e with outcome := f} = ((review check_763c0c26e42b_9 e).1, f check_763c0c26e42b_9.subject) :=
  ⟨recorded_iff check_763c0c26e42b_9 e, outcome_independent check_763c0c26e42b_9 e f⟩
example : tests check_763c0c26e42b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
