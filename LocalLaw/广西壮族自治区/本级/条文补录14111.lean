import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十条（节选）　鼓励社会资本依法投入红色资源保护传承工作，拓宽保护传承资金来源渠道。
工作措施与目标分列核对
-/
def check_0e52eec342f2_50 : Rule :=
  ⟨"", ["鼓励"], "社会资本依法投入红色资源保护传承工作，拓宽保护传承资金来源渠道"⟩
theorem rule_0e52eec342f2_50 (e : Evidence) (f : String → Fact) :
    ((review check_0e52eec342f2_50 e).1 = .recorded ↔
      check_0e52eec342f2_50.verbs ≠ [] ∧ e.scope check_0e52eec342f2_50.context = .yes ∧
      e.sameSubject check_0e52eec342f2_50.subject = .yes ∧
      ∀ v ∈ check_0e52eec342f2_50.verbs, e.measure v check_0e52eec342f2_50.subject = .yes) ∧
    review check_0e52eec342f2_50 {e with outcome := f} = ((review check_0e52eec342f2_50 e).1, f check_0e52eec342f2_50.subject) :=
  ⟨recorded_iff check_0e52eec342f2_50 e, outcome_independent check_0e52eec342f2_50 e f⟩
example : tests check_0e52eec342f2_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十三条（节选）　自治区鼓励和支持职业学校、职业培训机构与企业及其他投资者组建区域性或者专业型职业教育集团。
两项措施逐项核对
-/
def check_389391b7d573_13 : Rule :=
  ⟨"自治区", ["鼓励", "支持"], "职业学校、职业培训机构与企业及其他投资者组建区域性或者专业型职业教育集团"⟩
theorem rule_389391b7d573_13 (e : Evidence) (f : String → Fact) :
    ((review check_389391b7d573_13 e).1 = .recorded ↔
      check_389391b7d573_13.verbs ≠ [] ∧ e.scope check_389391b7d573_13.context = .yes ∧
      e.sameSubject check_389391b7d573_13.subject = .yes ∧
      ∀ v ∈ check_389391b7d573_13.verbs, e.measure v check_389391b7d573_13.subject = .yes) ∧
    review check_389391b7d573_13 {e with outcome := f} = ((review check_389391b7d573_13 e).1, f check_389391b7d573_13.subject) :=
  ⟨recorded_iff check_389391b7d573_13 e, outcome_independent check_389391b7d573_13 e f⟩
example : tests check_389391b7d573_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十七条（节选）　鼓励和支持居民委员会、村民委员会以及其他有关组织和个人推广预防艾滋病的行为干预措施。
两项措施逐项核对
-/
def check_6bd0c9510954_17 : Rule :=
  ⟨"", ["鼓励", "支持"], "居民委员会、村民委员会以及其他有关组织和个人推广预防艾滋病的行为干预措施"⟩
theorem rule_6bd0c9510954_17 (e : Evidence) (f : String → Fact) :
    ((review check_6bd0c9510954_17 e).1 = .recorded ↔
      check_6bd0c9510954_17.verbs ≠ [] ∧ e.scope check_6bd0c9510954_17.context = .yes ∧
      e.sameSubject check_6bd0c9510954_17.subject = .yes ∧
      ∀ v ∈ check_6bd0c9510954_17.verbs, e.measure v check_6bd0c9510954_17.subject = .yes) ∧
    review check_6bd0c9510954_17 {e with outcome := f} = ((review check_6bd0c9510954_17 e).1, f check_6bd0c9510954_17.subject) :=
  ⟨recorded_iff check_6bd0c9510954_17 e, outcome_independent check_6bd0c9510954_17 e f⟩
example : tests check_6bd0c9510954_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十条（节选）　鼓励有条件的地方建立旅游汽车客运站或者调度中心，对旅游汽车实行统一调度、统一结算管理。
工作措施与目标分列核对
-/
def check_80f6237fcd7d_10 : Rule :=
  ⟨"", ["鼓励"], "有条件的地方建立旅游汽车客运站或者调度中心，对旅游汽车实行统一调度、统一结算管理"⟩
