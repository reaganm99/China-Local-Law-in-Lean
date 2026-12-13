import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十七条（节选）　推行“先放行后改单”，缩短改单作业时间。
地方行动与政策成效分开记录
-/
def check_c0adb6b0108b_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "“先放行后改单”，缩短改单作业时间"⟩
theorem rule_c0adb6b0108b_27 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_27 e).1 = .recorded ↔
      check_c0adb6b0108b_27.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_27.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_27.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_27.verbs, e.measure v check_c0adb6b0108b_27.subject = .yes) ∧
    review check_c0adb6b0108b_27 {e with outcome := f} = ((review check_c0adb6b0108b_27 e).1, f check_c0adb6b0108b_27.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_27 e, outcome_independent check_c0adb6b0108b_27 e f⟩
example : tests check_c0adb6b0108b_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十条（节选）　支持引进和培育服务贸易总部，鼓励建设服务贸易集聚区和服务出口基地。
地方行动与政策成效分开记录
-/
def check_c0adb6b0108b_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "引进和培育服务贸易总部，鼓励建设服务贸易集聚区和服务出口基地"⟩
theorem rule_c0adb6b0108b_30 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_30 e).1 = .recorded ↔
      check_c0adb6b0108b_30.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_30.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_30.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_30.verbs, e.measure v check_c0adb6b0108b_30.subject = .yes) ∧
    review check_c0adb6b0108b_30 {e with outcome := f} = ((review check_c0adb6b0108b_30 e).1, f check_c0adb6b0108b_30.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_30 e, outcome_independent check_c0adb6b0108b_30 e f⟩
example : tests check_c0adb6b0108b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十八条（节选）　鼓励保险资金支持租赁业发展，丰富保险投资工具。
地方行动与政策成效分开记录
-/
def check_c0adb6b0108b_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "保险资金支持租赁业发展，丰富保险投资工具"⟩
theorem rule_c0adb6b0108b_38 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_38 e).1 = .recorded ↔
      check_c0adb6b0108b_38.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_38.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_38.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_38.verbs, e.measure v check_c0adb6b0108b_38.subject = .yes) ∧
    review check_c0adb6b0108b_38 {e with outcome := f} = ((review check_c0adb6b0108b_38 e).1, f check_c0adb6b0108b_38.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_38 e, outcome_independent check_c0adb6b0108b_38 e f⟩
example : tests check_c0adb6b0108b_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十二条（节选）　支持信息化企业开展北斗导航、大数据、人工智能等相关领域的国际合作。
地方行动与政策成效分开记录
-/
def check_c0adb6b0108b_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "信息化企业开展北斗导航、大数据、人工智能等相关领域的国际合作"⟩
theorem rule_c0adb6b0108b_42 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_42 e).1 = .recorded ↔
      check_c0adb6b0108b_42.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_42.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_42.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_42.verbs, e.measure v check_c0adb6b0108b_42.subject = .yes) ∧
    review check_c0adb6b0108b_42 {e with outcome := f} = ((review check_c0adb6b0108b_42 e).1, f check_c0adb6b0108b_42.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_42 e, outcome_independent check_c0adb6b0108b_42 e f⟩
example : tests check_c0adb6b0108b_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十六条（节选）　加强口岸互联互通，建立跨区域港口联盟、港航联盟，创新发展中国—东盟港口城市合作网络。
地方行动与政策成效分开记录
-/
def check_c0adb6b0108b_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "口岸互联互通，建立跨区域港口联盟、港航联盟，创新发展中国—东盟港口城市合作网络"⟩
theorem rule_c0adb6b0108b_46 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_46 e).1 = .recorded ↔
      check_c0adb6b0108b_46.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_46.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_46.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_46.verbs, e.measure v check_c0adb6b0108b_46.subject = .yes) ∧
    review check_c0adb6b0108b_46 {e with outcome := f} = ((review check_c0adb6b0108b_46 e).1, f check_c0adb6b0108b_46.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_46 e, outcome_independent check_c0adb6b0108b_46 e f⟩
example : tests check_c0adb6b0108b_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十五条（节选）　鼓励各片区管理机构在科技成果权属改革、科研经费包干使用、科技项目开放合作等方面先行先试，为科技人才和创新创业团队提供创业与发展平台。
地方行动与政策成效分开记录
-/
def check_c0adb6b0108b_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "各片区管理机构在科技成果权属改革、科研经费包干使用、科技项目开放合作等方面先行先试，为科技人才和创新创业团队提供创业与发展平台"⟩
theorem rule_c0adb6b0108b_55 (e : Evidence) (f : String → Fact) :
    ((review check_c0adb6b0108b_55 e).1 = .recorded ↔
      check_c0adb6b0108b_55.verbs ≠ [] ∧ e.scope check_c0adb6b0108b_55.context = .yes ∧
      e.sameSubject check_c0adb6b0108b_55.subject = .yes ∧
      ∀ v ∈ check_c0adb6b0108b_55.verbs, e.measure v check_c0adb6b0108b_55.subject = .yes) ∧
    review check_c0adb6b0108b_55 {e with outcome := f} = ((review check_c0adb6b0108b_55 e).1, f check_c0adb6b0108b_55.subject) :=
  ⟨recorded_iff check_c0adb6b0108b_55 e, outcome_independent check_c0adb6b0108b_55 e f⟩
example : tests check_c0adb6b0108b_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十七条（节选）　加快构建跨境金融、跨境物流、数字经济、机械电子、汽车、纺织和农产品食品加工等跨境产业链，支持发展高质量、高技术、高附加值产品贸易。
地方行动与政策成效分开记录
-/
def check_2448ebc1a6ee_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "构建跨境金融、跨境物流、数字经济、机械电子、汽车、纺织和农产品食品加工等跨境产业链，支持发展高质量、高技术、高附加值产品贸易"⟩
theorem rule_2448ebc1a6ee_17 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_17 e).1 = .recorded ↔
      check_2448ebc1a6ee_17.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_17.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_17.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_17.verbs, e.measure v check_2448ebc1a6ee_17.subject = .yes) ∧
    review check_2448ebc1a6ee_17 {e with outcome := f} = ((review check_2448ebc1a6ee_17 e).1, f check_2448ebc1a6ee_17.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_17 e, outcome_independent check_2448ebc1a6ee_17 e f⟩
example : tests check_2448ebc1a6ee_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十七条（节选）　优化临港优势产业布局，统筹北海、钦州、防城港产业协同发展，加快发展临港优势产业集群、临港新兴产业集群、临港现代服务业、旅游和康养产业、医学医药产业。
地方行动与政策成效分开记录
-/
def check_2448ebc1a6ee_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "临港优势产业布局，统筹北海、钦州、防城港产业协同发展，加快发展临港优势产业集群、临港新兴产业集群、临港现代服务业、旅游和康养产业、医学医药产业"⟩
theorem rule_2448ebc1a6ee_37 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_37 e).1 = .recorded ↔
      check_2448ebc1a6ee_37.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_37.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_37.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_37.verbs, e.measure v check_2448ebc1a6ee_37.subject = .yes) ∧
    review check_2448ebc1a6ee_37 {e with outcome := f} = ((review check_2448ebc1a6ee_37 e).1, f check_2448ebc1a6ee_37.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_37 e, outcome_independent check_2448ebc1a6ee_37 e f⟩
example : tests check_2448ebc1a6ee_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十八条（节选）　加快建设国家物流枢纽承载城市和互联互通交通网络，加强港航基础设施建设，加快建设铁海联运自动化码头，积极推进西部陆海新通道与中欧班列相衔接，加快建设西部陆海新通道国际门户港。
地方行动与政策成效分开记录
-/
def check_2448ebc1a6ee_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "建设国家物流枢纽承载城市和互联互通交通网络，加强港航基础设施建设，加快建设铁海联运自动化码头，积极推进西部陆海新通道与中欧班列相衔接，加快建设西部陆海新通道国际门户港"⟩
theorem rule_2448ebc1a6ee_38 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_38 e).1 = .recorded ↔
      check_2448ebc1a6ee_38.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_38.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_38.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_38.verbs, e.measure v check_2448ebc1a6ee_38.subject = .yes) ∧
    review check_2448ebc1a6ee_38 {e with outcome := f} = ((review check_2448ebc1a6ee_38 e).1, f check_2448ebc1a6ee_38.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_38 e, outcome_independent check_2448ebc1a6ee_38 e f⟩
example : tests check_2448ebc1a6ee_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十九条（节选）　加快建设高水平开放合作核心平台，发展开放型经济，加强区域联动协调发展，统筹推进海关特殊监管区域转型升级和协同联动发展，建设加工制造、研发设计、物流分拨、检验维修、销售服务等中心。
地方行动与政策成效分开记录
-/
def check_2448ebc1a6ee_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "建设高水平开放合作核心平台，发展开放型经济，加强区域联动协调发展，统筹推进海关特殊监管区域转型升级和协同联动发展，建设加工制造、研发设计、物流分拨、检验维修、销售服务等中心"⟩
theorem rule_2448ebc1a6ee_39 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_39 e).1 = .recorded ↔
      check_2448ebc1a6ee_39.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_39.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_39.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_39.verbs, e.measure v check_2448ebc1a6ee_39.subject = .yes) ∧
    review check_2448ebc1a6ee_39 {e with outcome := f} = ((review check_2448ebc1a6ee_39 e).1, f check_2448ebc1a6ee_39.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_39 e, outcome_independent check_2448ebc1a6ee_39 e f⟩
example : tests check_2448ebc1a6ee_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十条（节选）　加强生态环境监督管理一体化平台建设，统筹垃圾填埋、污水处理、大气污染防治、固体废物处置等环境保护基础设施建设，实施跨区域污染联合会商、重点流域水环境和近岸海域污染联合防治制度，建立健全跨区域联合执法和专项执法机制，统筹构建沿海红树林湿地、海洋公园、生态旅游区以及其他自然保护区的污染防治体系，形成相互协同、陆海统筹的生态安全格局。
地方行动与政策成效分开记录
-/
def check_2448ebc1a6ee_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "生态环境监督管理一体化平台建设，统筹垃圾填埋、污水处理、大气污染防治、固体废物处置等环境保护基础设施建设，实施跨区域污染联合会商、重点流域水环境和近岸海域污染联合防治制度，建立健全跨区域联合执法和专项执法机制，统筹构建沿海红树林湿地、海洋公园、生态旅游区以及其他自然保护区的污染防治体系，形成相互协同、陆海统筹的生态安全格局"⟩
theorem rule_2448ebc1a6ee_40 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_40 e).1 = .recorded ↔
      check_2448ebc1a6ee_40.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_40.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_40.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_40.verbs, e.measure v check_2448ebc1a6ee_40.subject = .yes) ∧
    review check_2448ebc1a6ee_40 {e with outcome := f} = ((review check_2448ebc1a6ee_40 e).1, f check_2448ebc1a6ee_40.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_40 e, outcome_independent check_2448ebc1a6ee_40 e f⟩
example : tests check_2448ebc1a6ee_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十一条（节选）　加强教育资源深度合作，统一教育发展主要指标，统筹职业教育。
地方行动与政策成效分开记录
-/
def check_2448ebc1a6ee_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "教育资源深度合作，统一教育发展主要指标，统筹职业教育"⟩
theorem rule_2448ebc1a6ee_41 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_41 e).1 = .recorded ↔
      check_2448ebc1a6ee_41.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_41.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_41.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_41.verbs, e.measure v check_2448ebc1a6ee_41.subject = .yes) ∧
    review check_2448ebc1a6ee_41 {e with outcome := f} = ((review check_2448ebc1a6ee_41 e).1, f check_2448ebc1a6ee_41.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_41 e, outcome_independent check_2448ebc1a6ee_41 e f⟩
example : tests check_2448ebc1a6ee_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三条（节选）　自治区采取措施充分发挥壮医药、瑶医药等少数民族医药作用，促进壮医药、瑶医药等少数民族医药传承、创新与发展。
地方行动与政策成效分开记录
-/
def check_3caa8f7fb4e6_3 : Rule :=
  ⟨"自治区", ["采取"], "措施充分发挥壮医药、瑶医药等少数民族医药作用，促进壮医药、瑶医药等少数民族医药传承、创新与发展"⟩
theorem rule_3caa8f7fb4e6_3 (e : Evidence) (f : String → Fact) :
    ((review check_3caa8f7fb4e6_3 e).1 = .recorded ↔
      check_3caa8f7fb4e6_3.verbs ≠ [] ∧ e.scope check_3caa8f7fb4e6_3.context = .yes ∧
      e.sameSubject check_3caa8f7fb4e6_3.subject = .yes ∧
      ∀ v ∈ check_3caa8f7fb4e6_3.verbs, e.measure v check_3caa8f7fb4e6_3.subject = .yes) ∧
    review check_3caa8f7fb4e6_3 {e with outcome := f} = ((review check_3caa8f7fb4e6_3 e).1, f check_3caa8f7fb4e6_3.subject) :=
  ⟨recorded_iff check_3caa8f7fb4e6_3 e, outcome_independent check_3caa8f7fb4e6_3 e f⟩
example : tests check_3caa8f7fb4e6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十四条（节选）　鼓励社会力量举办中医医疗机构。
地方行动与政策成效分开记录
-/
def check_3caa8f7fb4e6_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量举办中医医疗机构"⟩
theorem rule_3caa8f7fb4e6_14 (e : Evidence) (f : String → Fact) :
    ((review check_3caa8f7fb4e6_14 e).1 = .recorded ↔
      check_3caa8f7fb4e6_14.verbs ≠ [] ∧ e.scope check_3caa8f7fb4e6_14.context = .yes ∧
      e.sameSubject check_3caa8f7fb4e6_14.subject = .yes ∧
      ∀ v ∈ check_3caa8f7fb4e6_14.verbs, e.measure v check_3caa8f7fb4e6_14.subject = .yes) ∧
    review check_3caa8f7fb4e6_14 {e with outcome := f} = ((review check_3caa8f7fb4e6_14 e).1, f check_3caa8f7fb4e6_14.subject) :=
  ⟨recorded_iff check_3caa8f7fb4e6_14 e, outcome_independent check_3caa8f7fb4e6_14 e f⟩
example : tests check_3caa8f7fb4e6_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十条（节选）　鼓励发展供应链金融，支持金融机构依托供应链核心企业的信用和交易信息，为上下游中小企业提供无需抵押担保的订单融资、仓单融资、应收账款融资等服务。
地方行动与政策成效分开记录
-/
def check_1d5c2d7c2c8b_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展供应链金融，支持金融机构依托供应链核心企业的信用和交易信息，为上下游中小企业提供无需抵押担保的订单融资、仓单融资、应收账款融资等服务"⟩
theorem rule_1d5c2d7c2c8b_20 (e : Evidence) (f : String → Fact) :
    ((review check_1d5c2d7c2c8b_20 e).1 = .recorded ↔
      check_1d5c2d7c2c8b_20.verbs ≠ [] ∧ e.scope check_1d5c2d7c2c8b_20.context = .yes ∧
      e.sameSubject check_1d5c2d7c2c8b_20.subject = .yes ∧
      ∀ v ∈ check_1d5c2d7c2c8b_20.verbs, e.measure v check_1d5c2d7c2c8b_20.subject = .yes) ∧
    review check_1d5c2d7c2c8b_20 {e with outcome := f} = ((review check_1d5c2d7c2c8b_20 e).1, f check_1d5c2d7c2c8b_20.subject) :=
  ⟨recorded_iff check_1d5c2d7c2c8b_20 e, outcome_independent check_1d5c2d7c2c8b_20 e f⟩
example : tests check_1d5c2d7c2c8b_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_d4a1151fe19d_3 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_d4a1151fe19d_3 (e : Evidence) (f : String → Fact) :
    ((review check_d4a1151fe19d_3 e).1 = .recorded ↔
      check_d4a1151fe19d_3.verbs ≠ [] ∧ e.scope check_d4a1151fe19d_3.context = .yes ∧
      e.sameSubject check_d4a1151fe19d_3.subject = .yes ∧
      ∀ v ∈ check_d4a1151fe19d_3.verbs, e.measure v check_d4a1151fe19d_3.subject = .yes) ∧
    review check_d4a1151fe19d_3 {e with outcome := f} = ((review check_d4a1151fe19d_3 e).1, f check_d4a1151fe19d_3.subject) :=
  ⟨recorded_iff check_d4a1151fe19d_3 e, outcome_independent check_d4a1151fe19d_3 e f⟩
example : tests check_d4a1151fe19d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十条（节选）　建立健全农业农村人才工作体制机制，激发人才要素活力，完善人才培养、引进、使用、激励措施，大力培育造就本土人才，建立城乡、区域、校地之间人才培养合作与交流机制，鼓励各类人才投身乡村建设，鼓励和支持社会各方为农业农村人才提供教育培训、技术支持、创业指导等服务，促进农业农村人才队伍建设。
地方行动与政策成效分开记录
-/
def check_0abd633ae6c7_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "农业农村人才工作体制机制，激发人才要素活力，完善人才培养、引进、使用、激励措施，大力培育造就本土人才，建立城乡、区域、校地之间人才培养合作与交流机制，鼓励各类人才投身乡村建设，鼓励和支持社会各方为农业农村人才提供教育培训、技术支持、创业指导等服务，促进农业农村人才队伍建设"⟩
theorem rule_0abd633ae6c7_30 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_30 e).1 = .recorded ↔
      check_0abd633ae6c7_30.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_30.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_30.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_30.verbs, e.measure v check_0abd633ae6c7_30.subject = .yes) ∧
    review check_0abd633ae6c7_30 {e with outcome := f} = ((review check_0abd633ae6c7_30 e).1, f check_0abd633ae6c7_30.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_30 e, outcome_independent check_0abd633ae6c7_30 e f⟩
example : tests check_0abd633ae6c7_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十三条（节选）　加强农业农村科研人才和农业技术推广人才队伍建设，实施基层农业技术人员素质提升工程，支持乡村农业技术人员定向培养工作，推行科技特派员制度，整合各类教育培训资源，培育农业生产服务、农机推广应用、乡村手工业、建筑业和民间工艺等重点领域和乡村财会管理等农村实用专业人才，以及新型农业经营主体骨干、农业实用人才带头人、农业经理人。
地方行动与政策成效分开记录
-/
def check_0abd633ae6c7_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农业农村科研人才和农业技术推广人才队伍建设，实施基层农业技术人员素质提升工程，支持乡村农业技术人员定向培养工作，推行科技特派员制度，整合各类教育培训资源，培育农业生产服务、农机推广应用、乡村手工业、建筑业和民间工艺等重点领域和乡村财会管理等农村实用专业人才，以及新型农业经营主体骨干、农业实用人才带头人、农业经理人"⟩
theorem rule_0abd633ae6c7_33 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_33 e).1 = .recorded ↔
      check_0abd633ae6c7_33.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_33.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_33.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_33.verbs, e.measure v check_0abd633ae6c7_33.subject = .yes) ∧
    review check_0abd633ae6c7_33 {e with outcome := f} = ((review check_0abd633ae6c7_33 e).1, f check_0abd633ae6c7_33.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_33 e, outcome_independent check_0abd633ae6c7_33 e f⟩
example : tests check_0abd633ae6c7_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十四条（节选）　加强乡村教师队伍建设，加大定向培养、招录乡村教师力度，鼓励和支持城市学校教师和高等学校毕业生到乡村学校支教、任教，对乡村教师的编制核定、工资福利、住房安置、职称评聘予以倾斜，加大乡村教师培训力度，提高乡村教师学历层次、整体素质和乡村教育现代化水平。
地方行动与政策成效分开记录
-/
def check_0abd633ae6c7_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "乡村教师队伍建设，加大定向培养、招录乡村教师力度，鼓励和支持城市学校教师和高等学校毕业生到乡村学校支教、任教，对乡村教师的编制核定、工资福利、住房安置、职称评聘予以倾斜，加大乡村教师培训力度，提高乡村教师学历层次、整体素质和乡村教育现代化水平"⟩
theorem rule_0abd633ae6c7_34 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_34 e).1 = .recorded ↔
      check_0abd633ae6c7_34.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_34.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_34.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_34.verbs, e.measure v check_0abd633ae6c7_34.subject = .yes) ∧
    review check_0abd633ae6c7_34 {e with outcome := f} = ((review check_0abd633ae6c7_34 e).1, f check_0abd633ae6c7_34.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_34 e, outcome_independent check_0abd633ae6c7_34 e f⟩
example : tests check_0abd633ae6c7_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十六条（节选）　建立健全农业循环经济评价指标体系和评价考核制度，推动农业循环经济规范化、标准化发展。
地方行动与政策成效分开记录
-/
def check_0abd633ae6c7_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "农业循环经济评价指标体系和评价考核制度，推动农业循环经济规范化、标准化发展"⟩
theorem rule_0abd633ae6c7_46 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_46 e).1 = .recorded ↔
      check_0abd633ae6c7_46.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_46.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_46.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_46.verbs, e.measure v check_0abd633ae6c7_46.subject = .yes) ∧
    review check_0abd633ae6c7_46 {e with outcome := f} = ((review check_0abd633ae6c7_46 e).1, f check_0abd633ae6c7_46.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_46 e, outcome_independent check_0abd633ae6c7_46 e f⟩
example : tests check_0abd633ae6c7_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三条（节选）　自治区人民代表大会坚持以人民为中心，践行全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方行动与政策成效分开记录
-/
def check_b0c84ee8f95e_3 : Rule :=
  ⟨"自治区人民代表大会", ["坚持"], "以人民为中心，践行全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_b0c84ee8f95e_3 (e : Evidence) (f : String → Fact) :
    ((review check_b0c84ee8f95e_3 e).1 = .recorded ↔
      check_b0c84ee8f95e_3.verbs ≠ [] ∧ e.scope check_b0c84ee8f95e_3.context = .yes ∧
      e.sameSubject check_b0c84ee8f95e_3.subject = .yes ∧
      ∀ v ∈ check_b0c84ee8f95e_3.verbs, e.measure v check_b0c84ee8f95e_3.subject = .yes) ∧
    review check_b0c84ee8f95e_3 {e with outcome := f} = ((review check_b0c84ee8f95e_3 e).1, f check_b0c84ee8f95e_3.subject) :=
  ⟨recorded_iff check_b0c84ee8f95e_3 e, outcome_independent check_b0c84ee8f95e_3 e f⟩
example : tests check_b0c84ee8f95e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十九条（节选）　鼓励、支持养老机构开展居家社区养老服务，以及在老年人住所（居所）设立家庭养老床位，提供连续、稳定、专业的养老服务。
同一事项的两项地方行动记录
-/
def check_9d2660b36a4d_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "养老机构开展居家社区养老服务，以及在老年人住所（居所）设立家庭养老床位，提供连续、稳定、专业的养老服务"⟩
theorem rule_9d2660b36a4d_29 (e : Evidence) (f : String → Fact) :
    ((review check_9d2660b36a4d_29 e).1 = .recorded ↔
      check_9d2660b36a4d_29.verbs ≠ [] ∧ e.scope check_9d2660b36a4d_29.context = .yes ∧
      e.sameSubject check_9d2660b36a4d_29.subject = .yes ∧
      ∀ v ∈ check_9d2660b36a4d_29.verbs, e.measure v check_9d2660b36a4d_29.subject = .yes) ∧
    review check_9d2660b36a4d_29 {e with outcome := f} = ((review check_9d2660b36a4d_29 e).1, f check_9d2660b36a4d_29.subject) :=
  ⟨recorded_iff check_9d2660b36a4d_29 e, outcome_independent check_9d2660b36a4d_29 e f⟩
example : tests check_9d2660b36a4d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十一条（节选）　鼓励和支持二级以上综合医院与养老机构开展对口支援、合作共建、建设医疗养老联合体等，整合医疗、康复、养老和护理资源，为老年人提供治疗期住院、康复期护理、稳定期生活照料以及安宁疗护等一体化的健康和养老服务。
同一事项的两项地方行动记录
-/
def check_9d2660b36a4d_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "二级以上综合医院与养老机构开展对口支援、合作共建、建设医疗养老联合体等，整合医疗、康复、养老和护理资源，为老年人提供治疗期住院、康复期护理、稳定期生活照料以及安宁疗护等一体化的健康和养老服务"⟩
theorem rule_9d2660b36a4d_41 (e : Evidence) (f : String → Fact) :
    ((review check_9d2660b36a4d_41 e).1 = .recorded ↔
      check_9d2660b36a4d_41.verbs ≠ [] ∧ e.scope check_9d2660b36a4d_41.context = .yes ∧
      e.sameSubject check_9d2660b36a4d_41.subject = .yes ∧
      ∀ v ∈ check_9d2660b36a4d_41.verbs, e.measure v check_9d2660b36a4d_41.subject = .yes) ∧
    review check_9d2660b36a4d_41 {e with outcome := f} = ((review check_9d2660b36a4d_41 e).1, f check_9d2660b36a4d_41.subject) :=
  ⟨recorded_iff check_9d2660b36a4d_41 e, outcome_independent check_9d2660b36a4d_41 e f⟩
example : tests check_9d2660b36a4d_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十五条（节选）　建立自治区、设区的市、县、乡镇四级养老服务指导机制，统筹推进养老服务的指导、监管、评估、培训等工作。
地方行动与政策成效分开记录
-/
def check_9d2660b36a4d_65 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "自治区、设区的市、县、乡镇四级养老服务指导机制，统筹推进养老服务的指导、监管、评估、培训等工作"⟩
theorem rule_9d2660b36a4d_65 (e : Evidence) (f : String → Fact) :
    ((review check_9d2660b36a4d_65 e).1 = .recorded ↔
      check_9d2660b36a4d_65.verbs ≠ [] ∧ e.scope check_9d2660b36a4d_65.context = .yes ∧
      e.sameSubject check_9d2660b36a4d_65.subject = .yes ∧
      ∀ v ∈ check_9d2660b36a4d_65.verbs, e.measure v check_9d2660b36a4d_65.subject = .yes) ∧
    review check_9d2660b36a4d_65 {e with outcome := f} = ((review check_9d2660b36a4d_65 e).1, f check_9d2660b36a4d_65.subject) :=
  ⟨recorded_iff check_9d2660b36a4d_65 e, outcome_independent check_9d2660b36a4d_65 e f⟩
example : tests check_9d2660b36a4d_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十七条（节选）　推动建立病死动物无害化处理和保险理赔联动机制。
地方行动与政策成效分开记录
-/
def check_3e6731c08208_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立病死动物无害化处理和保险理赔联动机制"⟩
theorem rule_3e6731c08208_37 (e : Evidence) (f : String → Fact) :
    ((review check_3e6731c08208_37 e).1 = .recorded ↔
      check_3e6731c08208_37.verbs ≠ [] ∧ e.scope check_3e6731c08208_37.context = .yes ∧
      e.sameSubject check_3e6731c08208_37.subject = .yes ∧
      ∀ v ∈ check_3e6731c08208_37.verbs, e.measure v check_3e6731c08208_37.subject = .yes) ∧
    review check_3e6731c08208_37 {e with outcome := f} = ((review check_3e6731c08208_37 e).1, f check_3e6731c08208_37.subject) :=
  ⟨recorded_iff check_3e6731c08208_37 e, outcome_independent check_3e6731c08208_37 e f⟩
example : tests check_3e6731c08208_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十六条（节选）　县级以上人民政府人力资源社会保障行政部门联合地方总工会、用人单位代表组织等单位建立劳动人事争议预警机制，通过大数据共享，开展劳动人事争议矛盾和风险的监测研判。
地方行动与政策成效分开记录
-/
def check_ee0877faad2f_16 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门联合地方总工会、用人单位代表组织等单位", ["建立"], "劳动人事争议预警机制，通过大数据共享，开展劳动人事争议矛盾和风险的监测研判"⟩
theorem rule_ee0877faad2f_16 (e : Evidence) (f : String → Fact) :
    ((review check_ee0877faad2f_16 e).1 = .recorded ↔
      check_ee0877faad2f_16.verbs ≠ [] ∧ e.scope check_ee0877faad2f_16.context = .yes ∧
      e.sameSubject check_ee0877faad2f_16.subject = .yes ∧
      ∀ v ∈ check_ee0877faad2f_16.verbs, e.measure v check_ee0877faad2f_16.subject = .yes) ∧
    review check_ee0877faad2f_16 {e with outcome := f} = ((review check_ee0877faad2f_16 e).1, f check_ee0877faad2f_16.subject) :=
  ⟨recorded_iff check_ee0877faad2f_16 e, outcome_independent check_ee0877faad2f_16 e f⟩
example : tests check_ee0877faad2f_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第六条（节选）　自治区人民政府建立北海银滩保护协调机制，协调自治区发展和改革、环境保护、财政、国土资源、住房和城乡建设、公安、水利、林业、旅游等有关部门和北海市人民政府，解决北海银滩保护政策、资金投入、项目建设、环境保护等重大问题。
地方行动与政策成效分开记录
-/
def check_a758dd9a3a8e_6 : Rule :=
  ⟨"自治区人民政府", ["建立"], "北海银滩保护协调机制，协调自治区发展和改革、环境保护、财政、国土资源、住房和城乡建设、公安、水利、林业、旅游等有关部门和北海市人民政府，解决北海银滩保护政策、资金投入、项目建设、环境保护等重大问题"⟩
theorem rule_a758dd9a3a8e_6 (e : Evidence) (f : String → Fact) :
    ((review check_a758dd9a3a8e_6 e).1 = .recorded ↔
      check_a758dd9a3a8e_6.verbs ≠ [] ∧ e.scope check_a758dd9a3a8e_6.context = .yes ∧
      e.sameSubject check_a758dd9a3a8e_6.subject = .yes ∧
      ∀ v ∈ check_a758dd9a3a8e_6.verbs, e.measure v check_a758dd9a3a8e_6.subject = .yes) ∧
    review check_a758dd9a3a8e_6 {e with outcome := f} = ((review check_a758dd9a3a8e_6 e).1, f check_a758dd9a3a8e_6.subject) :=
  ⟨recorded_iff check_a758dd9a3a8e_6 e, outcome_independent check_a758dd9a3a8e_6 e f⟩
example : tests check_a758dd9a3a8e_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十九条（节选）　鼓励和支持具备危险废物经营资质条件的单位建设区域性危险废物收集网点和贮存设施，依法收集小微企业、科研机构、学校等产生的危险废物。
同一事项的两项地方行动记录
-/
def check_1bb91f5e4999_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "具备危险废物经营资质条件的单位建设区域性危险废物收集网点和贮存设施，依法收集小微企业、科研机构、学校等产生的危险废物"⟩
theorem rule_1bb91f5e4999_39 (e : Evidence) (f : String → Fact) :
    ((review check_1bb91f5e4999_39 e).1 = .recorded ↔
      check_1bb91f5e4999_39.verbs ≠ [] ∧ e.scope check_1bb91f5e4999_39.context = .yes ∧
      e.sameSubject check_1bb91f5e4999_39.subject = .yes ∧
      ∀ v ∈ check_1bb91f5e4999_39.verbs, e.measure v check_1bb91f5e4999_39.subject = .yes) ∧
    review check_1bb91f5e4999_39 {e with outcome := f} = ((review check_1bb91f5e4999_39 e).1, f check_1bb91f5e4999_39.subject) :=
  ⟨recorded_iff check_1bb91f5e4999_39 e, outcome_independent check_1bb91f5e4999_39 e f⟩
example : tests check_1bb91f5e4999_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十一条（节选）　鼓励和支持保险企业开发有关危险废物的环境污染责任险；
同一事项的两项地方行动记录
-/
def check_1bb91f5e4999_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "保险企业开发有关危险废物的环境污染责任险"⟩
theorem rule_1bb91f5e4999_51 (e : Evidence) (f : String → Fact) :
    ((review check_1bb91f5e4999_51 e).1 = .recorded ↔
      check_1bb91f5e4999_51.verbs ≠ [] ∧ e.scope check_1bb91f5e4999_51.context = .yes ∧
      e.sameSubject check_1bb91f5e4999_51.subject = .yes ∧
      ∀ v ∈ check_1bb91f5e4999_51.verbs, e.measure v check_1bb91f5e4999_51.subject = .yes) ∧
    review check_1bb91f5e4999_51 {e with outcome := f} = ((review check_1bb91f5e4999_51 e).1, f check_1bb91f5e4999_51.subject) :=
  ⟨recorded_iff check_1bb91f5e4999_51 e, outcome_independent check_1bb91f5e4999_51 e f⟩
example : tests check_1bb91f5e4999_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十七条（节选）　自治区落实最严格的耕地保护制度，严守耕地保护红线，加强用途管制，规范占补平衡，强化土地流转用途监管，推进闲置、荒芜土地利用，遏制耕地“非农化”、永久基本农田“非粮化”，提升耕地质量，逐步把永久基本农田全部建成高标准农田。
地方行动与政策成效分开记录
-/
def check_0cca74435909_17 : Rule :=
  ⟨"自治区", ["落实"], "最严格的耕地保护制度，严守耕地保护红线，加强用途管制，规范占补平衡，强化土地流转用途监管，推进闲置、荒芜土地利用，遏制耕地“非农化”、永久基本农田“非粮化”，提升耕地质量，逐步把永久基本农田全部建成高标准农田"⟩
theorem rule_0cca74435909_17 (e : Evidence) (f : String → Fact) :
    ((review check_0cca74435909_17 e).1 = .recorded ↔
      check_0cca74435909_17.verbs ≠ [] ∧ e.scope check_0cca74435909_17.context = .yes ∧
      e.sameSubject check_0cca74435909_17.subject = .yes ∧
      ∀ v ∈ check_0cca74435909_17.verbs, e.measure v check_0cca74435909_17.subject = .yes) ∧
    review check_0cca74435909_17 {e with outcome := f} = ((review check_0cca74435909_17 e).1, f check_0cca74435909_17.subject) :=
  ⟨recorded_iff check_0cca74435909_17 e, outcome_independent check_0cca74435909_17 e f⟩
example : tests check_0cca74435909_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二十一条（节选）　鼓励大型企业和其他有条件的生产经营单位建立安全生产教育实践基地，开展从业人员安全生产技能培训。
地方行动与政策成效分开记录
-/
def check_5a84430c13b4_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "大型企业和其他有条件的生产经营单位建立安全生产教育实践基地，开展从业人员安全生产技能培训"⟩
theorem rule_5a84430c13b4_21 (e : Evidence) (f : String → Fact) :
    ((review check_5a84430c13b4_21 e).1 = .recorded ↔
      check_5a84430c13b4_21.verbs ≠ [] ∧ e.scope check_5a84430c13b4_21.context = .yes ∧
      e.sameSubject check_5a84430c13b4_21.subject = .yes ∧
      ∀ v ∈ check_5a84430c13b4_21.verbs, e.measure v check_5a84430c13b4_21.subject = .yes) ∧
    review check_5a84430c13b4_21 {e with outcome := f} = ((review check_5a84430c13b4_21 e).1, f check_5a84430c13b4_21.subject) :=
  ⟨recorded_iff check_5a84430c13b4_21 e, outcome_independent check_5a84430c13b4_21 e f⟩
example : tests check_5a84430c13b4_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第七条（节选）　乡（镇）农业技术推广机构实行县级农业技术推广主管部门和乡（镇）人民政府双重领导、以县级农业技术推广主管部门领导为主的管理体制，业务上受上级农业技术推广机构的指导。
地方行动与政策成效分开记录
-/
def check_6397d64f1279_7 : Rule :=
  ⟨"乡（镇）农业技术推广机构", ["实行"], "县级农业技术推广主管部门和乡（镇）人民政府双重领导、以县级农业技术推广主管部门领导为主的管理体制，业务上受上级农业技术推广机构的指导"⟩
theorem rule_6397d64f1279_7 (e : Evidence) (f : String → Fact) :
    ((review check_6397d64f1279_7 e).1 = .recorded ↔
      check_6397d64f1279_7.verbs ≠ [] ∧ e.scope check_6397d64f1279_7.context = .yes ∧
      e.sameSubject check_6397d64f1279_7.subject = .yes ∧
      ∀ v ∈ check_6397d64f1279_7.verbs, e.measure v check_6397d64f1279_7.subject = .yes) ∧
    review check_6397d64f1279_7 {e with outcome := f} = ((review check_6397d64f1279_7 e).1, f check_6397d64f1279_7.subject) :=
  ⟨recorded_iff check_6397d64f1279_7 e, outcome_independent check_6397d64f1279_7 e f⟩
example : tests check_6397d64f1279_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二条（节选）　实行男女平等是国家的基本国策，保障妇女的合法权益是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_33663d30cb0a_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "男女平等是国家的基本国策，保障妇女的合法权益是全社会的共同责任"⟩
theorem rule_33663d30cb0a_2 (e : Evidence) (f : String → Fact) :
    ((review check_33663d30cb0a_2 e).1 = .recorded ↔
      check_33663d30cb0a_2.verbs ≠ [] ∧ e.scope check_33663d30cb0a_2.context = .yes ∧
      e.sameSubject check_33663d30cb0a_2.subject = .yes ∧
      ∀ v ∈ check_33663d30cb0a_2.verbs, e.measure v check_33663d30cb0a_2.subject = .yes) ∧
    review check_33663d30cb0a_2 {e with outcome := f} = ((review check_33663d30cb0a_2 e).1, f check_33663d30cb0a_2.subject) :=
  ⟨recorded_iff check_33663d30cb0a_2 e, outcome_independent check_33663d30cb0a_2 e f⟩
example : tests check_33663d30cb0a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三十八条（节选）　鼓励和引导火灾高危单位按照国家有关规定投保火灾公众责任保险。
同一事项的两项地方行动记录
-/
def check_c72ecc48ed37_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "火灾高危单位按照国家有关规定投保火灾公众责任保险"⟩
theorem rule_c72ecc48ed37_38 (e : Evidence) (f : String → Fact) :
    ((review check_c72ecc48ed37_38 e).1 = .recorded ↔
      check_c72ecc48ed37_38.verbs ≠ [] ∧ e.scope check_c72ecc48ed37_38.context = .yes ∧
      e.sameSubject check_c72ecc48ed37_38.subject = .yes ∧
      ∀ v ∈ check_c72ecc48ed37_38.verbs, e.measure v check_c72ecc48ed37_38.subject = .yes) ∧
    review check_c72ecc48ed37_38 {e with outcome := f} = ((review check_c72ecc48ed37_38 e).1, f check_c72ecc48ed37_38.subject) :=
  ⟨recorded_iff check_c72ecc48ed37_38 e, outcome_independent check_c72ecc48ed37_38 e f⟩
example : tests check_c72ecc48ed37_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十一条（节选）　建立较大以上火灾事故调查处理信息通报和整改措施落实情况评估制度，评估结果及时向社会公开。
地方行动与政策成效分开记录
-/
def check_c72ecc48ed37_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "较大以上火灾事故调查处理信息通报和整改措施落实情况评估制度，评估结果及时向社会公开"⟩
theorem rule_c72ecc48ed37_51 (e : Evidence) (f : String → Fact) :
    ((review check_c72ecc48ed37_51 e).1 = .recorded ↔
      check_c72ecc48ed37_51.verbs ≠ [] ∧ e.scope check_c72ecc48ed37_51.context = .yes ∧
      e.sameSubject check_c72ecc48ed37_51.subject = .yes ∧
      ∀ v ∈ check_c72ecc48ed37_51.verbs, e.measure v check_c72ecc48ed37_51.subject = .yes) ∧
    review check_c72ecc48ed37_51 {e with outcome := f} = ((review check_c72ecc48ed37_51 e).1, f check_c72ecc48ed37_51.subject) :=
  ⟨recorded_iff check_c72ecc48ed37_51 e, outcome_independent check_c72ecc48ed37_51 e f⟩
example : tests check_c72ecc48ed37_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十六条（节选）　鼓励和支持居民委员会、村民委员会组建群众性应急自救队伍。
同一事项的两项地方行动记录
-/
def check_1f21668d2bba_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "居民委员会、村民委员会组建群众性应急自救队伍"⟩
theorem rule_1f21668d2bba_26 (e : Evidence) (f : String → Fact) :
    ((review check_1f21668d2bba_26 e).1 = .recorded ↔
      check_1f21668d2bba_26.verbs ≠ [] ∧ e.scope check_1f21668d2bba_26.context = .yes ∧
      e.sameSubject check_1f21668d2bba_26.subject = .yes ∧
      ∀ v ∈ check_1f21668d2bba_26.verbs, e.measure v check_1f21668d2bba_26.subject = .yes) ∧
    review check_1f21668d2bba_26 {e with outcome := f} = ((review check_1f21668d2bba_26 e).1, f check_1f21668d2bba_26.subject) :=
  ⟨recorded_iff check_1f21668d2bba_26 e, outcome_independent check_1f21668d2bba_26 e f⟩
example : tests check_1f21668d2bba_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十一条（节选）　实行峰谷分时电价、季节性电价、可中断负荷电价制度，鼓励电力用户合理调整用电负荷。
地方行动与政策成效分开记录
-/
def check_42a2ead5104d_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "峰谷分时电价、季节性电价、可中断负荷电价制度，鼓励电力用户合理调整用电负荷"⟩
theorem rule_42a2ead5104d_31 (e : Evidence) (f : String → Fact) :
    ((review check_42a2ead5104d_31 e).1 = .recorded ↔
      check_42a2ead5104d_31.verbs ≠ [] ∧ e.scope check_42a2ead5104d_31.context = .yes ∧
      e.sameSubject check_42a2ead5104d_31.subject = .yes ∧
      ∀ v ∈ check_42a2ead5104d_31.verbs, e.measure v check_42a2ead5104d_31.subject = .yes) ∧
    review check_42a2ead5104d_31 {e with outcome := f} = ((review check_42a2ead5104d_31 e).1, f check_42a2ead5104d_31.subject) :=
  ⟨recorded_iff check_42a2ead5104d_31 e, outcome_independent check_42a2ead5104d_31 e f⟩
example : tests check_42a2ead5104d_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十七条（节选）　支持在开发区内设立金融服务、保险服务、法律服务、资产评估、信用评级、规划咨询、投资咨询、检验检测、知识产权交易、人力资源服务等服务机构，为开发区的生产经营和创新创业活动提供服务。
地方行动与政策成效分开记录
-/
def check_be749c895b3d_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "在开发区内设立金融服务、保险服务、法律服务、资产评估、信用评级、规划咨询、投资咨询、检验检测、知识产权交易、人力资源服务等服务机构，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_be749c895b3d_47 (e : Evidence) (f : String → Fact) :
    ((review check_be749c895b3d_47 e).1 = .recorded ↔
      check_be749c895b3d_47.verbs ≠ [] ∧ e.scope check_be749c895b3d_47.context = .yes ∧
      e.sameSubject check_be749c895b3d_47.subject = .yes ∧
      ∀ v ∈ check_be749c895b3d_47.verbs, e.measure v check_be749c895b3d_47.subject = .yes) ∧
    review check_be749c895b3d_47 {e with outcome := f} = ((review check_be749c895b3d_47 e).1, f check_be749c895b3d_47.subject) :=
  ⟨recorded_iff check_be749c895b3d_47 e, outcome_independent check_be749c895b3d_47 e f⟩
example : tests check_be749c895b3d_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十二条（节选）　鼓励和支持探索“互联网+志愿服务”“时间银行”志愿服务，支持志愿服务组织利用互联网优化服务，创新服务方式，提高服务效能。
同一事项的两项地方行动记录
-/
def check_36cb7aec25a5_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "探索“互联网+志愿服务”“时间银行”志愿服务，支持志愿服务组织利用互联网优化服务，创新服务方式，提高服务效能"⟩
theorem rule_36cb7aec25a5_42 (e : Evidence) (f : String → Fact) :
    ((review check_36cb7aec25a5_42 e).1 = .recorded ↔
      check_36cb7aec25a5_42.verbs ≠ [] ∧ e.scope check_36cb7aec25a5_42.context = .yes ∧
      e.sameSubject check_36cb7aec25a5_42.subject = .yes ∧
      ∀ v ∈ check_36cb7aec25a5_42.verbs, e.measure v check_36cb7aec25a5_42.subject = .yes) ∧
    review check_36cb7aec25a5_42 {e with outcome := f} = ((review check_36cb7aec25a5_42 e).1, f check_36cb7aec25a5_42.subject) :=
  ⟨recorded_iff check_36cb7aec25a5_42 e, outcome_independent check_36cb7aec25a5_42 e f⟩
example : tests check_36cb7aec25a5_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十九条（节选）　鼓励乘客对干扰公共交通工具正常行驶的违法行为积极进行劝导和报警，及时制止违法行为。
地方行动与政策成效分开记录
-/
def check_641e3d33b94c_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "乘客对干扰公共交通工具正常行驶的违法行为积极进行劝导和报警，及时制止违法行为"⟩
theorem rule_641e3d33b94c_39 (e : Evidence) (f : String → Fact) :
    ((review check_641e3d33b94c_39 e).1 = .recorded ↔
      check_641e3d33b94c_39.verbs ≠ [] ∧ e.scope check_641e3d33b94c_39.context = .yes ∧
      e.sameSubject check_641e3d33b94c_39.subject = .yes ∧
      ∀ v ∈ check_641e3d33b94c_39.verbs, e.measure v check_641e3d33b94c_39.subject = .yes) ∧
    review check_641e3d33b94c_39 {e with outcome := f} = ((review check_641e3d33b94c_39 e).1, f check_641e3d33b94c_39.subject) :=
  ⟨recorded_iff check_641e3d33b94c_39 e, outcome_independent check_641e3d33b94c_39 e f⟩
example : tests check_641e3d33b94c_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十六条（节选）　弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，开展文明家庭创建活动，促进家庭和睦、家教良好、家风淳朴。
地方行动与政策成效分开记录
-/
def check_641e3d33b94c_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，开展文明家庭创建活动，促进家庭和睦、家教良好、家风淳朴"⟩
theorem rule_641e3d33b94c_46 (e : Evidence) (f : String → Fact) :
    ((review check_641e3d33b94c_46 e).1 = .recorded ↔
      check_641e3d33b94c_46.verbs ≠ [] ∧ e.scope check_641e3d33b94c_46.context = .yes ∧
      e.sameSubject check_641e3d33b94c_46.subject = .yes ∧
      ∀ v ∈ check_641e3d33b94c_46.verbs, e.measure v check_641e3d33b94c_46.subject = .yes) ∧
    review check_641e3d33b94c_46 {e with outcome := f} = ((review check_641e3d33b94c_46 e).1, f check_641e3d33b94c_46.subject) :=
  ⟨recorded_iff check_641e3d33b94c_46 e, outcome_independent check_641e3d33b94c_46 e f⟩
example : tests check_641e3d33b94c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十六条（节选）　实行城乡生活垃圾分类管理制度，实现生活垃圾处理的减量化、资源化和无害化。
地方行动与政策成效分开记录
-/
def check_ffdad61ffdf1_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "城乡生活垃圾分类管理制度，实现生活垃圾处理的减量化、资源化和无害化"⟩
theorem rule_ffdad61ffdf1_26 (e : Evidence) (f : String → Fact) :
    ((review check_ffdad61ffdf1_26 e).1 = .recorded ↔
      check_ffdad61ffdf1_26.verbs ≠ [] ∧ e.scope check_ffdad61ffdf1_26.context = .yes ∧
      e.sameSubject check_ffdad61ffdf1_26.subject = .yes ∧
      ∀ v ∈ check_ffdad61ffdf1_26.verbs, e.measure v check_ffdad61ffdf1_26.subject = .yes) ∧
    review check_ffdad61ffdf1_26 {e with outcome := f} = ((review check_ffdad61ffdf1_26 e).1, f check_ffdad61ffdf1_26.subject) :=
  ⟨recorded_iff check_ffdad61ffdf1_26 e, outcome_independent check_ffdad61ffdf1_26 e f⟩
example : tests check_ffdad61ffdf1_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第十三条（节选）　建立健全以生态系统良性循环和环境风险有效防控为重点的生态安全体系，统筹山水林田湖草海湿地综合治理、系统治理、源头治理，实施重要生态系统保护和修复重大工程，提升生态系统质量和多样性、稳定性、持续性，增强生态产品供给能力和生态系统服务功能，筑牢国家南方生态安全屏障。
地方行动与政策成效分开记录
-/
def check_d8d4949f1a9a_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以生态系统良性循环和环境风险有效防控为重点的生态安全体系，统筹山水林田湖草海湿地综合治理、系统治理、源头治理，实施重要生态系统保护和修复重大工程，提升生态系统质量和多样性、稳定性、持续性，增强生态产品供给能力和生态系统服务功能，筑牢国家南方生态安全屏障"⟩
theorem rule_d8d4949f1a9a_13 (e : Evidence) (f : String → Fact) :
    ((review check_d8d4949f1a9a_13 e).1 = .recorded ↔
      check_d8d4949f1a9a_13.verbs ≠ [] ∧ e.scope check_d8d4949f1a9a_13.context = .yes ∧
      e.sameSubject check_d8d4949f1a9a_13.subject = .yes ∧
      ∀ v ∈ check_d8d4949f1a9a_13.verbs, e.measure v check_d8d4949f1a9a_13.subject = .yes) ∧
    review check_d8d4949f1a9a_13 {e with outcome := f} = ((review check_d8d4949f1a9a_13 e).1, f check_d8d4949f1a9a_13.subject) :=
  ⟨recorded_iff check_d8d4949f1a9a_13 e, outcome_independent check_d8d4949f1a9a_13 e f⟩
example : tests check_d8d4949f1a9a_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第二十三条（节选）　建立健全以产业生态化和生态产业化为主体的生态经济体系，优化调整产业结构和能源结构，促进经济社会发展全面绿色转型。
地方行动与政策成效分开记录
-/
def check_d8d4949f1a9a_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以产业生态化和生态产业化为主体的生态经济体系，优化调整产业结构和能源结构，促进经济社会发展全面绿色转型"⟩
theorem rule_d8d4949f1a9a_23 (e : Evidence) (f : String → Fact) :
    ((review check_d8d4949f1a9a_23 e).1 = .recorded ↔
      check_d8d4949f1a9a_23.verbs ≠ [] ∧ e.scope check_d8d4949f1a9a_23.context = .yes ∧
      e.sameSubject check_d8d4949f1a9a_23.subject = .yes ∧
      ∀ v ∈ check_d8d4949f1a9a_23.verbs, e.measure v check_d8d4949f1a9a_23.subject = .yes) ∧
    review check_d8d4949f1a9a_23 {e with outcome := f} = ((review check_d8d4949f1a9a_23 e).1, f check_d8d4949f1a9a_23.subject) :=
  ⟨recorded_iff check_d8d4949f1a9a_23 e, outcome_independent check_d8d4949f1a9a_23 e f⟩
example : tests check_d8d4949f1a9a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第四十一条（节选）　建立健全以生态价值观念为准则的生态文化体系，将生态文化作为公共文化服务体系建设的重要内容，弘扬中华优秀传统生态文化，普及生态文明知识，倡导生态文明行为，提高全民生态文明素养。
地方行动与政策成效分开记录
-/
def check_d8d4949f1a9a_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以生态价值观念为准则的生态文化体系，将生态文化作为公共文化服务体系建设的重要内容，弘扬中华优秀传统生态文化，普及生态文明知识，倡导生态文明行为，提高全民生态文明素养"⟩
theorem rule_d8d4949f1a9a_41 (e : Evidence) (f : String → Fact) :
    ((review check_d8d4949f1a9a_41 e).1 = .recorded ↔
      check_d8d4949f1a9a_41.verbs ≠ [] ∧ e.scope check_d8d4949f1a9a_41.context = .yes ∧
      e.sameSubject check_d8d4949f1a9a_41.subject = .yes ∧
      ∀ v ∈ check_d8d4949f1a9a_41.verbs, e.measure v check_d8d4949f1a9a_41.subject = .yes) ∧
    review check_d8d4949f1a9a_41 {e with outcome := f} = ((review check_d8d4949f1a9a_41 e).1, f check_d8d4949f1a9a_41.subject) :=
  ⟨recorded_iff check_d8d4949f1a9a_41 e, outcome_independent check_d8d4949f1a9a_41 e f⟩
example : tests check_d8d4949f1a9a_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第六条（节选）　鼓励电梯设计、制造、安装、改造、修理、使用管理、维护保养单位投保商业安全责任保险，提高事故赔付能力。
地方行动与政策成效分开记录
-/
def check_aa9480b84d91_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "电梯设计、制造、安装、改造、修理、使用管理、维护保养单位投保商业安全责任保险，提高事故赔付能力"⟩
theorem rule_aa9480b84d91_6 (e : Evidence) (f : String → Fact) :
    ((review check_aa9480b84d91_6 e).1 = .recorded ↔
      check_aa9480b84d91_6.verbs ≠ [] ∧ e.scope check_aa9480b84d91_6.context = .yes ∧
      e.sameSubject check_aa9480b84d91_6.subject = .yes ∧
      ∀ v ∈ check_aa9480b84d91_6.verbs, e.measure v check_aa9480b84d91_6.subject = .yes) ∧
    review check_aa9480b84d91_6 {e with outcome := f} = ((review check_aa9480b84d91_6 e).1, f check_aa9480b84d91_6.subject) :=
  ⟨recorded_iff check_aa9480b84d91_6 e, outcome_independent check_aa9480b84d91_6 e f⟩
example : tests check_aa9480b84d91_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十四条（节选）　支持高等学校建设知识产权学科，开设知识产权专业和课程，成立知识产权研究机构，培养知识产权人才。
地方行动与政策成效分开记录
-/
def check_ce6ed26cd901_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等学校建设知识产权学科，开设知识产权专业和课程，成立知识产权研究机构，培养知识产权人才"⟩
theorem rule_ce6ed26cd901_44 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_44 e).1 = .recorded ↔
      check_ce6ed26cd901_44.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_44.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_44.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_44.verbs, e.measure v check_ce6ed26cd901_44.subject = .yes) ∧
    review check_ce6ed26cd901_44 {e with outcome := f} = ((review check_ce6ed26cd901_44 e).1, f check_ce6ed26cd901_44.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_44 e, outcome_independent check_ce6ed26cd901_44 e f⟩
example : tests check_ce6ed26cd901_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十三条（节选）　鼓励和支持车站、机场、码头、地铁站、宾馆、商场、银行、医院、影剧院、景区、公园、广场等公共场所经营管理单位，利用宣传栏、公益广告、信息橱窗、电子视频等设施和载体开展社会科学普及活动。
同一事项的两项地方行动记录
-/
def check_9bac753f9712_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "车站、机场、码头、地铁站、宾馆、商场、银行、医院、影剧院、景区、公园、广场等公共场所经营管理单位，利用宣传栏、公益广告、信息橱窗、电子视频等设施和载体开展社会科学普及活动"⟩
theorem rule_9bac753f9712_23 (e : Evidence) (f : String → Fact) :
    ((review check_9bac753f9712_23 e).1 = .recorded ↔
      check_9bac753f9712_23.verbs ≠ [] ∧ e.scope check_9bac753f9712_23.context = .yes ∧
      e.sameSubject check_9bac753f9712_23.subject = .yes ∧
      ∀ v ∈ check_9bac753f9712_23.verbs, e.measure v check_9bac753f9712_23.subject = .yes) ∧
    review check_9bac753f9712_23 {e with outcome := f} = ((review check_9bac753f9712_23 e).1, f check_9bac753f9712_23.subject) :=
  ⟨recorded_iff check_9bac753f9712_23 e, outcome_independent check_9bac753f9712_23 e f⟩
example : tests check_9bac753f9712_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十五条（节选）　鼓励加大应用场景开放力度，支持在公共安全、公共交通、医疗健康、文化教育、生态环境、能源综合利用等领域应用新技术、新模式、新产品，提升城乡治理科学化、精细化、智能化水平，发挥科技创新在经济建设、社会发展、文旅教育、生态保护、民生改善等方面的作用。
地方行动与政策成效分开记录
-/
def check_54b7a84fb807_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "加大应用场景开放力度，支持在公共安全、公共交通、医疗健康、文化教育、生态环境、能源综合利用等领域应用新技术、新模式、新产品，提升城乡治理科学化、精细化、智能化水平，发挥科技创新在经济建设、社会发展、文旅教育、生态保护、民生改善等方面的作用"⟩
theorem rule_54b7a84fb807_55 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_55 e).1 = .recorded ↔
      check_54b7a84fb807_55.verbs ≠ [] ∧ e.scope check_54b7a84fb807_55.context = .yes ∧
      e.sameSubject check_54b7a84fb807_55.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_55.verbs, e.measure v check_54b7a84fb807_55.subject = .yes) ∧
    review check_54b7a84fb807_55 {e with outcome := f} = ((review check_54b7a84fb807_55 e).1, f check_54b7a84fb807_55.subject) :=
  ⟨recorded_iff check_54b7a84fb807_55 e, outcome_independent check_54b7a84fb807_55 e f⟩
