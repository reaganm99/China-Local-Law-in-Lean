import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第六条（节选）　加强青少年知识产权普及教育；
地方行动与政策成效分开记录
-/
def check_a0df11f840b3_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "青少年知识产权普及教育"⟩
theorem rule_a0df11f840b3_6 (e : Evidence) (f : String → Fact) :
    ((review check_a0df11f840b3_6 e).1 = .recorded ↔
      check_a0df11f840b3_6.verbs ≠ [] ∧ e.scope check_a0df11f840b3_6.context = .yes ∧
      e.sameSubject check_a0df11f840b3_6.subject = .yes ∧
      ∀ v ∈ check_a0df11f840b3_6.verbs, e.measure v check_a0df11f840b3_6.subject = .yes) ∧
    review check_a0df11f840b3_6 {e with outcome := f} = ((review check_a0df11f840b3_6 e).1, f check_a0df11f840b3_6.subject) :=
  ⟨recorded_iff check_a0df11f840b3_6 e, outcome_independent check_a0df11f840b3_6 e f⟩
example : tests check_a0df11f840b3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第二十二条（节选）　鼓励发展中医药健康旅游服务，依托本行政区域自然资源优势，开发中医药健康旅游产品与路线，建设融中药材种植、中医药健康服务、中医药文化景观旅游、传统健身运动、药膳于一体的国家级、省级中医药健康旅游区（基地、项目）。
地方行动与政策成效分开记录
-/
def check_6d8b49744c72_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展中医药健康旅游服务，依托本行政区域自然资源优势，开发中医药健康旅游产品与路线，建设融中药材种植、中医药健康服务、中医药文化景观旅游、传统健身运动、药膳于一体的国家级、省级中医药健康旅游区（基地、项目）"⟩
theorem rule_6d8b49744c72_22 (e : Evidence) (f : String → Fact) :
    ((review check_6d8b49744c72_22 e).1 = .recorded ↔
      check_6d8b49744c72_22.verbs ≠ [] ∧ e.scope check_6d8b49744c72_22.context = .yes ∧
      e.sameSubject check_6d8b49744c72_22.subject = .yes ∧
      ∀ v ∈ check_6d8b49744c72_22.verbs, e.measure v check_6d8b49744c72_22.subject = .yes) ∧
    review check_6d8b49744c72_22 {e with outcome := f} = ((review check_6d8b49744c72_22 e).1, f check_6d8b49744c72_22.subject) :=
  ⟨recorded_iff check_6d8b49744c72_22 e, outcome_independent check_6d8b49744c72_22 e f⟩
example : tests check_6d8b49744c72_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第四十条（节选）　支持企业开展中药上市后再评价，加大中药大品种二次开发力度，培育具有竞争力的中药品牌。
地方行动与政策成效分开记录
-/
def check_6d8b49744c72_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业开展中药上市后再评价，加大中药大品种二次开发力度，培育具有竞争力的中药品牌"⟩
theorem rule_6d8b49744c72_40 (e : Evidence) (f : String → Fact) :
    ((review check_6d8b49744c72_40 e).1 = .recorded ↔
      check_6d8b49744c72_40.verbs ≠ [] ∧ e.scope check_6d8b49744c72_40.context = .yes ∧
      e.sameSubject check_6d8b49744c72_40.subject = .yes ∧
      ∀ v ∈ check_6d8b49744c72_40.verbs, e.measure v check_6d8b49744c72_40.subject = .yes) ∧
    review check_6d8b49744c72_40 {e with outcome := f} = ((review check_6d8b49744c72_40 e).1, f check_6d8b49744c72_40.subject) :=
  ⟨recorded_iff check_6d8b49744c72_40 e, outcome_independent check_6d8b49744c72_40 e f⟩