theorem rule_80f6237fcd7d_10 (e : Evidence) (f : String → Fact) :
    ((review check_80f6237fcd7d_10 e).1 = .recorded ↔
      check_80f6237fcd7d_10.verbs ≠ [] ∧ e.scope check_80f6237fcd7d_10.context = .yes ∧
      e.sameSubject check_80f6237fcd7d_10.subject = .yes ∧
      ∀ v ∈ check_80f6237fcd7d_10.verbs, e.measure v check_80f6237fcd7d_10.subject = .yes) ∧
    review check_80f6237fcd7d_10 {e with outcome := f} = ((review check_80f6237fcd7d_10 e).1, f check_80f6237fcd7d_10.subject) :=
  ⟨recorded_iff check_80f6237fcd7d_10 e, outcome_independent check_80f6237fcd7d_10 e f⟩
example : tests check_80f6237fcd7d_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十五条（节选）　鼓励货运经营者采用集装箱、封闭厢式车和多轴重型车运输。
工作措施与目标分列核对
-/
def check_80f6237fcd7d_15 : Rule :=
  ⟨"", ["鼓励"], "货运经营者采用集装箱、封闭厢式车和多轴重型车运输"⟩
theorem rule_80f6237fcd7d_15 (e : Evidence) (f : String → Fact) :
    ((review check_80f6237fcd7d_15 e).1 = .recorded ↔
      check_80f6237fcd7d_15.verbs ≠ [] ∧ e.scope check_80f6237fcd7d_15.context = .yes ∧
      e.sameSubject check_80f6237fcd7d_15.subject = .yes ∧
      ∀ v ∈ check_80f6237fcd7d_15.verbs, e.measure v check_80f6237fcd7d_15.subject = .yes) ∧
    review check_80f6237fcd7d_15 {e with outcome := f} = ((review check_80f6237fcd7d_15 e).1, f check_80f6237fcd7d_15.subject) :=
  ⟨recorded_iff check_80f6237fcd7d_15 e, outcome_independent check_80f6237fcd7d_15 e f⟩
example : tests check_80f6237fcd7d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第十二条（节选）　鼓励和支持公民、法人和其他组织向县级以上人民政府文化主管部门提供非物质文化遗产线索，依法进行非物质文化遗产调查，并在调查结束后将实物图片、资料复制件，提交非物质文化遗产所在地县级人民政府文化主管部门。
两项措施逐项核对
-/
def check_f7666d3403b1_12 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织向县级以上人民政府文化主管部门提供非物质文化遗产线索，依法进行非物质文化遗产调查，并在调查结束后将实物图片、资料复制件，提交非物质文化遗产所在地县级人民政府文化主管部门"⟩
theorem rule_f7666d3403b1_12 (e : Evidence) (f : String → Fact) :
    ((review check_f7666d3403b1_12 e).1 = .recorded ↔
      check_f7666d3403b1_12.verbs ≠ [] ∧ e.scope check_f7666d3403b1_12.context = .yes ∧
      e.sameSubject check_f7666d3403b1_12.subject = .yes ∧
      ∀ v ∈ check_f7666d3403b1_12.verbs, e.measure v check_f7666d3403b1_12.subject = .yes) ∧
    review check_f7666d3403b1_12 {e with outcome := f} = ((review check_f7666d3403b1_12 e).1, f check_f7666d3403b1_12.subject) :=
  ⟨recorded_iff check_f7666d3403b1_12 e, outcome_independent check_f7666d3403b1_12 e f⟩
example : tests check_f7666d3403b1_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十九条（节选）　鼓励公民、法人和其他组织为传承、传播非物质文化遗产代表性项目给予支持、提供便利。
工作措施与目标分列核对
-/
def check_f7666d3403b1_29 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织为传承、传播非物质文化遗产代表性项目给予支持、提供便利"⟩
theorem rule_f7666d3403b1_29 (e : Evidence) (f : String → Fact) :
    ((review check_f7666d3403b1_29 e).1 = .recorded ↔
      check_f7666d3403b1_29.verbs ≠ [] ∧ e.scope check_f7666d3403b1_29.context = .yes ∧
      e.sameSubject check_f7666d3403b1_29.subject = .yes ∧
      ∀ v ∈ check_f7666d3403b1_29.verbs, e.measure v check_f7666d3403b1_29.subject = .yes) ∧
    review check_f7666d3403b1_29 {e with outcome := f} = ((review check_f7666d3403b1_29 e).1, f check_f7666d3403b1_29.subject) :=
  ⟨recorded_iff check_f7666d3403b1_29 e, outcome_independent check_f7666d3403b1_29 e f⟩