example : tests check_54b7a84fb807_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十八条（节选）　鼓励县级以上人民政府及其有关部门、社会团体开展跨境跨区域创新合作，支持开展跨行政区域科技攻关、共建科技创新平台、联合开展知识产权保护等工作，打造区域科技创新高地，发挥辐射带动作用，促进区域科学技术资源开放流动，推动区域科学技术创新发展。
地方行动与政策成效分开记录
-/
def check_54b7a84fb807_58 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "县级以上人民政府及其有关部门、社会团体开展跨境跨区域创新合作，支持开展跨行政区域科技攻关、共建科技创新平台、联合开展知识产权保护等工作，打造区域科技创新高地，发挥辐射带动作用，促进区域科学技术资源开放流动，推动区域科学技术创新发展"⟩
theorem rule_54b7a84fb807_58 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_58 e).1 = .recorded ↔
      check_54b7a84fb807_58.verbs ≠ [] ∧ e.scope check_54b7a84fb807_58.context = .yes ∧
      e.sameSubject check_54b7a84fb807_58.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_58.verbs, e.measure v check_54b7a84fb807_58.subject = .yes) ∧
    review check_54b7a84fb807_58 {e with outcome := f} = ((review check_54b7a84fb807_58 e).1, f check_54b7a84fb807_58.subject) :=
  ⟨recorded_iff check_54b7a84fb807_58 e, outcome_independent check_54b7a84fb807_58 e f⟩
