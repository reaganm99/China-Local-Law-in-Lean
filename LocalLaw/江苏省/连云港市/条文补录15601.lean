import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第八条（节选）　持续推进高水平对外开放，支持企业发展对外贸易，高质量建设“一带一路”强支点，加强与国外城市、国际知名企业合作交流，促进市场要素便捷流动。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_8 : Rule :=
  ⟨"持续", ["推进"], "高水平对外开放，支持企业发展对外贸易，高质量建设“一带一路”强支点，加强与国外城市、国际知名企业合作交流，促进市场要素便捷流动"⟩
theorem rule_ee3cb8939a94_8 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_8 e).1 = .recorded ↔
      check_ee3cb8939a94_8.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_8.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_8.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_8.verbs, e.measure v check_ee3cb8939a94_8.subject = .yes) ∧
    review check_ee3cb8939a94_8 {e with outcome := f} = ((review check_ee3cb8939a94_8 e).1, f check_ee3cb8939a94_8.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_8 e, outcome_independent check_ee3cb8939a94_8 e f⟩
example : tests check_ee3cb8939a94_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第九条（节选）　优化民营经济发展环境，依法保护民营企业产权和企业家合法权益，推动各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护，促进民营经济做大做优做强。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "民营经济发展环境，依法保护民营企业产权和企业家合法权益，推动各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护，促进民营经济做大做优做强"⟩
theorem rule_ee3cb8939a94_9 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_9 e).1 = .recorded ↔
      check_ee3cb8939a94_9.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_9.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_9.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_9.verbs, e.measure v check_ee3cb8939a94_9.subject = .yes) ∧
    review check_ee3cb8939a94_9 {e with outcome := f} = ((review check_ee3cb8939a94_9 e).1, f check_ee3cb8939a94_9.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_9 e, outcome_independent check_ee3cb8939a94_9 e f⟩
example : tests check_ee3cb8939a94_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十条（节选）　加快海洋经济发展，建设“蓝色粮仓”，支持海洋科技创新成果落地转化，推进深远海养殖、海洋休闲渔业、渔港经济区、远洋捕捞、海洋文创旅游等项目建设。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "海洋经济发展，建设“蓝色粮仓”，支持海洋科技创新成果落地转化，推进深远海养殖、海洋休闲渔业、渔港经济区、远洋捕捞、海洋文创旅游等项目建设"⟩
theorem rule_ee3cb8939a94_10 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_10 e).1 = .recorded ↔
      check_ee3cb8939a94_10.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_10.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_10.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_10.verbs, e.measure v check_ee3cb8939a94_10.subject = .yes) ∧
    review check_ee3cb8939a94_10 {e with outcome := f} = ((review check_ee3cb8939a94_10 e).1, f check_ee3cb8939a94_10.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_10 e, outcome_independent check_ee3cb8939a94_10 e f⟩
example : tests check_ee3cb8939a94_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十五条（节选）　完善市场主体注销机制，依托省企业注销网上一体化平台，集中受理各类注销业务申请，实施分类处置、同步办理、一次办结。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "市场主体注销机制，依托省企业注销网上一体化平台，集中受理各类注销业务申请，实施分类处置、同步办理、一次办结"⟩
theorem rule_ee3cb8939a94_25 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_25 e).1 = .recorded ↔
      check_ee3cb8939a94_25.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_25.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_25.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_25.verbs, e.measure v check_ee3cb8939a94_25.subject = .yes) ∧
    review check_ee3cb8939a94_25 {e with outcome := f} = ((review check_ee3cb8939a94_25 e).1, f check_ee3cb8939a94_25.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_25 e, outcome_independent check_ee3cb8939a94_25 e f⟩
example : tests check_ee3cb8939a94_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十六条（节选）　支持运用互联网、大数据、区块链、人工智能等现代信息技术，以数字赋能为牵引，建设数字政府，发展智慧生活场景，创新行政管理和服务方式，构建开放、公平、安全的数字营商环境。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "运用互联网、大数据、区块链、人工智能等现代信息技术，以数字赋能为牵引，建设数字政府，发展智慧生活场景，创新行政管理和服务方式，构建开放、公平、安全的数字营商环境"⟩
theorem rule_ee3cb8939a94_26 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_26 e).1 = .recorded ↔
      check_ee3cb8939a94_26.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_26.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_26.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_26.verbs, e.measure v check_ee3cb8939a94_26.subject = .yes) ∧
    review check_ee3cb8939a94_26 {e with outcome := f} = ((review check_ee3cb8939a94_26 e).1, f check_ee3cb8939a94_26.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_26 e, outcome_independent check_ee3cb8939a94_26 e f⟩
example : tests check_ee3cb8939a94_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十条（节选）　着力推行柔性监管、智慧监管，研究制定针对新经济以及新产业、新业态的包容审慎监管制度。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_40 : Rule :=
  ⟨"着力", ["推行"], "柔性监管、智慧监管，研究制定针对新经济以及新产业、新业态的包容审慎监管制度"⟩
theorem rule_ee3cb8939a94_40 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_40 e).1 = .recorded ↔
      check_ee3cb8939a94_40.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_40.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_40.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_40.verbs, e.measure v check_ee3cb8939a94_40.subject = .yes) ∧
    review check_ee3cb8939a94_40 {e with outcome := f} = ((review check_ee3cb8939a94_40 e).1, f check_ee3cb8939a94_40.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_40 e, outcome_independent check_ee3cb8939a94_40 e f⟩
example : tests check_ee3cb8939a94_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十条（节选）　建立营商环境投诉举报和查处反馈制度，依托政务服务热线，建立营商环境投诉举报专席。
地方行动与政策成效分开记录
-/
def check_ee3cb8939a94_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "营商环境投诉举报和查处反馈制度，依托政务服务热线，建立营商环境投诉举报专席"⟩
theorem rule_ee3cb8939a94_50 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_50 e).1 = .recorded ↔
      check_ee3cb8939a94_50.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_50.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_50.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_50.verbs, e.measure v check_ee3cb8939a94_50.subject = .yes) ∧
    review check_ee3cb8939a94_50 {e with outcome := f} = ((review check_ee3cb8939a94_50 e).1, f check_ee3cb8939a94_50.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_50 e, outcome_independent check_ee3cb8939a94_50 e f⟩
example : tests check_ee3cb8939a94_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第九条（节选）　支持相关行业协会、动物保护组织等社会组织，在专业机构指导下，协助和参与制定养犬相关行业规范，开展养犬宣传、犬只收留等养犬活动。
地方行动与政策成效分开记录
-/
def check_16c8fa65eeb1_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "相关行业协会、动物保护组织等社会组织，在专业机构指导下，协助和参与制定养犬相关行业规范，开展养犬宣传、犬只收留等养犬活动"⟩
theorem rule_16c8fa65eeb1_9 (e : Evidence) (f : String → Fact) :
    ((review check_16c8fa65eeb1_9 e).1 = .recorded ↔
      check_16c8fa65eeb1_9.verbs ≠ [] ∧ e.scope check_16c8fa65eeb1_9.context = .yes ∧
      e.sameSubject check_16c8fa65eeb1_9.subject = .yes ∧
      ∀ v ∈ check_16c8fa65eeb1_9.verbs, e.measure v check_16c8fa65eeb1_9.subject = .yes) ∧
    review check_16c8fa65eeb1_9 {e with outcome := f} = ((review check_16c8fa65eeb1_9 e).1, f check_16c8fa65eeb1_9.subject) :=
  ⟨recorded_iff check_16c8fa65eeb1_9 e, outcome_independent check_16c8fa65eeb1_9 e f⟩
example : tests check_16c8fa65eeb1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十六条（节选）　推动河长制与湾长制的有效衔接，在入海河流、入海河口、滨海湿地和海堤迎海侧建立陆海统筹的生态保护和污染防治联防联控机制，对入海河流水质达标情况、直排海污染源排放口达标排放情况进行监督检查，促进海洋环境保护与流域污染防治的协同治理。
地方行动与政策成效分开记录
-/
def check_57a5cf561ff8_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "河长制与湾长制的有效衔接，在入海河流、入海河口、滨海湿地和海堤迎海侧建立陆海统筹的生态保护和污染防治联防联控机制，对入海河流水质达标情况、直排海污染源排放口达标排放情况进行监督检查，促进海洋环境保护与流域污染防治的协同治理"⟩
theorem rule_57a5cf561ff8_26 (e : Evidence) (f : String → Fact) :
    ((review check_57a5cf561ff8_26 e).1 = .recorded ↔
      check_57a5cf561ff8_26.verbs ≠ [] ∧ e.scope check_57a5cf561ff8_26.context = .yes ∧
      e.sameSubject check_57a5cf561ff8_26.subject = .yes ∧
      ∀ v ∈ check_57a5cf561ff8_26.verbs, e.measure v check_57a5cf561ff8_26.subject = .yes) ∧
    review check_57a5cf561ff8_26 {e with outcome := f} = ((review check_57a5cf561ff8_26 e).1, f check_57a5cf561ff8_26.subject) :=
  ⟨recorded_iff check_57a5cf561ff8_26 e, outcome_independent check_57a5cf561ff8_26 e f⟩
example : tests check_57a5cf561ff8_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十七条（节选）　推动建设与石化产业基地相适应的临港产业，集约发展高附加值、低环境负荷的石化新材料、清洁能源以及石化产业专用的海洋装备等高新技术产业。
地方行动与政策成效分开记录
-/
def check_b1fcfe8310a3_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建设与石化产业基地相适应的临港产业，集约发展高附加值、低环境负荷的石化新材料、清洁能源以及石化产业专用的海洋装备等高新技术产业"⟩
theorem rule_b1fcfe8310a3_17 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_17 e).1 = .recorded ↔
      check_b1fcfe8310a3_17.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_17.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_17.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_17.verbs, e.measure v check_b1fcfe8310a3_17.subject = .yes) ∧
    review check_b1fcfe8310a3_17 {e with outcome := f} = ((review check_b1fcfe8310a3_17 e).1, f check_b1fcfe8310a3_17.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_17 e, outcome_independent check_b1fcfe8310a3_17 e f⟩
example : tests check_b1fcfe8310a3_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十八条（节选）　推动设立油气化工品交易中心，开展油气、化工品等大宗商品现货交易，发展大宗商品交割、仓储、保税业务，推进大宗商品跨境贸易人民币结算便利化。
地方行动与政策成效分开记录
-/
def check_b1fcfe8310a3_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "设立油气化工品交易中心，开展油气、化工品等大宗商品现货交易，发展大宗商品交割、仓储、保税业务，推进大宗商品跨境贸易人民币结算便利化"⟩
theorem rule_b1fcfe8310a3_18 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_18 e).1 = .recorded ↔
      check_b1fcfe8310a3_18.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_18.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_18.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_18.verbs, e.measure v check_b1fcfe8310a3_18.subject = .yes) ∧
    review check_b1fcfe8310a3_18 {e with outcome := f} = ((review check_b1fcfe8310a3_18 e).1, f check_b1fcfe8310a3_18.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_18 e, outcome_independent check_b1fcfe8310a3_18 e f⟩
example : tests check_b1fcfe8310a3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十一条（节选）　建立健全石化产业基地全过程安全管控，完善石化基地指挥调度、运行管理和应急响应机制。
地方行动与政策成效分开记录
-/
def check_b1fcfe8310a3_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "石化产业基地全过程安全管控，完善石化基地指挥调度、运行管理和应急响应机制"⟩
theorem rule_b1fcfe8310a3_21 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_21 e).1 = .recorded ↔
      check_b1fcfe8310a3_21.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_21.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_21.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_21.verbs, e.measure v check_b1fcfe8310a3_21.subject = .yes) ∧
    review check_b1fcfe8310a3_21 {e with outcome := f} = ((review check_b1fcfe8310a3_21 e).1, f check_b1fcfe8310a3_21.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_21 e, outcome_independent check_b1fcfe8310a3_21 e f⟩
example : tests check_b1fcfe8310a3_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十九条（节选）　鼓励和支持石化产业基地开发利用清洁能源，开展绿色低碳循环技术创新，推进清洁能源、绿色能源替代工作，持续提升“零碳”清洁能源在石化产业基地能源体系中占比，推动石化产业基地全产业链节能、降耗、减排工作。
同一事项的两项地方行动记录
-/
def check_b1fcfe8310a3_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "石化产业基地开发利用清洁能源，开展绿色低碳循环技术创新，推进清洁能源、绿色能源替代工作，持续提升“零碳”清洁能源在石化产业基地能源体系中占比，推动石化产业基地全产业链节能、降耗、减排工作"⟩
theorem rule_b1fcfe8310a3_29 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_29 e).1 = .recorded ↔
      check_b1fcfe8310a3_29.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_29.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_29.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_29.verbs, e.measure v check_b1fcfe8310a3_29.subject = .yes) ∧
    review check_b1fcfe8310a3_29 {e with outcome := f} = ((review check_b1fcfe8310a3_29 e).1, f check_b1fcfe8310a3_29.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_29 e, outcome_independent check_b1fcfe8310a3_29 e f⟩
example : tests check_b1fcfe8310a3_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十八条（节选）　加大以信息技术为核心的新型基础设施投入，建立健全集政策信息发布、产业动态分析、监管信息公开等功能于一体的公共服务平台，促进信息的归集、交换和共享。
地方行动与政策成效分开记录
-/
def check_b1fcfe8310a3_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "以信息技术为核心的新型基础设施投入，建立健全集政策信息发布、产业动态分析、监管信息公开等功能于一体的公共服务平台，促进信息的归集、交换和共享"⟩
theorem rule_b1fcfe8310a3_38 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_38 e).1 = .recorded ↔
      check_b1fcfe8310a3_38.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_38.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_38.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_38.verbs, e.measure v check_b1fcfe8310a3_38.subject = .yes) ∧
    review check_b1fcfe8310a3_38 {e with outcome := f} = ((review check_b1fcfe8310a3_38 e).1, f check_b1fcfe8310a3_38.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_38 e, outcome_independent check_b1fcfe8310a3_38 e f⟩
example : tests check_b1fcfe8310a3_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