example : tests check_f7666d3403b1_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十一条（节选）　鼓励和支持合理利用非物质文化遗产代表性项目开发具有地方特色、民族特色和市场潜力的文化产品和文化服务。
两项措施逐项核对
-/
def check_f7666d3403b1_41 : Rule :=
  ⟨"", ["鼓励", "支持"], "合理利用非物质文化遗产代表性项目开发具有地方特色、民族特色和市场潜力的文化产品和文化服务"⟩
theorem rule_f7666d3403b1_41 (e : Evidence) (f : String → Fact) :
    ((review check_f7666d3403b1_41 e).1 = .recorded ↔
      check_f7666d3403b1_41.verbs ≠ [] ∧ e.scope check_f7666d3403b1_41.context = .yes ∧
      e.sameSubject check_f7666d3403b1_41.subject = .yes ∧
      ∀ v ∈ check_f7666d3403b1_41.verbs, e.measure v check_f7666d3403b1_41.subject = .yes) ∧
    review check_f7666d3403b1_41 {e with outcome := f} = ((review check_f7666d3403b1_41 e).1, f check_f7666d3403b1_41.subject) :=
  ⟨recorded_iff check_f7666d3403b1_41 e, outcome_independent check_f7666d3403b1_41 e f⟩
example : tests check_f7666d3403b1_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五条（节选）　县级以上人民代表大会及其常务委员会应当加强对本级政府预算决算的全口径审查和全过程监管，强化对财政政策的审查监督，重点审查支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务、政府预算收入、预算绩效管理等。
工作措施与目标分列核对
-/
def check_716111822760_5 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会应当", ["加强"], "对本级政府预算决算的全口径审查和全过程监管，强化对财政政策的审查监督，重点审查支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、政府债务、政府预算收入、预算绩效管理等"⟩
theorem rule_716111822760_5 (e : Evidence) (f : String → Fact) :
    ((review check_716111822760_5 e).1 = .recorded ↔
      check_716111822760_5.verbs ≠ [] ∧ e.scope check_716111822760_5.context = .yes ∧
      e.sameSubject check_716111822760_5.subject = .yes ∧
      ∀ v ∈ check_716111822760_5.verbs, e.measure v check_716111822760_5.subject = .yes) ∧
    review check_716111822760_5 {e with outcome := f} = ((review check_716111822760_5 e).1, f check_716111822760_5.subject) :=
  ⟨recorded_iff check_716111822760_5 e, outcome_independent check_716111822760_5 e f⟩
example : tests check_716111822760_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第六条（节选）　鼓励和支持国内外企业及其他投资主体参与高新区的建设和管理。
两项措施逐项核对
-/
def check_11b5f0992d8d_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "国内外企业及其他投资主体参与高新区的建设和管理"⟩
theorem rule_11b5f0992d8d_6 (e : Evidence) (f : String → Fact) :
    ((review check_11b5f0992d8d_6 e).1 = .recorded ↔
      check_11b5f0992d8d_6.verbs ≠ [] ∧ e.scope check_11b5f0992d8d_6.context = .yes ∧
      e.sameSubject check_11b5f0992d8d_6.subject = .yes ∧
      ∀ v ∈ check_11b5f0992d8d_6.verbs, e.measure v check_11b5f0992d8d_6.subject = .yes) ∧
    review check_11b5f0992d8d_6 {e with outcome := f} = ((review check_11b5f0992d8d_6 e).1, f check_11b5f0992d8d_6.subject) :=
  ⟨recorded_iff check_11b5f0992d8d_6 e, outcome_independent check_11b5f0992d8d_6 e f⟩