example : tests check_54b7a84fb807_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第六条（节选）　加强粮食领域对外交流合作。
地方行动与政策成效分开记录
-/
def check_81ffe1dcd294_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "粮食领域对外交流合作"⟩
theorem rule_81ffe1dcd294_6 (e : Evidence) (f : String → Fact) :
    ((review check_81ffe1dcd294_6 e).1 = .recorded ↔
      check_81ffe1dcd294_6.verbs ≠ [] ∧ e.scope check_81ffe1dcd294_6.context = .yes ∧
      e.sameSubject check_81ffe1dcd294_6.subject = .yes ∧
      ∀ v ∈ check_81ffe1dcd294_6.verbs, e.measure v check_81ffe1dcd294_6.subject = .yes) ∧
    review check_81ffe1dcd294_6 {e with outcome := f} = ((review check_81ffe1dcd294_6 e).1, f check_81ffe1dcd294_6.subject) :=
  ⟨recorded_iff check_81ffe1dcd294_6 e, outcome_independent check_81ffe1dcd294_6 e f⟩
example : tests check_81ffe1dcd294_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十二条（节选）　鼓励和支持具备救护条件的组织和个人依法参与野生动物收容救护工作。
同一事项的两项地方行动记录
-/
def check_f0b12360e673_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "具备救护条件的组织和个人依法参与野生动物收容救护工作"⟩
theorem rule_f0b12360e673_12 (e : Evidence) (f : String → Fact) :
    ((review check_f0b12360e673_12 e).1 = .recorded ↔
      check_f0b12360e673_12.verbs ≠ [] ∧ e.scope check_f0b12360e673_12.context = .yes ∧
      e.sameSubject check_f0b12360e673_12.subject = .yes ∧
      ∀ v ∈ check_f0b12360e673_12.verbs, e.measure v check_f0b12360e673_12.subject = .yes) ∧
    review check_f0b12360e673_12 {e with outcome := f} = ((review check_f0b12360e673_12 e).1, f check_f0b12360e673_12.subject) :=
  ⟨recorded_iff check_f0b12360e673_12 e, outcome_independent check_f0b12360e673_12 e f⟩