example : tests check_6d8b49744c72_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第三十二条（节选）　鼓励中小企业通过丰富和创新产品、项目、服务以及开放开发设计平台、设立用户体验中心等形式，进行项目、产品展示和服务宣传。
地方行动与政策成效分开记录
-/
def check_b953d58365b5_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "中小企业通过丰富和创新产品、项目、服务以及开放开发设计平台、设立用户体验中心等形式，进行项目、产品展示和服务宣传"⟩
theorem rule_b953d58365b5_32 (e : Evidence) (f : String → Fact) :
    ((review check_b953d58365b5_32 e).1 = .recorded ↔
      check_b953d58365b5_32.verbs ≠ [] ∧ e.scope check_b953d58365b5_32.context = .yes ∧
      e.sameSubject check_b953d58365b5_32.subject = .yes ∧
      ∀ v ∈ check_b953d58365b5_32.verbs, e.measure v check_b953d58365b5_32.subject = .yes) ∧
    review check_b953d58365b5_32 {e with outcome := f} = ((review check_b953d58365b5_32 e).1, f check_b953d58365b5_32.subject) :=
  ⟨recorded_iff check_b953d58365b5_32 e, outcome_independent check_b953d58365b5_32 e f⟩
example : tests check_b953d58365b5_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十六条（节选）　完善中小投资者权益保护机制，保障中小投资者的知情权、表决权、收益权和监督权，发挥中小投资者服务机构在持股行权、纠纷调解、支持诉讼等方面的职能作用，提升中小投资者维护合法权益的便利度。
地方行动与政策成效分开记录
-/
def check_abfeea60a4d5_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "中小投资者权益保护机制，保障中小投资者的知情权、表决权、收益权和监督权，发挥中小投资者服务机构在持股行权、纠纷调解、支持诉讼等方面的职能作用，提升中小投资者维护合法权益的便利度"⟩
theorem rule_abfeea60a4d5_16 (e : Evidence) (f : String → Fact) :
    ((review check_abfeea60a4d5_16 e).1 = .recorded ↔
      check_abfeea60a4d5_16.verbs ≠ [] ∧ e.scope check_abfeea60a4d5_16.context = .yes ∧
      e.sameSubject check_abfeea60a4d5_16.subject = .yes ∧
      ∀ v ∈ check_abfeea60a4d5_16.verbs, e.measure v check_abfeea60a4d5_16.subject = .yes) ∧
    review check_abfeea60a4d5_16 {e with outcome := f} = ((review check_abfeea60a4d5_16 e).1, f check_abfeea60a4d5_16.subject) :=
  ⟨recorded_iff check_abfeea60a4d5_16 e, outcome_independent check_abfeea60a4d5_16 e f⟩
example : tests check_abfeea60a4d5_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十二条（节选）　加大反垄断和反不正当竞争的行政执法力度，预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为；
地方行动与政策成效分开记录
-/
def check_abfeea60a4d5_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "反垄断和反不正当竞争的行政执法力度，预防和制止市场经济活动中的垄断行为、不正当竞争行为以及滥用行政权力排除、限制竞争的行为"⟩
theorem rule_abfeea60a4d5_22 (e : Evidence) (f : String → Fact) :
    ((review check_abfeea60a4d5_22 e).1 = .recorded ↔
      check_abfeea60a4d5_22.verbs ≠ [] ∧ e.scope check_abfeea60a4d5_22.context = .yes ∧
      e.sameSubject check_abfeea60a4d5_22.subject = .yes ∧
      ∀ v ∈ check_abfeea60a4d5_22.verbs, e.measure v check_abfeea60a4d5_22.subject = .yes) ∧
    review check_abfeea60a4d5_22 {e with outcome := f} = ((review check_abfeea60a4d5_22 e).1, f check_abfeea60a4d5_22.subject) :=
  ⟨recorded_iff check_abfeea60a4d5_22 e, outcome_independent check_abfeea60a4d5_22 e f⟩
example : tests check_abfeea60a4d5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十七条（节选）　积极引导社会力量加大对科技成果转化的投入。
地方行动与政策成效分开记录
-/
def check_496b06ea21d0_17 : Rule :=
  ⟨"积极", ["引导"], "社会力量加大对科技成果转化的投入"⟩