example : tests check_11b5f0992d8d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十二条（节选）　鼓励和支持企业、高等院校、科研院所以及其他社会组织和个人，在高新区设立多种所有制形式的科技企业孵化器、大学科技园和生产力促进中心。
两项措施逐项核对
-/
def check_11b5f0992d8d_22 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业、高等院校、科研院所以及其他社会组织和个人，在高新区设立多种所有制形式的科技企业孵化器、大学科技园和生产力促进中心"⟩
theorem rule_11b5f0992d8d_22 (e : Evidence) (f : String → Fact) :
    ((review check_11b5f0992d8d_22 e).1 = .recorded ↔
      check_11b5f0992d8d_22.verbs ≠ [] ∧ e.scope check_11b5f0992d8d_22.context = .yes ∧
      e.sameSubject check_11b5f0992d8d_22.subject = .yes ∧
      ∀ v ∈ check_11b5f0992d8d_22.verbs, e.measure v check_11b5f0992d8d_22.subject = .yes) ∧
    review check_11b5f0992d8d_22 {e with outcome := f} = ((review check_11b5f0992d8d_22 e).1, f check_11b5f0992d8d_22.subject) :=
  ⟨recorded_iff check_11b5f0992d8d_22 e, outcome_independent check_11b5f0992d8d_22 e f⟩
example : tests check_11b5f0992d8d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十三条（节选）　支持产业技术联盟组织申报国家和自治区重大科技项目、各类科技计划项目和重大高新技术产业化项目，承担科技基础设施建设。
工作措施与目标分列核对
-/
def check_11b5f0992d8d_23 : Rule :=
  ⟨"", ["支持"], "产业技术联盟组织申报国家和自治区重大科技项目、各类科技计划项目和重大高新技术产业化项目，承担科技基础设施建设"⟩
theorem rule_11b5f0992d8d_23 (e : Evidence) (f : String → Fact) :
    ((review check_11b5f0992d8d_23 e).1 = .recorded ↔
      check_11b5f0992d8d_23.verbs ≠ [] ∧ e.scope check_11b5f0992d8d_23.context = .yes ∧
      e.sameSubject check_11b5f0992d8d_23.subject = .yes ∧
      ∀ v ∈ check_11b5f0992d8d_23.verbs, e.measure v check_11b5f0992d8d_23.subject = .yes) ∧
    review check_11b5f0992d8d_23 {e with outcome := f} = ((review check_11b5f0992d8d_23 e).1, f check_11b5f0992d8d_23.subject) :=
  ⟨recorded_iff check_11b5f0992d8d_23 e, outcome_independent check_11b5f0992d8d_23 e f⟩
example : tests check_11b5f0992d8d_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第六条（节选）　自治区鼓励开展高速公路规划、建设、经营、服务、养护、使用、管理工作创新研究，推动大数据、互联网、人工智能等新技术赋能高速公路发展，推进智慧高速公路建设，构建先进的高速公路交通信息基础设施。
工作措施与目标分列核对
-/
def check_a940fc36abe8_6 : Rule :=
  ⟨"自治区", ["鼓励"], "开展高速公路规划、建设、经营、服务、养护、使用、管理工作创新研究，推动大数据、互联网、人工智能等新技术赋能高速公路发展，推进智慧高速公路建设，构建先进的高速公路交通信息基础设施"⟩
theorem rule_a940fc36abe8_6 (e : Evidence) (f : String → Fact) :
    ((review check_a940fc36abe8_6 e).1 = .recorded ↔
      check_a940fc36abe8_6.verbs ≠ [] ∧ e.scope check_a940fc36abe8_6.context = .yes ∧
      e.sameSubject check_a940fc36abe8_6.subject = .yes ∧
      ∀ v ∈ check_a940fc36abe8_6.verbs, e.measure v check_a940fc36abe8_6.subject = .yes) ∧
    review check_a940fc36abe8_6 {e with outcome := f} = ((review check_a940fc36abe8_6 e).1, f check_a940fc36abe8_6.subject) :=
  ⟨recorded_iff check_a940fc36abe8_6 e, outcome_independent check_a940fc36abe8_6 e f⟩
example : tests check_a940fc36abe8_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