example : tests check_f0b12360e673_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第九条（节选）　鼓励和支持高等学校、科研机构和社会团体等开展非物质文化遗产研究工作，培养专门人才，提高非物质文化遗产保护、保存与合理利用的科学水平。
同一事项的两项地方行动记录
-/
def check_f7666d3403b1_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "高等学校、科研机构和社会团体等开展非物质文化遗产研究工作，培养专门人才，提高非物质文化遗产保护、保存与合理利用的科学水平"⟩
theorem rule_f7666d3403b1_9 (e : Evidence) (f : String → Fact) :
    ((review check_f7666d3403b1_9 e).1 = .recorded ↔
      check_f7666d3403b1_9.verbs ≠ [] ∧ e.scope check_f7666d3403b1_9.context = .yes ∧
      e.sameSubject check_f7666d3403b1_9.subject = .yes ∧
      ∀ v ∈ check_f7666d3403b1_9.verbs, e.measure v check_f7666d3403b1_9.subject = .yes) ∧
    review check_f7666d3403b1_9 {e with outcome := f} = ((review check_f7666d3403b1_9 e).1, f check_f7666d3403b1_9.subject) :=
  ⟨recorded_iff check_f7666d3403b1_9 e, outcome_independent check_f7666d3403b1_9 e f⟩
example : tests check_f7666d3403b1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