theorem rule_496b06ea21d0_17 (e : Evidence) (f : String → Fact) :
    ((review check_496b06ea21d0_17 e).1 = .recorded ↔
      check_496b06ea21d0_17.verbs ≠ [] ∧ e.scope check_496b06ea21d0_17.context = .yes ∧
      e.sameSubject check_496b06ea21d0_17.subject = .yes ∧
      ∀ v ∈ check_496b06ea21d0_17.verbs, e.measure v check_496b06ea21d0_17.subject = .yes) ∧
    review check_496b06ea21d0_17 {e with outcome := f} = ((review check_496b06ea21d0_17 e).1, f check_496b06ea21d0_17.subject) :=
  ⟨recorded_iff check_496b06ea21d0_17 e, outcome_independent check_496b06ea21d0_17 e f⟩
example : tests check_496b06ea21d0_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十一条（节选）　建立城乡统一的义务兵家庭优待金制度。
地方行动与政策成效分开记录
-/
def check_4fc0fa2ae057_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "城乡统一的义务兵家庭优待金制度"⟩
theorem rule_4fc0fa2ae057_21 (e : Evidence) (f : String → Fact) :
    ((review check_4fc0fa2ae057_21 e).1 = .recorded ↔
      check_4fc0fa2ae057_21.verbs ≠ [] ∧ e.scope check_4fc0fa2ae057_21.context = .yes ∧
      e.sameSubject check_4fc0fa2ae057_21.subject = .yes ∧
      ∀ v ∈ check_4fc0fa2ae057_21.verbs, e.measure v check_4fc0fa2ae057_21.subject = .yes) ∧
    review check_4fc0fa2ae057_21 {e with outcome := f} = ((review check_4fc0fa2ae057_21 e).1, f check_4fc0fa2ae057_21.subject) :=
  ⟨recorded_iff check_4fc0fa2ae057_21 e, outcome_independent check_4fc0fa2ae057_21 e f⟩
example : tests check_4fc0fa2ae057_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十五条（节选）　鼓励和支持从事选育生产相结合的农作物种子生产经营者建立稳定的农作物种子生产基地。
同一事项的两项地方行动记录
-/
def check_71ae564d8fc3_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "从事选育生产相结合的农作物种子生产经营者建立稳定的农作物种子生产基地"⟩
theorem rule_71ae564d8fc3_25 (e : Evidence) (f : String → Fact) :
    ((review check_71ae564d8fc3_25 e).1 = .recorded ↔
      check_71ae564d8fc3_25.verbs ≠ [] ∧ e.scope check_71ae564d8fc3_25.context = .yes ∧
      e.sameSubject check_71ae564d8fc3_25.subject = .yes ∧
      ∀ v ∈ check_71ae564d8fc3_25.verbs, e.measure v check_71ae564d8fc3_25.subject = .yes) ∧
    review check_71ae564d8fc3_25 {e with outcome := f} = ((review check_71ae564d8fc3_25 e).1, f check_71ae564d8fc3_25.subject) :=
  ⟨recorded_iff check_71ae564d8fc3_25 e, outcome_independent check_71ae564d8fc3_25 e f⟩
example : tests check_71ae564d8fc3_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十七条（节选）　鼓励相关行业协会等社会组织参与对流浪犬、猫的管理。
地方行动与政策成效分开记录
-/
def check_e318118f0e45_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "相关行业协会等社会组织参与对流浪犬、猫的管理"⟩
theorem rule_e318118f0e45_17 (e : Evidence) (f : String → Fact) :
    ((review check_e318118f0e45_17 e).1 = .recorded ↔
      check_e318118f0e45_17.verbs ≠ [] ∧ e.scope check_e318118f0e45_17.context = .yes ∧
      e.sameSubject check_e318118f0e45_17.subject = .yes ∧
      ∀ v ∈ check_e318118f0e45_17.verbs, e.measure v check_e318118f0e45_17.subject = .yes) ∧
    review check_e318118f0e45_17 {e with outcome := f} = ((review check_e318118f0e45_17 e).1, f check_e318118f0e45_17.subject) :=
  ⟨recorded_iff check_e318118f0e45_17 e, outcome_independent check_e318118f0e45_17 e f⟩
example : tests check_e318118f0e45_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第六十条（节选）　鼓励公众、媒体对慈善活动进行监督，对假借慈善名义或者假冒慈善组织骗取财产以及慈善组织、慈善信托的违法违规行为予以曝光。
地方行动与政策成效分开记录
-/
def check_b7594f51f245_60 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公众、媒体对慈善活动进行监督，对假借慈善名义或者假冒慈善组织骗取财产以及慈善组织、慈善信托的违法违规行为予以曝光"⟩
theorem rule_b7594f51f245_60 (e : Evidence) (f : String → Fact) :
    ((review check_b7594f51f245_60 e).1 = .recorded ↔
      check_b7594f51f245_60.verbs ≠ [] ∧ e.scope check_b7594f51f245_60.context = .yes ∧
      e.sameSubject check_b7594f51f245_60.subject = .yes ∧
      ∀ v ∈ check_b7594f51f245_60.verbs, e.measure v check_b7594f51f245_60.subject = .yes) ∧
    review check_b7594f51f245_60 {e with outcome := f} = ((review check_b7594f51f245_60 e).1, f check_b7594f51f245_60.subject) :=
  ⟨recorded_iff check_b7594f51f245_60 e, outcome_independent check_b7594f51f245_60 e f⟩
example : tests check_b7594f51f245_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第三十八条（节选）　实行居民生活用电阶梯价格；
地方行动与政策成效分开记录
-/
def check_c18e0e5a40f5_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "居民生活用电阶梯价格"⟩
theorem rule_c18e0e5a40f5_38 (e : Evidence) (f : String → Fact) :
    ((review check_c18e0e5a40f5_38 e).1 = .recorded ↔
      check_c18e0e5a40f5_38.verbs ≠ [] ∧ e.scope check_c18e0e5a40f5_38.context = .yes ∧
      e.sameSubject check_c18e0e5a40f5_38.subject = .yes ∧
      ∀ v ∈ check_c18e0e5a40f5_38.verbs, e.measure v check_c18e0e5a40f5_38.subject = .yes) ∧
    review check_c18e0e5a40f5_38 {e with outcome := f} = ((review check_c18e0e5a40f5_38 e).1, f check_c18e0e5a40f5_38.subject) :=
  ⟨recorded_iff check_c18e0e5a40f5_38 e, outcome_independent check_c18e0e5a40f5_38 e f⟩
example : tests check_c18e0e5a40f5_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第四条（节选）　建立流域统一管理与区域分级管理相结合的河长制组织体系。
地方行动与政策成效分开记录
-/
def check_87b30ca91a15_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "流域统一管理与区域分级管理相结合的河长制组织体系"⟩
theorem rule_87b30ca91a15_4 (e : Evidence) (f : String → Fact) :
    ((review check_87b30ca91a15_4 e).1 = .recorded ↔
      check_87b30ca91a15_4.verbs ≠ [] ∧ e.scope check_87b30ca91a15_4.context = .yes ∧
      e.sameSubject check_87b30ca91a15_4.subject = .yes ∧
      ∀ v ∈ check_87b30ca91a15_4.verbs, e.measure v check_87b30ca91a15_4.subject = .yes) ∧
    review check_87b30ca91a15_4 {e with outcome := f} = ((review check_87b30ca91a15_4 e).1, f check_87b30ca91a15_4.subject) :=
  ⟨recorded_iff check_87b30ca91a15_4 e, outcome_independent check_87b30ca91a15_4 e f⟩
example : tests check_87b30ca91a15_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第五条（节选）　建立区域分级管理的湖长制组织体系。
地方行动与政策成效分开记录
-/
def check_87b30ca91a15_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "区域分级管理的湖长制组织体系"⟩
theorem rule_87b30ca91a15_5 (e : Evidence) (f : String → Fact) :
    ((review check_87b30ca91a15_5 e).1 = .recorded ↔
      check_87b30ca91a15_5.verbs ≠ [] ∧ e.scope check_87b30ca91a15_5.context = .yes ∧
      e.sameSubject check_87b30ca91a15_5.subject = .yes ∧
      ∀ v ∈ check_87b30ca91a15_5.verbs, e.measure v check_87b30ca91a15_5.subject = .yes) ∧
    review check_87b30ca91a15_5 {e with outcome := f} = ((review check_87b30ca91a15_5 e).1, f check_87b30ca91a15_5.subject) :=
  ⟨recorded_iff check_87b30ca91a15_5 e, outcome_independent check_87b30ca91a15_5 e f⟩
example : tests check_87b30ca91a15_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十八条（节选）　鼓励社会团体、企业事业单位、标准化技术委员会、标准化技术机构、标准化科研机构等依法开展标准研究制定、宣传培训、认证认可、检验检测和信息咨询等服务，推进标准化服务与产业融合发展，营造标准化服务业良好市场环境。
地方行动与政策成效分开记录
-/
def check_21da0d8f9015_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会团体、企业事业单位、标准化技术委员会、标准化技术机构、标准化科研机构等依法开展标准研究制定、宣传培训、认证认可、检验检测和信息咨询等服务，推进标准化服务与产业融合发展，营造标准化服务业良好市场环境"⟩
theorem rule_21da0d8f9015_38 (e : Evidence) (f : String → Fact) :
    ((review check_21da0d8f9015_38 e).1 = .recorded ↔
      check_21da0d8f9015_38.verbs ≠ [] ∧ e.scope check_21da0d8f9015_38.context = .yes ∧
      e.sameSubject check_21da0d8f9015_38.subject = .yes ∧
      ∀ v ∈ check_21da0d8f9015_38.verbs, e.measure v check_21da0d8f9015_38.subject = .yes) ∧
    review check_21da0d8f9015_38 {e with outcome := f} = ((review check_21da0d8f9015_38 e).1, f check_21da0d8f9015_38.subject) :=
  ⟨recorded_iff check_21da0d8f9015_38 e, outcome_independent check_21da0d8f9015_38 e f⟩
example : tests check_21da0d8f9015_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十一条（节选）　鼓励保险公司承保火灾公众责任险。
地方行动与政策成效分开记录
-/
def check_af7a4912421b_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "保险公司承保火灾公众责任险"⟩
theorem rule_af7a4912421b_41 (e : Evidence) (f : String → Fact) :
    ((review check_af7a4912421b_41 e).1 = .recorded ↔
      check_af7a4912421b_41.verbs ≠ [] ∧ e.scope check_af7a4912421b_41.context = .yes ∧
      e.sameSubject check_af7a4912421b_41.subject = .yes ∧
      ∀ v ∈ check_af7a4912421b_41.verbs, e.measure v check_af7a4912421b_41.subject = .yes) ∧
    review check_af7a4912421b_41 {e with outcome := f} = ((review check_af7a4912421b_41 e).1, f check_af7a4912421b_41.subject) :=
  ⟨recorded_iff check_af7a4912421b_41 e, outcome_independent check_af7a4912421b_41 e f⟩
example : tests check_af7a4912421b_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十五条（节选）　建立湖泊保护评价考核制度，将湖泊保护情况纳入生态文明建设评价考核内容。
地方行动与政策成效分开记录
-/
def check_9fd83f97aa05_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "湖泊保护评价考核制度，将湖泊保护情况纳入生态文明建设评价考核内容"⟩
theorem rule_9fd83f97aa05_35 (e : Evidence) (f : String → Fact) :
    ((review check_9fd83f97aa05_35 e).1 = .recorded ↔
      check_9fd83f97aa05_35.verbs ≠ [] ∧ e.scope check_9fd83f97aa05_35.context = .yes ∧
      e.sameSubject check_9fd83f97aa05_35.subject = .yes ∧
      ∀ v ∈ check_9fd83f97aa05_35.verbs, e.measure v check_9fd83f97aa05_35.subject = .yes) ∧
    review check_9fd83f97aa05_35 {e with outcome := f} = ((review check_9fd83f97aa05_35 e).1, f check_9fd83f97aa05_35.subject) :=
  ⟨recorded_iff check_9fd83f97aa05_35 e, outcome_independent check_9fd83f97aa05_35 e f⟩
example : tests check_9fd83f97aa05_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十三条（节选）　鼓励开发利用太阳能、风能、地热、生物质能等清洁能源，鼓励企业采用温室气体排放控制和处置等技术，减少温室气体排放量。
地方行动与政策成效分开记录
-/
def check_d9d8aef24565_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开发利用太阳能、风能、地热、生物质能等清洁能源，鼓励企业采用温室气体排放控制和处置等技术，减少温室气体排放量"⟩
theorem rule_d9d8aef24565_43 (e : Evidence) (f : String → Fact) :
    ((review check_d9d8aef24565_43 e).1 = .recorded ↔
      check_d9d8aef24565_43.verbs ≠ [] ∧ e.scope check_d9d8aef24565_43.context = .yes ∧
      e.sameSubject check_d9d8aef24565_43.subject = .yes ∧
      ∀ v ∈ check_d9d8aef24565_43.verbs, e.measure v check_d9d8aef24565_43.subject = .yes) ∧
    review check_d9d8aef24565_43 {e with outcome := f} = ((review check_d9d8aef24565_43 e).1, f check_d9d8aef24565_43.subject) :=
  ⟨recorded_iff check_d9d8aef24565_43 e, outcome_independent check_d9d8aef24565_43 e f⟩
example : tests check_d9d8aef24565_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第四条（节选）　职工代表大会实行民主集中制。
地方行动与政策成效分开记录
-/
def check_e4717c4274ad_4 : Rule :=
  ⟨"职工代表大会", ["实行"], "民主集中制"⟩
theorem rule_e4717c4274ad_4 (e : Evidence) (f : String → Fact) :
    ((review check_e4717c4274ad_4 e).1 = .recorded ↔
      check_e4717c4274ad_4.verbs ≠ [] ∧ e.scope check_e4717c4274ad_4.context = .yes ∧
      e.sameSubject check_e4717c4274ad_4.subject = .yes ∧
      ∀ v ∈ check_e4717c4274ad_4.verbs, e.measure v check_e4717c4274ad_4.subject = .yes) ∧
    review check_e4717c4274ad_4 {e with outcome := f} = ((review check_e4717c4274ad_4 e).1, f check_e4717c4274ad_4.subject) :=
  ⟨recorded_iff check_e4717c4274ad_4 e, outcome_independent check_e4717c4274ad_4 e f⟩
example : tests check_e4717c4274ad_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十四条（节选）　鼓励采用集装箱、封闭箱式、多轴重型车辆运输，开展多式联运，引导货运经营者建立全程运输一单制服务方式，应用电子运单、网上结算等互联网服务模式。
地方行动与政策成效分开记录
-/
def check_27675f8628bd_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "采用集装箱、封闭箱式、多轴重型车辆运输，开展多式联运，引导货运经营者建立全程运输一单制服务方式，应用电子运单、网上结算等互联网服务模式"⟩
theorem rule_27675f8628bd_34 (e : Evidence) (f : String → Fact) :
    ((review check_27675f8628bd_34 e).1 = .recorded ↔
      check_27675f8628bd_34.verbs ≠ [] ∧ e.scope check_27675f8628bd_34.context = .yes ∧
      e.sameSubject check_27675f8628bd_34.subject = .yes ∧
      ∀ v ∈ check_27675f8628bd_34.verbs, e.measure v check_27675f8628bd_34.subject = .yes) ∧
    review check_27675f8628bd_34 {e with outcome := f} = ((review check_27675f8628bd_34 e).1, f check_27675f8628bd_34.subject) :=
  ⟨recorded_iff check_27675f8628bd_34 e, outcome_independent check_27675f8628bd_34 e f⟩
example : tests check_27675f8628bd_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
