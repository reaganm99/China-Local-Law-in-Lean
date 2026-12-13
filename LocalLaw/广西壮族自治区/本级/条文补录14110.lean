import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十二条（节选）　支持产业园区使用财政资金引导设立产业投资基金、创业风险投资基金、城市建设发展基金、国际产能合作基金和科技创新基金等股权投资基金，以股权投资等方式扶持产业项目及公共配套设施建设。
工作措施与目标分列核对
-/
def check_d28d182bb973_32 : Rule :=
  ⟨"", ["支持"], "产业园区使用财政资金引导设立产业投资基金、创业风险投资基金、城市建设发展基金、国际产能合作基金和科技创新基金等股权投资基金，以股权投资等方式扶持产业项目及公共配套设施建设"⟩
theorem rule_d28d182bb973_32 (e : Evidence) (f : String → Fact) :
    ((review check_d28d182bb973_32 e).1 = .recorded ↔
      check_d28d182bb973_32.verbs ≠ [] ∧ e.scope check_d28d182bb973_32.context = .yes ∧
      e.sameSubject check_d28d182bb973_32.subject = .yes ∧
      ∀ v ∈ check_d28d182bb973_32.verbs, e.measure v check_d28d182bb973_32.subject = .yes) ∧
    review check_d28d182bb973_32 {e with outcome := f} = ((review check_d28d182bb973_32 e).1, f check_d28d182bb973_32.subject) :=
  ⟨recorded_iff check_d28d182bb973_32 e, outcome_independent check_d28d182bb973_32 e f⟩
example : tests check_d28d182bb973_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第四十六条（节选）　支持和引导产业园区的人员参与社区事务管理，保障其知情权、参与权、表达权和监督权，探索产业园区的人员有序参与社会建设的机制和途径。
两项措施逐项核对
-/
def check_d28d182bb973_46 : Rule :=
  ⟨"", ["支持", "引导"], "产业园区的人员参与社区事务管理，保障其知情权、参与权、表达权和监督权，探索产业园区的人员有序参与社会建设的机制和途径"⟩
theorem rule_d28d182bb973_46 (e : Evidence) (f : String → Fact) :
    ((review check_d28d182bb973_46 e).1 = .recorded ↔
      check_d28d182bb973_46.verbs ≠ [] ∧ e.scope check_d28d182bb973_46.context = .yes ∧
      e.sameSubject check_d28d182bb973_46.subject = .yes ∧
      ∀ v ∈ check_d28d182bb973_46.verbs, e.measure v check_d28d182bb973_46.subject = .yes) ∧
    review check_d28d182bb973_46 {e with outcome := f} = ((review check_d28d182bb973_46 e).1, f check_d28d182bb973_46.subject) :=
  ⟨recorded_iff check_d28d182bb973_46 e, outcome_independent check_d28d182bb973_46 e f⟩
example : tests check_d28d182bb973_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十一条（节选）　鼓励产业园区培育和发展专业化、国际化的律师、公证等法律服务机构，为产业园区提供优质、高效的国际化法律服务。
工作措施与目标分列核对
-/
def check_d28d182bb973_51 : Rule :=
  ⟨"", ["鼓励"], "产业园区培育和发展专业化、国际化的律师、公证等法律服务机构，为产业园区提供优质、高效的国际化法律服务"⟩
theorem rule_d28d182bb973_51 (e : Evidence) (f : String → Fact) :
    ((review check_d28d182bb973_51 e).1 = .recorded ↔
      check_d28d182bb973_51.verbs ≠ [] ∧ e.scope check_d28d182bb973_51.context = .yes ∧
      e.sameSubject check_d28d182bb973_51.subject = .yes ∧
      ∀ v ∈ check_d28d182bb973_51.verbs, e.measure v check_d28d182bb973_51.subject = .yes) ∧
    review check_d28d182bb973_51 {e with outcome := f} = ((review check_d28d182bb973_51 e).1, f check_d28d182bb973_51.subject) :=
  ⟨recorded_iff check_d28d182bb973_51 e, outcome_independent check_d28d182bb973_51 e f⟩
example : tests check_d28d182bb973_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第二十二条（节选）　支持北部湾经济区建设创新创业特区，聚集高水平创新创业资源，构建完善的创新创业体系，推动大众创业、万众创新。
工作措施与目标分列核对
-/
def check_2448ebc1a6ee_22 : Rule :=
  ⟨"", ["支持"], "北部湾经济区建设创新创业特区，聚集高水平创新创业资源，构建完善的创新创业体系，推动大众创业、万众创新"⟩
theorem rule_2448ebc1a6ee_22 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_22 e).1 = .recorded ↔
      check_2448ebc1a6ee_22.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_22.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_22.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_22.verbs, e.measure v check_2448ebc1a6ee_22.subject = .yes) ∧
    review check_2448ebc1a6ee_22 {e with outcome := f} = ((review check_2448ebc1a6ee_22 e).1, f check_2448ebc1a6ee_22.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_22 e, outcome_independent check_2448ebc1a6ee_22 e f⟩
example : tests check_2448ebc1a6ee_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十条（节选）　鼓励北部湾经济区物流企业加强信息系统建设，实现数据互联互通和开放共享。
工作措施与目标分列核对
-/
def check_2448ebc1a6ee_30 : Rule :=
  ⟨"", ["鼓励"], "北部湾经济区物流企业加强信息系统建设，实现数据互联互通和开放共享"⟩
theorem rule_2448ebc1a6ee_30 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_30 e).1 = .recorded ↔
      check_2448ebc1a6ee_30.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_30.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_30.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_30.verbs, e.measure v check_2448ebc1a6ee_30.subject = .yes) ∧
    review check_2448ebc1a6ee_30 {e with outcome := f} = ((review check_2448ebc1a6ee_30 e).1, f check_2448ebc1a6ee_30.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_30 e, outcome_independent check_2448ebc1a6ee_30 e f⟩
example : tests check_2448ebc1a6ee_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十一条（节选）　支持北部湾经济区在坚持节约集约用地、严格保护耕地的原则下，创新土地利用方式和土地资产资本运作机制，实行差别化土地供应模式。
工作措施与目标分列核对
-/
def check_2448ebc1a6ee_31 : Rule :=
  ⟨"", ["支持"], "北部湾经济区在坚持节约集约用地、严格保护耕地的原则下，创新土地利用方式和土地资产资本运作机制，实行差别化土地供应模式"⟩
theorem rule_2448ebc1a6ee_31 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_31 e).1 = .recorded ↔
      check_2448ebc1a6ee_31.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_31.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_31.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_31.verbs, e.measure v check_2448ebc1a6ee_31.subject = .yes) ∧
    review check_2448ebc1a6ee_31 {e with outcome := f} = ((review check_2448ebc1a6ee_31 e).1, f check_2448ebc1a6ee_31.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_31 e, outcome_independent check_2448ebc1a6ee_31 e f⟩
example : tests check_2448ebc1a6ee_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十二条（节选）　自治区建立健全海洋生态环境保护和补偿修复制度。
工作措施与目标分列核对
-/
def check_2448ebc1a6ee_32 : Rule :=
  ⟨"自治区", ["建立"], "健全海洋生态环境保护和补偿修复制度"⟩
theorem rule_2448ebc1a6ee_32 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_32 e).1 = .recorded ↔
      check_2448ebc1a6ee_32.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_32.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_32.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_32.verbs, e.measure v check_2448ebc1a6ee_32.subject = .yes) ∧
    review check_2448ebc1a6ee_32 {e with outcome := f} = ((review check_2448ebc1a6ee_32 e).1, f check_2448ebc1a6ee_32.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_32 e, outcome_independent check_2448ebc1a6ee_32 e f⟩
example : tests check_2448ebc1a6ee_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十五条（节选）　自治区建立北海、钦州、防城港经济社会发展、国土空间、重大专项规划等一体化统筹机制，协调重大产业布局和重大项目引进。
工作措施与目标分列核对
-/
def check_2448ebc1a6ee_35 : Rule :=
  ⟨"自治区", ["建立"], "北海、钦州、防城港经济社会发展、国土空间、重大专项规划等一体化统筹机制，协调重大产业布局和重大项目引进"⟩
theorem rule_2448ebc1a6ee_35 (e : Evidence) (f : String → Fact) :
    ((review check_2448ebc1a6ee_35 e).1 = .recorded ↔
      check_2448ebc1a6ee_35.verbs ≠ [] ∧ e.scope check_2448ebc1a6ee_35.context = .yes ∧
      e.sameSubject check_2448ebc1a6ee_35.subject = .yes ∧
      ∀ v ∈ check_2448ebc1a6ee_35.verbs, e.measure v check_2448ebc1a6ee_35.subject = .yes) ∧
    review check_2448ebc1a6ee_35 {e with outcome := f} = ((review check_2448ebc1a6ee_35 e).1, f check_2448ebc1a6ee_35.subject) :=
  ⟨recorded_iff check_2448ebc1a6ee_35 e, outcome_independent check_2448ebc1a6ee_35 e f⟩
example : tests check_2448ebc1a6ee_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第六条（节选）　支持企业、科研机构、高等院校建设专业专利数据库。
工作措施与目标分列核对
-/
def check_eff5ff5e8164_6 : Rule :=
  ⟨"", ["支持"], "企业、科研机构、高等院校建设专业专利数据库"⟩
theorem rule_eff5ff5e8164_6 (e : Evidence) (f : String → Fact) :
    ((review check_eff5ff5e8164_6 e).1 = .recorded ↔
      check_eff5ff5e8164_6.verbs ≠ [] ∧ e.scope check_eff5ff5e8164_6.context = .yes ∧
      e.sameSubject check_eff5ff5e8164_6.subject = .yes ∧
      ∀ v ∈ check_eff5ff5e8164_6.verbs, e.measure v check_eff5ff5e8164_6.subject = .yes) ∧
    review check_eff5ff5e8164_6 {e with outcome := f} = ((review check_eff5ff5e8164_6 e).1, f check_eff5ff5e8164_6.subject) :=
  ⟨recorded_iff check_eff5ff5e8164_6 e, outcome_independent check_eff5ff5e8164_6 e f⟩
example : tests check_eff5ff5e8164_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十四条（节选）　鼓励专利权人依法实施其专利。
工作措施与目标分列核对
-/
def check_eff5ff5e8164_14 : Rule :=
  ⟨"", ["鼓励"], "专利权人依法实施其专利"⟩
theorem rule_eff5ff5e8164_14 (e : Evidence) (f : String → Fact) :
    ((review check_eff5ff5e8164_14 e).1 = .recorded ↔
      check_eff5ff5e8164_14.verbs ≠ [] ∧ e.scope check_eff5ff5e8164_14.context = .yes ∧
      e.sameSubject check_eff5ff5e8164_14.subject = .yes ∧
      ∀ v ∈ check_eff5ff5e8164_14.verbs, e.measure v check_eff5ff5e8164_14.subject = .yes) ∧
    review check_eff5ff5e8164_14 {e with outcome := f} = ((review check_eff5ff5e8164_14 e).1, f check_eff5ff5e8164_14.subject) :=
  ⟨recorded_iff check_eff5ff5e8164_14 e, outcome_independent check_eff5ff5e8164_14 e f⟩
example : tests check_eff5ff5e8164_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十七条（节选）　自治区支持设立专利技术交易市场，规范专利交易行为，推进专利技术交易服务，促进专利技术商品化和产业化。
工作措施与目标分列核对
-/
def check_eff5ff5e8164_17 : Rule :=
  ⟨"自治区", ["支持"], "设立专利技术交易市场，规范专利交易行为，推进专利技术交易服务，促进专利技术商品化和产业化"⟩
theorem rule_eff5ff5e8164_17 (e : Evidence) (f : String → Fact) :
    ((review check_eff5ff5e8164_17 e).1 = .recorded ↔
      check_eff5ff5e8164_17.verbs ≠ [] ∧ e.scope check_eff5ff5e8164_17.context = .yes ∧
      e.sameSubject check_eff5ff5e8164_17.subject = .yes ∧
      ∀ v ∈ check_eff5ff5e8164_17.verbs, e.measure v check_eff5ff5e8164_17.subject = .yes) ∧
    review check_eff5ff5e8164_17 {e with outcome := f} = ((review check_eff5ff5e8164_17 e).1, f check_eff5ff5e8164_17.subject) :=
  ⟨recorded_iff check_eff5ff5e8164_17 e, outcome_independent check_eff5ff5e8164_17 e f⟩
example : tests check_eff5ff5e8164_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第九条（节选）　鼓励和支持个体工商户积极参与社会公益活动。
两项措施逐项核对
-/
def check_7dfbe8463b86_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "个体工商户积极参与社会公益活动"⟩
theorem rule_7dfbe8463b86_9 (e : Evidence) (f : String → Fact) :
    ((review check_7dfbe8463b86_9 e).1 = .recorded ↔
      check_7dfbe8463b86_9.verbs ≠ [] ∧ e.scope check_7dfbe8463b86_9.context = .yes ∧
      e.sameSubject check_7dfbe8463b86_9.subject = .yes ∧
      ∀ v ∈ check_7dfbe8463b86_9.verbs, e.measure v check_7dfbe8463b86_9.subject = .yes) ∧
    review check_7dfbe8463b86_9 {e with outcome := f} = ((review check_7dfbe8463b86_9 e).1, f check_7dfbe8463b86_9.subject) :=
  ⟨recorded_iff check_7dfbe8463b86_9 e, outcome_independent check_7dfbe8463b86_9 e f⟩
example : tests check_7dfbe8463b86_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十九条（节选）　鼓励和支持金融机构为中小企业提供以应收账款、知识产权、特许经营收益权、股权、碳排放权、排污权、租赁权、产品订单、存货、机器设备等为担保品的担保融资，并推动相关担保财产的评估作价机制建设。
两项措施逐项核对
-/
def check_1d5c2d7c2c8b_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融机构为中小企业提供以应收账款、知识产权、特许经营收益权、股权、碳排放权、排污权、租赁权、产品订单、存货、机器设备等为担保品的担保融资，并推动相关担保财产的评估作价机制建设"⟩
theorem rule_1d5c2d7c2c8b_19 (e : Evidence) (f : String → Fact) :
    ((review check_1d5c2d7c2c8b_19 e).1 = .recorded ↔
      check_1d5c2d7c2c8b_19.verbs ≠ [] ∧ e.scope check_1d5c2d7c2c8b_19.context = .yes ∧
      e.sameSubject check_1d5c2d7c2c8b_19.subject = .yes ∧
      ∀ v ∈ check_1d5c2d7c2c8b_19.verbs, e.measure v check_1d5c2d7c2c8b_19.subject = .yes) ∧
    review check_1d5c2d7c2c8b_19 {e with outcome := f} = ((review check_1d5c2d7c2c8b_19 e).1, f check_1d5c2d7c2c8b_19.subject) :=
  ⟨recorded_iff check_1d5c2d7c2c8b_19 e, outcome_independent check_1d5c2d7c2c8b_19 e f⟩
example : tests check_1d5c2d7c2c8b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十五条（节选）　鼓励设区的市、县（市、区）人民政府结合实际出台闲置、荒芜耕地复耕扶持政策，统筹用好相关资金支持闲置、荒芜耕地恢复生产。
工作措施与目标分列核对
-/
def check_0abd633ae6c7_15 : Rule :=
  ⟨"", ["鼓励"], "设区的市、县（市、区）人民政府结合实际出台闲置、荒芜耕地复耕扶持政策，统筹用好相关资金支持闲置、荒芜耕地恢复生产"⟩
theorem rule_0abd633ae6c7_15 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_15 e).1 = .recorded ↔
      check_0abd633ae6c7_15.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_15.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_15.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_15.verbs, e.measure v check_0abd633ae6c7_15.subject = .yes) ∧
    review check_0abd633ae6c7_15 {e with outcome := f} = ((review check_0abd633ae6c7_15 e).1, f check_0abd633ae6c7_15.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_15 e, outcome_independent check_0abd633ae6c7_15 e f⟩
example : tests check_0abd633ae6c7_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第十六条（节选）　鼓励高等院校、科研机构、相关企业和个人加强技术攻关和种业科技成果转化，培育具有自主知识产权的优良品种并加强推广。
工作措施与目标分列核对
-/
def check_0abd633ae6c7_16 : Rule :=
  ⟨"", ["鼓励"], "高等院校、科研机构、相关企业和个人加强技术攻关和种业科技成果转化，培育具有自主知识产权的优良品种并加强推广"⟩
theorem rule_0abd633ae6c7_16 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_16 e).1 = .recorded ↔
      check_0abd633ae6c7_16.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_16.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_16.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_16.verbs, e.measure v check_0abd633ae6c7_16.subject = .yes) ∧
    review check_0abd633ae6c7_16 {e with outcome := f} = ((review check_0abd633ae6c7_16 e).1, f check_0abd633ae6c7_16.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_16 e, outcome_independent check_0abd633ae6c7_16 e f⟩
example : tests check_0abd633ae6c7_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十六条（节选）　支持技工院校、农民专业合作社、专业技术协会、龙头企业等主体积极参与或者承担培训工作。
工作措施与目标分列核对
-/
def check_0abd633ae6c7_36 : Rule :=
  ⟨"", ["支持"], "技工院校、农民专业合作社、专业技术协会、龙头企业等主体积极参与或者承担培训工作"⟩
theorem rule_0abd633ae6c7_36 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_36 e).1 = .recorded ↔
      check_0abd633ae6c7_36.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_36.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_36.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_36.verbs, e.measure v check_0abd633ae6c7_36.subject = .yes) ∧
    review check_0abd633ae6c7_36 {e with outcome := f} = ((review check_0abd633ae6c7_36 e).1, f check_0abd633ae6c7_36.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_36 e, outcome_independent check_0abd633ae6c7_36 e f⟩
example : tests check_0abd633ae6c7_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十二条（节选）　鼓励人力资源服务机构加强服务理论、商业模式、服务技术等方面的探索和应用，推进人力资源服务领域的管理创新、技术创新、服务创新和产品创新。
工作措施与目标分列核对
-/
def check_9384ca51bc0b_12 : Rule :=
  ⟨"", ["鼓励"], "人力资源服务机构加强服务理论、商业模式、服务技术等方面的探索和应用，推进人力资源服务领域的管理创新、技术创新、服务创新和产品创新"⟩
theorem rule_9384ca51bc0b_12 (e : Evidence) (f : String → Fact) :
    ((review check_9384ca51bc0b_12 e).1 = .recorded ↔
      check_9384ca51bc0b_12.verbs ≠ [] ∧ e.scope check_9384ca51bc0b_12.context = .yes ∧
      e.sameSubject check_9384ca51bc0b_12.subject = .yes ∧
      ∀ v ∈ check_9384ca51bc0b_12.verbs, e.measure v check_9384ca51bc0b_12.subject = .yes) ∧
    review check_9384ca51bc0b_12 {e with outcome := f} = ((review check_9384ca51bc0b_12 e).1, f check_9384ca51bc0b_12.subject) :=
  ⟨recorded_iff check_9384ca51bc0b_12 e, outcome_independent check_9384ca51bc0b_12 e f⟩
example : tests check_9384ca51bc0b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十九条（节选）　自治区人民代表大会常务委员会开展评选表彰活动，对代表建议、批评和意见工作成绩显著的单位和个人予以表彰。
工作措施与目标分列核对
-/
def check_0dc394c97bb9_49 : Rule :=
  ⟨"自治区人民代表大会常务委员会", ["开展"], "评选表彰活动，对代表建议、批评和意见工作成绩显著的单位和个人予以表彰"⟩
theorem rule_0dc394c97bb9_49 (e : Evidence) (f : String → Fact) :
    ((review check_0dc394c97bb9_49 e).1 = .recorded ↔
      check_0dc394c97bb9_49.verbs ≠ [] ∧ e.scope check_0dc394c97bb9_49.context = .yes ∧
      e.sameSubject check_0dc394c97bb9_49.subject = .yes ∧
      ∀ v ∈ check_0dc394c97bb9_49.verbs, e.measure v check_0dc394c97bb9_49.subject = .yes) ∧
    review check_0dc394c97bb9_49 {e with outcome := f} = ((review check_0dc394c97bb9_49 e).1, f check_0dc394c97bb9_49.subject) :=
  ⟨recorded_iff check_0dc394c97bb9_49 e, outcome_independent check_0dc394c97bb9_49 e f⟩
example : tests check_0dc394c97bb9_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第九条（节选）　县级以上人民政府政务服务监督管理部门组织政府有关部门开展区域评估成果互认共享工作。
工作措施与目标分列核对
-/
def check_971ee6c30b3c_9 : Rule :=
  ⟨"县级以上人民政府政务服务监督管理部门", ["组织"], "政府有关部门开展区域评估成果互认共享工作"⟩
theorem rule_971ee6c30b3c_9 (e : Evidence) (f : String → Fact) :
    ((review check_971ee6c30b3c_9 e).1 = .recorded ↔
      check_971ee6c30b3c_9.verbs ≠ [] ∧ e.scope check_971ee6c30b3c_9.context = .yes ∧
      e.sameSubject check_971ee6c30b3c_9.subject = .yes ∧
      ∀ v ∈ check_971ee6c30b3c_9.verbs, e.measure v check_971ee6c30b3c_9.subject = .yes) ∧
    review check_971ee6c30b3c_9 {e with outcome := f} = ((review check_971ee6c30b3c_9 e).1, f check_971ee6c30b3c_9.subject) :=
  ⟨recorded_iff check_971ee6c30b3c_9 e, outcome_independent check_971ee6c30b3c_9 e f⟩
example : tests check_971ee6c30b3c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七条（节选）　自治区建立优化营商环境工作激励和问责机制。
工作措施与目标分列核对
-/
def check_07de1756cc35_7 : Rule :=
  ⟨"自治区", ["建立"], "优化营商环境工作激励和问责机制"⟩
theorem rule_07de1756cc35_7 (e : Evidence) (f : String → Fact) :
    ((review check_07de1756cc35_7 e).1 = .recorded ↔
      check_07de1756cc35_7.verbs ≠ [] ∧ e.scope check_07de1756cc35_7.context = .yes ∧
      e.sameSubject check_07de1756cc35_7.subject = .yes ∧
      ∀ v ∈ check_07de1756cc35_7.verbs, e.measure v check_07de1756cc35_7.subject = .yes) ∧
    review check_07de1756cc35_7 {e with outcome := f} = ((review check_07de1756cc35_7 e).1, f check_07de1756cc35_7.subject) :=
  ⟨recorded_iff check_07de1756cc35_7 e, outcome_independent check_07de1756cc35_7 e f⟩
example : tests check_07de1756cc35_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十八条（节选）　自治区推行现场检查行政检查单制度。
工作措施与目标分列核对
-/
def check_07de1756cc35_58 : Rule :=
  ⟨"自治区", ["推行"], "现场检查行政检查单制度"⟩
theorem rule_07de1756cc35_58 (e : Evidence) (f : String → Fact) :
    ((review check_07de1756cc35_58 e).1 = .recorded ↔
      check_07de1756cc35_58.verbs ≠ [] ∧ e.scope check_07de1756cc35_58.context = .yes ∧
      e.sameSubject check_07de1756cc35_58.subject = .yes ∧
      ∀ v ∈ check_07de1756cc35_58.verbs, e.measure v check_07de1756cc35_58.subject = .yes) ∧
    review check_07de1756cc35_58 {e with outcome := f} = ((review check_07de1756cc35_58 e).1, f check_07de1756cc35_58.subject) :=
  ⟨recorded_iff check_07de1756cc35_58 e, outcome_independent check_07de1756cc35_58 e f⟩
example : tests check_07de1756cc35_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十条（节选）　自治区推进完善市场化、法治化的破产制度，支持人民法院探索建立重整识别、预重整等破产拯救机制，探索破产案件繁简分流、简易破产案件快速审理等机制，简化破产流程。
工作措施与目标分列核对
-/
def check_07de1756cc35_70 : Rule :=
  ⟨"自治区", ["推进"], "完善市场化、法治化的破产制度，支持人民法院探索建立重整识别、预重整等破产拯救机制，探索破产案件繁简分流、简易破产案件快速审理等机制，简化破产流程"⟩
theorem rule_07de1756cc35_70 (e : Evidence) (f : String → Fact) :
    ((review check_07de1756cc35_70 e).1 = .recorded ↔
      check_07de1756cc35_70.verbs ≠ [] ∧ e.scope check_07de1756cc35_70.context = .yes ∧
      e.sameSubject check_07de1756cc35_70.subject = .yes ∧
      ∀ v ∈ check_07de1756cc35_70.verbs, e.measure v check_07de1756cc35_70.subject = .yes) ∧
    review check_07de1756cc35_70 {e with outcome := f} = ((review check_07de1756cc35_70 e).1, f check_07de1756cc35_70.subject) :=
  ⟨recorded_iff check_07de1756cc35_70 e, outcome_independent check_07de1756cc35_70 e f⟩
example : tests check_07de1756cc35_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第九条（节选）　鼓励社会团体、企业事业单位和个人自愿投资、捐资、赞助建设体育场地。
工作措施与目标分列核对
-/
def check_ad8573023733_9 : Rule :=
  ⟨"", ["鼓励"], "社会团体、企业事业单位和个人自愿投资、捐资、赞助建设体育场地"⟩
theorem rule_ad8573023733_9 (e : Evidence) (f : String → Fact) :
    ((review check_ad8573023733_9 e).1 = .recorded ↔
      check_ad8573023733_9.verbs ≠ [] ∧ e.scope check_ad8573023733_9.context = .yes ∧
      e.sameSubject check_ad8573023733_9.subject = .yes ∧
      ∀ v ∈ check_ad8573023733_9.verbs, e.measure v check_ad8573023733_9.subject = .yes) ∧
    review check_ad8573023733_9 {e with outcome := f} = ((review check_ad8573023733_9 e).1, f check_ad8573023733_9.subject) :=
  ⟨recorded_iff check_ad8573023733_9 e, outcome_independent check_ad8573023733_9 e f⟩
example : tests check_ad8573023733_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第三条（节选）　提倡公民使用自己的真实单位、姓名举报。
工作措施与目标分列核对
-/
def check_971a5fdc17ba_3 : Rule :=
  ⟨"", ["提倡"], "公民使用自己的真实单位、姓名举报"⟩
theorem rule_971a5fdc17ba_3 (e : Evidence) (f : String → Fact) :
    ((review check_971a5fdc17ba_3 e).1 = .recorded ↔
      check_971a5fdc17ba_3.verbs ≠ [] ∧ e.scope check_971a5fdc17ba_3.context = .yes ∧
      e.sameSubject check_971a5fdc17ba_3.subject = .yes ∧
      ∀ v ∈ check_971a5fdc17ba_3.verbs, e.measure v check_971a5fdc17ba_3.subject = .yes) ∧
    review check_971a5fdc17ba_3 {e with outcome := f} = ((review check_971a5fdc17ba_3 e).1, f check_971a5fdc17ba_3.subject) :=
  ⟨recorded_iff check_971a5fdc17ba_3 e, outcome_independent check_971a5fdc17ba_3 e f⟩
example : tests check_971a5fdc17ba_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十五条（节选）　鼓励和支持社会力量举办医养结合机构。
两项措施逐项核对
-/
def check_9d2660b36a4d_45 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量举办医养结合机构"⟩
theorem rule_9d2660b36a4d_45 (e : Evidence) (f : String → Fact) :
    ((review check_9d2660b36a4d_45 e).1 = .recorded ↔
      check_9d2660b36a4d_45.verbs ≠ [] ∧ e.scope check_9d2660b36a4d_45.context = .yes ∧
      e.sameSubject check_9d2660b36a4d_45.subject = .yes ∧
      ∀ v ∈ check_9d2660b36a4d_45.verbs, e.measure v check_9d2660b36a4d_45.subject = .yes) ∧
    review check_9d2660b36a4d_45 {e with outcome := f} = ((review check_9d2660b36a4d_45 e).1, f check_9d2660b36a4d_45.subject) :=
  ⟨recorded_iff check_9d2660b36a4d_45 e, outcome_independent check_9d2660b36a4d_45 e f⟩
example : tests check_9d2660b36a4d_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十五条（节选）　鼓励职业培训机构与养老服务机构开展双向合作，对养老服务从业人员进行上岗、转岗、技能提升等培训。
工作措施与目标分列核对
-/
def check_9d2660b36a4d_55 : Rule :=
  ⟨"", ["鼓励"], "职业培训机构与养老服务机构开展双向合作，对养老服务从业人员进行上岗、转岗、技能提升等培训"⟩
theorem rule_9d2660b36a4d_55 (e : Evidence) (f : String → Fact) :
    ((review check_9d2660b36a4d_55 e).1 = .recorded ↔
      check_9d2660b36a4d_55.verbs ≠ [] ∧ e.scope check_9d2660b36a4d_55.context = .yes ∧
      e.sameSubject check_9d2660b36a4d_55.subject = .yes ∧
      ∀ v ∈ check_9d2660b36a4d_55.verbs, e.measure v check_9d2660b36a4d_55.subject = .yes) ∧
    review check_9d2660b36a4d_55 {e with outcome := f} = ((review check_9d2660b36a4d_55 e).1, f check_9d2660b36a4d_55.subject) :=
  ⟨recorded_iff check_9d2660b36a4d_55 e, outcome_independent check_9d2660b36a4d_55 e f⟩
example : tests check_9d2660b36a4d_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十六条（节选）　鼓励养老服务机构设置社会工作者岗位或者购买社会工作服务，支持专业社会工作者、老年社会工作者和高等院校社会工作专业毕业生从事养老服务工作。
工作措施与目标分列核对
-/
def check_9d2660b36a4d_56 : Rule :=
  ⟨"", ["鼓励"], "养老服务机构设置社会工作者岗位或者购买社会工作服务，支持专业社会工作者、老年社会工作者和高等院校社会工作专业毕业生从事养老服务工作"⟩
theorem rule_9d2660b36a4d_56 (e : Evidence) (f : String → Fact) :
    ((review check_9d2660b36a4d_56 e).1 = .recorded ↔
      check_9d2660b36a4d_56.verbs ≠ [] ∧ e.scope check_9d2660b36a4d_56.context = .yes ∧
      e.sameSubject check_9d2660b36a4d_56.subject = .yes ∧
      ∀ v ∈ check_9d2660b36a4d_56.verbs, e.measure v check_9d2660b36a4d_56.subject = .yes) ∧
    review check_9d2660b36a4d_56 {e with outcome := f} = ((review check_9d2660b36a4d_56 e).1, f check_9d2660b36a4d_56.subject) :=
  ⟨recorded_iff check_9d2660b36a4d_56 e, outcome_independent check_9d2660b36a4d_56 e f⟩
example : tests check_9d2660b36a4d_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十四条（节选）　鼓励和引导金融机构为种业创新发展提供金融支持。
两项措施逐项核对
-/
def check_d4664004c6ae_34 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构为种业创新发展提供金融支持"⟩
theorem rule_d4664004c6ae_34 (e : Evidence) (f : String → Fact) :
    ((review check_d4664004c6ae_34 e).1 = .recorded ↔
      check_d4664004c6ae_34.verbs ≠ [] ∧ e.scope check_d4664004c6ae_34.context = .yes ∧
      e.sameSubject check_d4664004c6ae_34.subject = .yes ∧
      ∀ v ∈ check_d4664004c6ae_34.verbs, e.measure v check_d4664004c6ae_34.subject = .yes) ∧
    review check_d4664004c6ae_34 {e with outcome := f} = ((review check_d4664004c6ae_34 e).1, f check_d4664004c6ae_34.subject) :=
  ⟨recorded_iff check_d4664004c6ae_34 e, outcome_independent check_d4664004c6ae_34 e f⟩
example : tests check_d4664004c6ae_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第七条（节选）　鼓励研究、推广和应用农村供水的新技术、新工艺、新设备、新材料,提高农村供水工程建设质量,改善水质，促进节约用水。
工作措施与目标分列核对
-/
def check_a762b80d8c52_7 : Rule :=
  ⟨"", ["鼓励"], "研究、推广和应用农村供水的新技术、新工艺、新设备、新材料,提高农村供水工程建设质量,改善水质，促进节约用水"⟩
theorem rule_a762b80d8c52_7 (e : Evidence) (f : String → Fact) :
    ((review check_a762b80d8c52_7 e).1 = .recorded ↔
      check_a762b80d8c52_7.verbs ≠ [] ∧ e.scope check_a762b80d8c52_7.context = .yes ∧
      e.sameSubject check_a762b80d8c52_7.subject = .yes ∧
      ∀ v ∈ check_a762b80d8c52_7.verbs, e.measure v check_a762b80d8c52_7.subject = .yes) ∧
    review check_a762b80d8c52_7 {e with outcome := f} = ((review check_a762b80d8c52_7 e).1, f check_a762b80d8c52_7.subject) :=
  ⟨recorded_iff check_a762b80d8c52_7 e, outcome_independent check_a762b80d8c52_7 e f⟩
example : tests check_a762b80d8c52_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第八条（节选）　鼓励农村公路建设与养护应用新技术、新材料、新工艺、新设备，在保证农村公路建设质量的前提下，整合旧路资源、加工适于筑路的废旧材料等用于农村公路建设，推动资源循环利用。
工作措施与目标分列核对
-/
def check_b794883fe0ab_8 : Rule :=
  ⟨"", ["鼓励"], "农村公路建设与养护应用新技术、新材料、新工艺、新设备，在保证农村公路建设质量的前提下，整合旧路资源、加工适于筑路的废旧材料等用于农村公路建设，推动资源循环利用"⟩
theorem rule_b794883fe0ab_8 (e : Evidence) (f : String → Fact) :
    ((review check_b794883fe0ab_8 e).1 = .recorded ↔
      check_b794883fe0ab_8.verbs ≠ [] ∧ e.scope check_b794883fe0ab_8.context = .yes ∧
      e.sameSubject check_b794883fe0ab_8.subject = .yes ∧
      ∀ v ∈ check_b794883fe0ab_8.verbs, e.measure v check_b794883fe0ab_8.subject = .yes) ∧
    review check_b794883fe0ab_8 {e with outcome := f} = ((review check_b794883fe0ab_8 e).1, f check_b794883fe0ab_8.subject) :=
  ⟨recorded_iff check_b794883fe0ab_8 e, outcome_independent check_b794883fe0ab_8 e f⟩
example : tests check_b794883fe0ab_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第五条（节选）　县级以上人民政府组织领导本行政区域内古树名木的保护管理工作。
工作措施与目标分列核对
-/
def check_84cb87b14cc1_5 : Rule :=
  ⟨"县级以上人民政府", ["组织"], "领导本行政区域内古树名木的保护管理工作"⟩
theorem rule_84cb87b14cc1_5 (e : Evidence) (f : String → Fact) :
    ((review check_84cb87b14cc1_5 e).1 = .recorded ↔
      check_84cb87b14cc1_5.verbs ≠ [] ∧ e.scope check_84cb87b14cc1_5.context = .yes ∧
      e.sameSubject check_84cb87b14cc1_5.subject = .yes ∧
      ∀ v ∈ check_84cb87b14cc1_5.verbs, e.measure v check_84cb87b14cc1_5.subject = .yes) ∧
    review check_84cb87b14cc1_5 {e with outcome := f} = ((review check_84cb87b14cc1_5 e).1, f check_84cb87b14cc1_5.subject) :=
  ⟨recorded_iff check_84cb87b14cc1_5 e, outcome_independent check_84cb87b14cc1_5 e f⟩
example : tests check_84cb87b14cc1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十三条（节选）　鼓励农村集体经济组织及其成员通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅。
工作措施与目标分列核对
-/
def check_0cca74435909_53 : Rule :=
  ⟨"", ["鼓励"], "农村集体经济组织及其成员通过自主经营、合作经营、委托经营等方式盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_0cca74435909_53 (e : Evidence) (f : String → Fact) :
    ((review check_0cca74435909_53 e).1 = .recorded ↔
      check_0cca74435909_53.verbs ≠ [] ∧ e.scope check_0cca74435909_53.context = .yes ∧
      e.sameSubject check_0cca74435909_53.subject = .yes ∧
      ∀ v ∈ check_0cca74435909_53.verbs, e.measure v check_0cca74435909_53.subject = .yes) ∧
    review check_0cca74435909_53 {e with outcome := f} = ((review check_0cca74435909_53 e).1, f check_0cca74435909_53.subject) :=
  ⟨recorded_iff check_0cca74435909_53 e, outcome_independent check_0cca74435909_53 e f⟩
example : tests check_0cca74435909_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第十九条（节选）　鼓励律师积极参与化解矛盾纠纷工作。
工作措施与目标分列核对
-/
def check_e482dc81a3c5_19 : Rule :=
  ⟨"", ["鼓励"], "律师积极参与化解矛盾纠纷工作"⟩
theorem rule_e482dc81a3c5_19 (e : Evidence) (f : String → Fact) :
    ((review check_e482dc81a3c5_19 e).1 = .recorded ↔
      check_e482dc81a3c5_19.verbs ≠ [] ∧ e.scope check_e482dc81a3c5_19.context = .yes ∧
      e.sameSubject check_e482dc81a3c5_19.subject = .yes ∧
      ∀ v ∈ check_e482dc81a3c5_19.verbs, e.measure v check_e482dc81a3c5_19.subject = .yes) ∧
    review check_e482dc81a3c5_19 {e with outcome := f} = ((review check_e482dc81a3c5_19 e).1, f check_e482dc81a3c5_19.subject) :=
  ⟨recorded_iff check_e482dc81a3c5_19 e, outcome_independent check_e482dc81a3c5_19 e f⟩
example : tests check_e482dc81a3c5_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第二十条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士参与化解矛盾纠纷。
两项措施逐项核对
-/
def check_e482dc81a3c5_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "公道正派、热心调解、群众认可的社会人士参与化解矛盾纠纷"⟩
theorem rule_e482dc81a3c5_20 (e : Evidence) (f : String → Fact) :
    ((review check_e482dc81a3c5_20 e).1 = .recorded ↔
      check_e482dc81a3c5_20.verbs ≠ [] ∧ e.scope check_e482dc81a3c5_20.context = .yes ∧
      e.sameSubject check_e482dc81a3c5_20.subject = .yes ∧
      ∀ v ∈ check_e482dc81a3c5_20.verbs, e.measure v check_e482dc81a3c5_20.subject = .yes) ∧
    review check_e482dc81a3c5_20 {e with outcome := f} = ((review check_e482dc81a3c5_20 e).1, f check_e482dc81a3c5_20.subject) :=
  ⟨recorded_iff check_e482dc81a3c5_20 e, outcome_independent check_e482dc81a3c5_20 e f⟩
example : tests check_e482dc81a3c5_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十一条（节选）　鼓励依法建立矛盾纠纷预防化解相关基金会。
工作措施与目标分列核对
-/
def check_e482dc81a3c5_41 : Rule :=
  ⟨"", ["鼓励"], "依法建立矛盾纠纷预防化解相关基金会"⟩
theorem rule_e482dc81a3c5_41 (e : Evidence) (f : String → Fact) :
    ((review check_e482dc81a3c5_41 e).1 = .recorded ↔
      check_e482dc81a3c5_41.verbs ≠ [] ∧ e.scope check_e482dc81a3c5_41.context = .yes ∧
      e.sameSubject check_e482dc81a3c5_41.subject = .yes ∧
      ∀ v ∈ check_e482dc81a3c5_41.verbs, e.measure v check_e482dc81a3c5_41.subject = .yes) ∧
    review check_e482dc81a3c5_41 {e with outcome := f} = ((review check_e482dc81a3c5_41 e).1, f check_e482dc81a3c5_41.subject) :=
  ⟨recorded_iff check_e482dc81a3c5_41 e, outcome_independent check_e482dc81a3c5_41 e f⟩
example : tests check_e482dc81a3c5_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七条（节选）　自治区人民政府应当统筹资金用于支持大数据关键技术攻关、科技成果转化、重大项目建设、重大创新平台和产业载体建设、典型示范应用等。
工作措施与目标分列核对
-/
def check_78b8edc354ce_7 : Rule :=
  ⟨"自治区人民政府应当", ["统筹"], "资金用于支持大数据关键技术攻关、科技成果转化、重大项目建设、重大创新平台和产业载体建设、典型示范应用等"⟩
theorem rule_78b8edc354ce_7 (e : Evidence) (f : String → Fact) :
    ((review check_78b8edc354ce_7 e).1 = .recorded ↔
      check_78b8edc354ce_7.verbs ≠ [] ∧ e.scope check_78b8edc354ce_7.context = .yes ∧
      e.sameSubject check_78b8edc354ce_7.subject = .yes ∧
      ∀ v ∈ check_78b8edc354ce_7.verbs, e.measure v check_78b8edc354ce_7.subject = .yes) ∧
    review check_78b8edc354ce_7 {e with outcome := f} = ((review check_78b8edc354ce_7 e).1, f check_78b8edc354ce_7.subject) :=
  ⟨recorded_iff check_78b8edc354ce_7 e, outcome_independent check_78b8edc354ce_7 e f⟩
example : tests check_78b8edc354ce_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十四条（节选）　鼓励行业协会、学会、商会等组织依法收集、存储相关数据，用于数据共享和开放。
工作措施与目标分列核对
-/
def check_78b8edc354ce_24 : Rule :=
  ⟨"", ["鼓励"], "行业协会、学会、商会等组织依法收集、存储相关数据，用于数据共享和开放"⟩
theorem rule_78b8edc354ce_24 (e : Evidence) (f : String → Fact) :
    ((review check_78b8edc354ce_24 e).1 = .recorded ↔
      check_78b8edc354ce_24.verbs ≠ [] ∧ e.scope check_78b8edc354ce_24.context = .yes ∧
      e.sameSubject check_78b8edc354ce_24.subject = .yes ∧
      ∀ v ∈ check_78b8edc354ce_24.verbs, e.measure v check_78b8edc354ce_24.subject = .yes) ∧
    review check_78b8edc354ce_24 {e with outcome := f} = ((review check_78b8edc354ce_24 e).1, f check_78b8edc354ce_24.subject) :=
  ⟨recorded_iff check_78b8edc354ce_24 e, outcome_independent check_78b8edc354ce_24 e f⟩
example : tests check_78b8edc354ce_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第五十五条（节选）　鼓励数据交易活动。
工作措施与目标分列核对
-/
def check_78b8edc354ce_55 : Rule :=
  ⟨"", ["鼓励"], "数据交易活动"⟩
theorem rule_78b8edc354ce_55 (e : Evidence) (f : String → Fact) :
    ((review check_78b8edc354ce_55 e).1 = .recorded ↔
      check_78b8edc354ce_55.verbs ≠ [] ∧ e.scope check_78b8edc354ce_55.context = .yes ∧
      e.sameSubject check_78b8edc354ce_55.subject = .yes ∧
      ∀ v ∈ check_78b8edc354ce_55.verbs, e.measure v check_78b8edc354ce_55.subject = .yes) ∧
    review check_78b8edc354ce_55 {e with outcome := f} = ((review check_78b8edc354ce_55 e).1, f check_78b8edc354ce_55.subject) :=
  ⟨recorded_iff check_78b8edc354ce_55 e, outcome_independent check_78b8edc354ce_55 e f⟩
example : tests check_78b8edc354ce_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十二条（节选）　自治区人民政府大数据主管部门统筹全区公共数据安全存储及灾备体系建设，对公共数据进行安全备份。
工作措施与目标分列核对
-/
def check_78b8edc354ce_72 : Rule :=
  ⟨"自治区人民政府大数据主管部门", ["统筹"], "全区公共数据安全存储及灾备体系建设，对公共数据进行安全备份"⟩
theorem rule_78b8edc354ce_72 (e : Evidence) (f : String → Fact) :
    ((review check_78b8edc354ce_72 e).1 = .recorded ↔
      check_78b8edc354ce_72.verbs ≠ [] ∧ e.scope check_78b8edc354ce_72.context = .yes ∧
      e.sameSubject check_78b8edc354ce_72.subject = .yes ∧
      ∀ v ∈ check_78b8edc354ce_72.verbs, e.measure v check_78b8edc354ce_72.subject = .yes) ∧
    review check_78b8edc354ce_72 {e with outcome := f} = ((review check_78b8edc354ce_72 e).1, f check_78b8edc354ce_72.subject) :=
  ⟨recorded_iff check_78b8edc354ce_72 e, outcome_independent check_78b8edc354ce_72 e f⟩
example : tests check_78b8edc354ce_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第三十一条（节选）　民办义务教育机构经费保障按国家促进民办教育的有关规定办理。
工作措施与目标分列核对
-/
def check_ef1d1c65a24d_31 : Rule :=
  ⟨"民办义务教育机构经费保障按国家", ["促进"], "民办教育的有关规定办理"⟩
theorem rule_ef1d1c65a24d_31 (e : Evidence) (f : String → Fact) :
    ((review check_ef1d1c65a24d_31 e).1 = .recorded ↔
      check_ef1d1c65a24d_31.verbs ≠ [] ∧ e.scope check_ef1d1c65a24d_31.context = .yes ∧
      e.sameSubject check_ef1d1c65a24d_31.subject = .yes ∧
      ∀ v ∈ check_ef1d1c65a24d_31.verbs, e.measure v check_ef1d1c65a24d_31.subject = .yes) ∧
    review check_ef1d1c65a24d_31 {e with outcome := f} = ((review check_ef1d1c65a24d_31 e).1, f check_ef1d1c65a24d_31.subject) :=
  ⟨recorded_iff check_ef1d1c65a24d_31 e, outcome_independent check_ef1d1c65a24d_31 e f⟩
example : tests check_ef1d1c65a24d_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第六条（节选）　鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，到农村开展农业技术推广服务活动。
两项措施逐项核对
-/
def check_6397d64f1279_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，到农村开展农业技术推广服务活动"⟩
theorem rule_6397d64f1279_6 (e : Evidence) (f : String → Fact) :
    ((review check_6397d64f1279_6 e).1 = .recorded ↔
      check_6397d64f1279_6.verbs ≠ [] ∧ e.scope check_6397d64f1279_6.context = .yes ∧
      e.sameSubject check_6397d64f1279_6.subject = .yes ∧
      ∀ v ∈ check_6397d64f1279_6.verbs, e.measure v check_6397d64f1279_6.subject = .yes) ∧
    review check_6397d64f1279_6 {e with outcome := f} = ((review check_6397d64f1279_6 e).1, f check_6397d64f1279_6.subject) :=
  ⟨recorded_iff check_6397d64f1279_6 e, outcome_independent check_6397d64f1279_6 e f⟩
example : tests check_6397d64f1279_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第十三条（节选）　农业技术推广机构应当引导和鼓励农业生产经营组织和农业劳动者应用农业技术。
两项措施逐项核对
-/
def check_6397d64f1279_13 : Rule :=
  ⟨"农业技术推广机构应当", ["引导", "鼓励"], "农业生产经营组织和农业劳动者应用农业技术"⟩
theorem rule_6397d64f1279_13 (e : Evidence) (f : String → Fact) :
    ((review check_6397d64f1279_13 e).1 = .recorded ↔
      check_6397d64f1279_13.verbs ≠ [] ∧ e.scope check_6397d64f1279_13.context = .yes ∧
      e.sameSubject check_6397d64f1279_13.subject = .yes ∧
      ∀ v ∈ check_6397d64f1279_13.verbs, e.measure v check_6397d64f1279_13.subject = .yes) ∧
    review check_6397d64f1279_13 {e with outcome := f} = ((review check_6397d64f1279_13 e).1, f check_6397d64f1279_13.subject) :=
  ⟨recorded_iff check_6397d64f1279_13 e, outcome_independent check_6397d64f1279_13 e f⟩
example : tests check_6397d64f1279_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十四条（节选）　自治区建立招标投标信用记录公示制度,完善信用记录公示平台,实现招标投标信用信息资源共享。
工作措施与目标分列核对
-/
def check_a840c81e489b_34 : Rule :=
  ⟨"自治区", ["建立"], "招标投标信用记录公示制度,完善信用记录公示平台,实现招标投标信用信息资源共享"⟩
theorem rule_a840c81e489b_34 (e : Evidence) (f : String → Fact) :
    ((review check_a840c81e489b_34 e).1 = .recorded ↔
      check_a840c81e489b_34.verbs ≠ [] ∧ e.scope check_a840c81e489b_34.context = .yes ∧
      e.sameSubject check_a840c81e489b_34.subject = .yes ∧
      ∀ v ∈ check_a840c81e489b_34.verbs, e.measure v check_a840c81e489b_34.subject = .yes) ∧
    review check_a840c81e489b_34 {e with outcome := f} = ((review check_a840c81e489b_34 e).1, f check_a840c81e489b_34.subject) :=
  ⟨recorded_iff check_a840c81e489b_34 e, outcome_independent check_a840c81e489b_34 e f⟩
example : tests check_a840c81e489b_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十三条（节选）　支持和鼓励社会组织、单位或者个人向学校或者依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。
两项措施逐项核对
-/
def check_dc5ccb12a94a_33 : Rule :=
  ⟨"", ["支持", "鼓励"], "社会组织、单位或者个人向学校或者依法成立的奖励教师的基金组织捐助资金，对教师进行奖励"⟩
theorem rule_dc5ccb12a94a_33 (e : Evidence) (f : String → Fact) :
    ((review check_dc5ccb12a94a_33 e).1 = .recorded ↔
      check_dc5ccb12a94a_33.verbs ≠ [] ∧ e.scope check_dc5ccb12a94a_33.context = .yes ∧
      e.sameSubject check_dc5ccb12a94a_33.subject = .yes ∧
      ∀ v ∈ check_dc5ccb12a94a_33.verbs, e.measure v check_dc5ccb12a94a_33.subject = .yes) ∧
    review check_dc5ccb12a94a_33 {e with outcome := f} = ((review check_dc5ccb12a94a_33 e).1, f check_dc5ccb12a94a_33.subject) :=
  ⟨recorded_iff check_dc5ccb12a94a_33 e, outcome_independent check_dc5ccb12a94a_33 e f⟩
example : tests check_dc5ccb12a94a_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十七条（节选）　县级以上人民政府建立协调合作和信息共享机制，实现未成年人保护工作的衔接。
工作措施与目标分列核对
-/
def check_8874921c0d76_27 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "协调合作和信息共享机制，实现未成年人保护工作的衔接"⟩
theorem rule_8874921c0d76_27 (e : Evidence) (f : String → Fact) :
    ((review check_8874921c0d76_27 e).1 = .recorded ↔
      check_8874921c0d76_27.verbs ≠ [] ∧ e.scope check_8874921c0d76_27.context = .yes ∧
      e.sameSubject check_8874921c0d76_27.subject = .yes ∧
      ∀ v ∈ check_8874921c0d76_27.verbs, e.measure v check_8874921c0d76_27.subject = .yes) ∧
    review check_8874921c0d76_27 {e with outcome := f} = ((review check_8874921c0d76_27 e).1, f check_8874921c0d76_27.subject) :=
  ⟨recorded_iff check_8874921c0d76_27 e, outcome_independent check_8874921c0d76_27 e f⟩
example : tests check_8874921c0d76_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十四条（节选）　鼓励公民、法人和其他经济组织通过承包、租赁、转让、招标、拍卖、划拨等方式，取得国家所有或者集体所有的宜林荒山、荒沟、荒滩、荒丘的林地使用权植树造林。
工作措施与目标分列核对
-/
def check_62b6d113b4d1_24 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他经济组织通过承包、租赁、转让、招标、拍卖、划拨等方式，取得国家所有或者集体所有的宜林荒山、荒沟、荒滩、荒丘的林地使用权植树造林"⟩
theorem rule_62b6d113b4d1_24 (e : Evidence) (f : String → Fact) :
    ((review check_62b6d113b4d1_24 e).1 = .recorded ↔
      check_62b6d113b4d1_24.verbs ≠ [] ∧ e.scope check_62b6d113b4d1_24.context = .yes ∧
      e.sameSubject check_62b6d113b4d1_24.subject = .yes ∧
      ∀ v ∈ check_62b6d113b4d1_24.verbs, e.measure v check_62b6d113b4d1_24.subject = .yes) ∧
    review check_62b6d113b4d1_24 {e with outcome := f} = ((review check_62b6d113b4d1_24 e).1, f check_62b6d113b4d1_24.subject) :=
  ⟨recorded_iff check_62b6d113b4d1_24 e, outcome_independent check_62b6d113b4d1_24 e f⟩
example : tests check_62b6d113b4d1_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第二十八条（节选）　鼓励发展残疾人居家服务，有条件的县级以上人民政府建立残疾人居家服务补贴制度。
工作措施与目标分列核对
-/
def check_aabcd80cb4c1_28 : Rule :=
  ⟨"", ["鼓励"], "发展残疾人居家服务，有条件的县级以上人民政府建立残疾人居家服务补贴制度"⟩
theorem rule_aabcd80cb4c1_28 (e : Evidence) (f : String → Fact) :
    ((review check_aabcd80cb4c1_28 e).1 = .recorded ↔
      check_aabcd80cb4c1_28.verbs ≠ [] ∧ e.scope check_aabcd80cb4c1_28.context = .yes ∧
      e.sameSubject check_aabcd80cb4c1_28.subject = .yes ∧
      ∀ v ∈ check_aabcd80cb4c1_28.verbs, e.measure v check_aabcd80cb4c1_28.subject = .yes) ∧
    review check_aabcd80cb4c1_28 {e with outcome := f} = ((review check_aabcd80cb4c1_28 e).1, f check_aabcd80cb4c1_28.subject) :=
  ⟨recorded_iff check_aabcd80cb4c1_28 e, outcome_independent check_aabcd80cb4c1_28 e f⟩
example : tests check_aabcd80cb4c1_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三十一条（节选）　鼓励和引导养老机构、老年人服务场所投保责任保险。
两项措施逐项核对
-/
def check_d3d3cafba063_31 : Rule :=
  ⟨"", ["鼓励", "引导"], "养老机构、老年人服务场所投保责任保险"⟩
theorem rule_d3d3cafba063_31 (e : Evidence) (f : String → Fact) :
    ((review check_d3d3cafba063_31 e).1 = .recorded ↔
      check_d3d3cafba063_31.verbs ≠ [] ∧ e.scope check_d3d3cafba063_31.context = .yes ∧
      e.sameSubject check_d3d3cafba063_31.subject = .yes ∧
      ∀ v ∈ check_d3d3cafba063_31.verbs, e.measure v check_d3d3cafba063_31.subject = .yes) ∧
    review check_d3d3cafba063_31 {e with outcome := f} = ((review check_d3d3cafba063_31 e).1, f check_d3d3cafba063_31.subject) :=
  ⟨recorded_iff check_d3d3cafba063_31 e, outcome_independent check_d3d3cafba063_31 e f⟩
example : tests check_d3d3cafba063_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第二十七条（节选）　鼓励发展热能梯级利用技术，在热电项目中推广热能梯级利用技术，提高能源利用效率。
工作措施与目标分列核对
-/
def check_42a2ead5104d_27 : Rule :=
  ⟨"", ["鼓励"], "发展热能梯级利用技术，在热电项目中推广热能梯级利用技术，提高能源利用效率"⟩
theorem rule_42a2ead5104d_27 (e : Evidence) (f : String → Fact) :
    ((review check_42a2ead5104d_27 e).1 = .recorded ↔
      check_42a2ead5104d_27.verbs ≠ [] ∧ e.scope check_42a2ead5104d_27.context = .yes ∧
      e.sameSubject check_42a2ead5104d_27.subject = .yes ∧
      ∀ v ∈ check_42a2ead5104d_27.verbs, e.measure v check_42a2ead5104d_27.subject = .yes) ∧
    review check_42a2ead5104d_27 {e with outcome := f} = ((review check_42a2ead5104d_27 e).1, f check_42a2ead5104d_27.subject) :=
  ⟨recorded_iff check_42a2ead5104d_27 e, outcome_independent check_42a2ead5104d_27 e f⟩
example : tests check_42a2ead5104d_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第十一条（节选）　鼓励机关、企业事业单位以及其他组织和个人投资、捐资或者以其他方式参与保护巴马盘阳河流域生态环境。
工作措施与目标分列核对
-/
def check_43f787d9297f_11 : Rule :=
  ⟨"", ["鼓励"], "机关、企业事业单位以及其他组织和个人投资、捐资或者以其他方式参与保护巴马盘阳河流域生态环境"⟩
theorem rule_43f787d9297f_11 (e : Evidence) (f : String → Fact) :
    ((review check_43f787d9297f_11 e).1 = .recorded ↔
      check_43f787d9297f_11.verbs ≠ [] ∧ e.scope check_43f787d9297f_11.context = .yes ∧
      e.sameSubject check_43f787d9297f_11.subject = .yes ∧
      ∀ v ∈ check_43f787d9297f_11.verbs, e.measure v check_43f787d9297f_11.subject = .yes) ∧
    review check_43f787d9297f_11 {e with outcome := f} = ((review check_43f787d9297f_11 e).1, f check_43f787d9297f_11.subject) :=
  ⟨recorded_iff check_43f787d9297f_11 e, outcome_independent check_43f787d9297f_11 e f⟩
example : tests check_43f787d9297f_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十二条（节选）　鼓励创新开发区管理体制，探索建立公司化管理模式，将园区的开发、建设、运营、招商、服务等事项通过政府购买服务等市场化方式委托给专业公司或者专业团队。
工作措施与目标分列核对
-/
def check_be749c895b3d_22 : Rule :=
  ⟨"", ["鼓励"], "创新开发区管理体制，探索建立公司化管理模式，将园区的开发、建设、运营、招商、服务等事项通过政府购买服务等市场化方式委托给专业公司或者专业团队"⟩
theorem rule_be749c895b3d_22 (e : Evidence) (f : String → Fact) :
    ((review check_be749c895b3d_22 e).1 = .recorded ↔
      check_be749c895b3d_22.verbs ≠ [] ∧ e.scope check_be749c895b3d_22.context = .yes ∧
      e.sameSubject check_be749c895b3d_22.subject = .yes ∧
      ∀ v ∈ check_be749c895b3d_22.verbs, e.measure v check_be749c895b3d_22.subject = .yes) ∧
    review check_be749c895b3d_22 {e with outcome := f} = ((review check_be749c895b3d_22 e).1, f check_be749c895b3d_22.subject) :=
  ⟨recorded_iff check_be749c895b3d_22 e, outcome_independent check_be749c895b3d_22 e f⟩
example : tests check_be749c895b3d_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十九条（节选）　支持开发区对园区内的企业和科研机构从事研究开发工作的高级人才、创新创业团队，给予科研经费、股权激励、安居保障、配偶安置、子女就学、老人赡养、社会保障等方面的优惠待遇，并在户口迁移、职称评定等方面提供帮助。
工作措施与目标分列核对
-/
def check_be749c895b3d_49 : Rule :=
  ⟨"", ["支持"], "开发区对园区内的企业和科研机构从事研究开发工作的高级人才、创新创业团队，给予科研经费、股权激励、安居保障、配偶安置、子女就学、老人赡养、社会保障等方面的优惠待遇，并在户口迁移、职称评定等方面提供帮助"⟩
theorem rule_be749c895b3d_49 (e : Evidence) (f : String → Fact) :
    ((review check_be749c895b3d_49 e).1 = .recorded ↔
      check_be749c895b3d_49.verbs ≠ [] ∧ e.scope check_be749c895b3d_49.context = .yes ∧
      e.sameSubject check_be749c895b3d_49.subject = .yes ∧
      ∀ v ∈ check_be749c895b3d_49.verbs, e.measure v check_be749c895b3d_49.subject = .yes) ∧
    review check_be749c895b3d_49 {e with outcome := f} = ((review check_be749c895b3d_49 e).1, f check_be749c895b3d_49.subject) :=
  ⟨recorded_iff check_be749c895b3d_49 e, outcome_independent check_be749c895b3d_49 e f⟩
example : tests check_be749c895b3d_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十一条（节选）　鼓励开发区对园区内企业的知识产权运营、知识产权维权援助等提供支持。
工作措施与目标分列核对
-/
def check_be749c895b3d_51 : Rule :=
  ⟨"", ["鼓励"], "开发区对园区内企业的知识产权运营、知识产权维权援助等提供支持"⟩
theorem rule_be749c895b3d_51 (e : Evidence) (f : String → Fact) :
    ((review check_be749c895b3d_51 e).1 = .recorded ↔
      check_be749c895b3d_51.verbs ≠ [] ∧ e.scope check_be749c895b3d_51.context = .yes ∧
      e.sameSubject check_be749c895b3d_51.subject = .yes ∧
      ∀ v ∈ check_be749c895b3d_51.verbs, e.measure v check_be749c895b3d_51.subject = .yes) ∧
    review check_be749c895b3d_51 {e with outcome := f} = ((review check_be749c895b3d_51 e).1, f check_be749c895b3d_51.subject) :=
  ⟨recorded_iff check_be749c895b3d_51 e, outcome_independent check_be749c895b3d_51 e f⟩
example : tests check_be749c895b3d_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍开展专业志愿服务活动。
两项措施逐项核对
-/
def check_36cb7aec25a5_30 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍开展专业志愿服务活动"⟩
theorem rule_36cb7aec25a5_30 (e : Evidence) (f : String → Fact) :
    ((review check_36cb7aec25a5_30 e).1 = .recorded ↔
      check_36cb7aec25a5_30.verbs ≠ [] ∧ e.scope check_36cb7aec25a5_30.context = .yes ∧
      e.sameSubject check_36cb7aec25a5_30.subject = .yes ∧
      ∀ v ∈ check_36cb7aec25a5_30.verbs, e.measure v check_36cb7aec25a5_30.subject = .yes) ∧
    review check_36cb7aec25a5_30 {e with outcome := f} = ((review check_36cb7aec25a5_30 e).1, f check_36cb7aec25a5_30.subject) :=
  ⟨recorded_iff check_36cb7aec25a5_30 e, outcome_independent check_36cb7aec25a5_30 e f⟩
example : tests check_36cb7aec25a5_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十四条（节选）　鼓励保险企业开发符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供保险服务。
工作措施与目标分列核对
-/
def check_36cb7aec25a5_44 : Rule :=
  ⟨"", ["鼓励"], "保险企业开发符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供保险服务"⟩
theorem rule_36cb7aec25a5_44 (e : Evidence) (f : String → Fact) :
    ((review check_36cb7aec25a5_44 e).1 = .recorded ↔
      check_36cb7aec25a5_44.verbs ≠ [] ∧ e.scope check_36cb7aec25a5_44.context = .yes ∧
      e.sameSubject check_36cb7aec25a5_44.subject = .yes ∧
      ∀ v ∈ check_36cb7aec25a5_44.verbs, e.measure v check_36cb7aec25a5_44.subject = .yes) ∧
    review check_36cb7aec25a5_44 {e with outcome := f} = ((review check_36cb7aec25a5_44 e).1, f check_36cb7aec25a5_44.subject) :=
  ⟨recorded_iff check_36cb7aec25a5_44 e, outcome_independent check_36cb7aec25a5_44 e f⟩
example : tests check_36cb7aec25a5_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十六条（节选）　鼓励各民主党派、工商业联合会、无党派人士和工会、共产主义青年团、妇女联合会等人民团体，通过引进项目、资金、人才和技术等措施，参与扶贫开发。
工作措施与目标分列核对
-/
def check_cc06983fe49c_36 : Rule :=
  ⟨"", ["鼓励"], "各民主党派、工商业联合会、无党派人士和工会、共产主义青年团、妇女联合会等人民团体，通过引进项目、资金、人才和技术等措施，参与扶贫开发"⟩
theorem rule_cc06983fe49c_36 (e : Evidence) (f : String → Fact) :
    ((review check_cc06983fe49c_36 e).1 = .recorded ↔
      check_cc06983fe49c_36.verbs ≠ [] ∧ e.scope check_cc06983fe49c_36.context = .yes ∧
      e.sameSubject check_cc06983fe49c_36.subject = .yes ∧
      ∀ v ∈ check_cc06983fe49c_36.verbs, e.measure v check_cc06983fe49c_36.subject = .yes) ∧
    review check_cc06983fe49c_36 {e with outcome := f} = ((review check_cc06983fe49c_36 e).1, f check_cc06983fe49c_36.subject) :=
  ⟨recorded_iff check_cc06983fe49c_36 e, outcome_independent check_cc06983fe49c_36 e f⟩
example : tests check_cc06983fe49c_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十八条（节选）　自治区建立和完善独立、公正、科学、透明的扶贫开发成效第三方评估机制。
两项措施逐项核对
-/
def check_cc06983fe49c_58 : Rule :=
  ⟨"自治区", ["建立", "完善"], "独立、公正、科学、透明的扶贫开发成效第三方评估机制"⟩
theorem rule_cc06983fe49c_58 (e : Evidence) (f : String → Fact) :
    ((review check_cc06983fe49c_58 e).1 = .recorded ↔
      check_cc06983fe49c_58.verbs ≠ [] ∧ e.scope check_cc06983fe49c_58.context = .yes ∧
      e.sameSubject check_cc06983fe49c_58.subject = .yes ∧
      ∀ v ∈ check_cc06983fe49c_58.verbs, e.measure v check_cc06983fe49c_58.subject = .yes) ∧
    review check_cc06983fe49c_58 {e with outcome := f} = ((review check_cc06983fe49c_58 e).1, f check_cc06983fe49c_58.subject) :=
  ⟨recorded_iff check_cc06983fe49c_58 e, outcome_independent check_cc06983fe49c_58 e f⟩
example : tests check_cc06983fe49c_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十条（节选）　鼓励和支持行业协会商会以及其他社会中介机构充分发挥各自特长和优势，为投资者提供信息和政策法规等方面的咨询和服务。
两项措施逐项核对
-/
def check_589507efeda6_30 : Rule :=
  ⟨"", ["鼓励", "支持"], "行业协会商会以及其他社会中介机构充分发挥各自特长和优势，为投资者提供信息和政策法规等方面的咨询和服务"⟩
theorem rule_589507efeda6_30 (e : Evidence) (f : String → Fact) :
    ((review check_589507efeda6_30 e).1 = .recorded ↔
      check_589507efeda6_30.verbs ≠ [] ∧ e.scope check_589507efeda6_30.context = .yes ∧
      e.sameSubject check_589507efeda6_30.subject = .yes ∧
      ∀ v ∈ check_589507efeda6_30.verbs, e.measure v check_589507efeda6_30.subject = .yes) ∧
    review check_589507efeda6_30 {e with outcome := f} = ((review check_589507efeda6_30 e).1, f check_589507efeda6_30.subject) :=
  ⟨recorded_iff check_589507efeda6_30 e, outcome_independent check_589507efeda6_30 e f⟩
example : tests check_589507efeda6_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十条（节选）　鼓励和支持公民、法人和其他组织参与慈善活动，依法保护慈善组织和从事慈善活动人员的合法权益。
两项措施逐项核对
-/
def check_641e3d33b94c_40 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织参与慈善活动，依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_641e3d33b94c_40 (e : Evidence) (f : String → Fact) :
    ((review check_641e3d33b94c_40 e).1 = .recorded ↔
      check_641e3d33b94c_40.verbs ≠ [] ∧ e.scope check_641e3d33b94c_40.context = .yes ∧
      e.sameSubject check_641e3d33b94c_40.subject = .yes ∧
      ∀ v ∈ check_641e3d33b94c_40.verbs, e.measure v check_641e3d33b94c_40.subject = .yes) ∧
    review check_641e3d33b94c_40 {e with outcome := f} = ((review check_641e3d33b94c_40 e).1, f check_641e3d33b94c_40.subject) :=
  ⟨recorded_iff check_641e3d33b94c_40 e, outcome_independent check_641e3d33b94c_40 e f⟩
example : tests check_641e3d33b94c_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第四条（节选）　鼓励公民、法人和其他组织通过捐赠等方式支持文物保护事业。
工作措施与目标分列核对
-/
def check_9a7551d8aa07_4 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织通过捐赠等方式支持文物保护事业"⟩
theorem rule_9a7551d8aa07_4 (e : Evidence) (f : String → Fact) :
    ((review check_9a7551d8aa07_4 e).1 = .recorded ↔
      check_9a7551d8aa07_4.verbs ≠ [] ∧ e.scope check_9a7551d8aa07_4.context = .yes ∧
      e.sameSubject check_9a7551d8aa07_4.subject = .yes ∧
      ∀ v ∈ check_9a7551d8aa07_4.verbs, e.measure v check_9a7551d8aa07_4.subject = .yes) ∧
    review check_9a7551d8aa07_4 {e with outcome := f} = ((review check_9a7551d8aa07_4 e).1, f check_9a7551d8aa07_4.subject) :=
  ⟨recorded_iff check_9a7551d8aa07_4 e, outcome_independent check_9a7551d8aa07_4 e f⟩
example : tests check_9a7551d8aa07_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第六条（节选）　鼓励企业利用煤矸石、粉煤灰等工业固体废物和建筑固体废弃物以及生活垃圾开发新型墙体材料，逐步实现资源循环利用和清洁生产。
工作措施与目标分列核对
-/
def check_e11178799758_6 : Rule :=
  ⟨"", ["鼓励"], "企业利用煤矸石、粉煤灰等工业固体废物和建筑固体废弃物以及生活垃圾开发新型墙体材料，逐步实现资源循环利用和清洁生产"⟩
theorem rule_e11178799758_6 (e : Evidence) (f : String → Fact) :
    ((review check_e11178799758_6 e).1 = .recorded ↔
      check_e11178799758_6.verbs ≠ [] ∧ e.scope check_e11178799758_6.context = .yes ∧
      e.sameSubject check_e11178799758_6.subject = .yes ∧
      ∀ v ∈ check_e11178799758_6.verbs, e.measure v check_e11178799758_6.subject = .yes) ∧
    review check_e11178799758_6 {e with outcome := f} = ((review check_e11178799758_6 e).1, f check_e11178799758_6.subject) :=
  ⟨recorded_iff check_e11178799758_6 e, outcome_independent check_e11178799758_6 e f⟩
example : tests check_e11178799758_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十一条（节选）　县级以上人民政府建立旅游工作部门联席会议制度，指导本行政区域内的旅游工作，研究部署旅游业改革发展的重要工作，协调解决旅游业改革发展的重大问题。
工作措施与目标分列核对
-/
def check_568236a136d9_11 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "旅游工作部门联席会议制度，指导本行政区域内的旅游工作，研究部署旅游业改革发展的重要工作，协调解决旅游业改革发展的重大问题"⟩
theorem rule_568236a136d9_11 (e : Evidence) (f : String → Fact) :
    ((review check_568236a136d9_11 e).1 = .recorded ↔
      check_568236a136d9_11.verbs ≠ [] ∧ e.scope check_568236a136d9_11.context = .yes ∧
      e.sameSubject check_568236a136d9_11.subject = .yes ∧
      ∀ v ∈ check_568236a136d9_11.verbs, e.measure v check_568236a136d9_11.subject = .yes) ∧
    review check_568236a136d9_11 {e with outcome := f} = ((review check_568236a136d9_11 e).1, f check_568236a136d9_11.subject) :=
  ⟨recorded_iff check_568236a136d9_11 e, outcome_independent check_568236a136d9_11 e f⟩
example : tests check_568236a136d9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十八条（节选）　鼓励有条件的地方根据当地实际创建特色旅游名县、名镇、名村。
工作措施与目标分列核对
-/
def check_568236a136d9_28 : Rule :=
  ⟨"", ["鼓励"], "有条件的地方根据当地实际创建特色旅游名县、名镇、名村"⟩
theorem rule_568236a136d9_28 (e : Evidence) (f : String → Fact) :
    ((review check_568236a136d9_28 e).1 = .recorded ↔
      check_568236a136d9_28.verbs ≠ [] ∧ e.scope check_568236a136d9_28.context = .yes ∧
      e.sameSubject check_568236a136d9_28.subject = .yes ∧
      ∀ v ∈ check_568236a136d9_28.verbs, e.measure v check_568236a136d9_28.subject = .yes) ∧
    review check_568236a136d9_28 {e with outcome := f} = ((review check_568236a136d9_28 e).1, f check_568236a136d9_28.subject) :=
  ⟨recorded_iff check_568236a136d9_28 e, outcome_independent check_568236a136d9_28 e f⟩
example : tests check_568236a136d9_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十七条（节选）　鼓励景区内的居民成立自律组织，自觉维护景区内公共秩序，保持环境整洁。
工作措施与目标分列核对
-/
def check_568236a136d9_37 : Rule :=
  ⟨"", ["鼓励"], "景区内的居民成立自律组织，自觉维护景区内公共秩序，保持环境整洁"⟩
theorem rule_568236a136d9_37 (e : Evidence) (f : String → Fact) :
    ((review check_568236a136d9_37 e).1 = .recorded ↔
      check_568236a136d9_37.verbs ≠ [] ∧ e.scope check_568236a136d9_37.context = .yes ∧
      e.sameSubject check_568236a136d9_37.subject = .yes ∧
      ∀ v ∈ check_568236a136d9_37.verbs, e.measure v check_568236a136d9_37.subject = .yes) ∧
    review check_568236a136d9_37 {e with outcome := f} = ((review check_568236a136d9_37 e).1, f check_568236a136d9_37.subject) :=
  ⟨recorded_iff check_568236a136d9_37 e, outcome_independent check_568236a136d9_37 e f⟩
example : tests check_568236a136d9_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第六条（节选）　鼓励利用新能源、新材料和新技术开发无居民海岛。
工作措施与目标分列核对
-/
def check_33235bf33820_6 : Rule :=
  ⟨"", ["鼓励"], "利用新能源、新材料和新技术开发无居民海岛"⟩
theorem rule_33235bf33820_6 (e : Evidence) (f : String → Fact) :
    ((review check_33235bf33820_6 e).1 = .recorded ↔
      check_33235bf33820_6.verbs ≠ [] ∧ e.scope check_33235bf33820_6.context = .yes ∧
      e.sameSubject check_33235bf33820_6.subject = .yes ∧
      ∀ v ∈ check_33235bf33820_6.verbs, e.measure v check_33235bf33820_6.subject = .yes) ∧
    review check_33235bf33820_6 {e with outcome := f} = ((review check_33235bf33820_6 e).1, f check_33235bf33820_6.subject) :=
  ⟨recorded_iff check_33235bf33820_6 e, outcome_independent check_33235bf33820_6 e f⟩
example : tests check_33235bf33820_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第九条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织收集整理各民族交往交流交融档案，依法保护少数民族语言文字档案，并加强研究和开发利用，促进民族团结进步。
两项措施逐项核对
-/
def check_067042761f6a_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "机关、团体、企业事业单位和其他组织收集整理各民族交往交流交融档案，依法保护少数民族语言文字档案，并加强研究和开发利用，促进民族团结进步"⟩
theorem rule_067042761f6a_9 (e : Evidence) (f : String → Fact) :
    ((review check_067042761f6a_9 e).1 = .recorded ↔
      check_067042761f6a_9.verbs ≠ [] ∧ e.scope check_067042761f6a_9.context = .yes ∧
      e.sameSubject check_067042761f6a_9.subject = .yes ∧
      ∀ v ∈ check_067042761f6a_9.verbs, e.measure v check_067042761f6a_9.subject = .yes) ∧
    review check_067042761f6a_9 {e with outcome := f} = ((review check_067042761f6a_9 e).1, f check_067042761f6a_9.subject) :=
  ⟨recorded_iff check_067042761f6a_9 e, outcome_independent check_067042761f6a_9 e f⟩
example : tests check_067042761f6a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十九条（节选）　鼓励和支持开展主要面向东盟的档案研究整理、开发利用、人才培训等国际档案交流活动。
两项措施逐项核对
-/
def check_067042761f6a_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "开展主要面向东盟的档案研究整理、开发利用、人才培训等国际档案交流活动"⟩
theorem rule_067042761f6a_19 (e : Evidence) (f : String → Fact) :
    ((review check_067042761f6a_19 e).1 = .recorded ↔
      check_067042761f6a_19.verbs ≠ [] ∧ e.scope check_067042761f6a_19.context = .yes ∧
      e.sameSubject check_067042761f6a_19.subject = .yes ∧
      ∀ v ∈ check_067042761f6a_19.verbs, e.measure v check_067042761f6a_19.subject = .yes) ∧
    review check_067042761f6a_19 {e with outcome := f} = ((review check_067042761f6a_19 e).1, f check_067042761f6a_19.subject) :=
  ⟨recorded_iff check_067042761f6a_19 e, outcome_independent check_067042761f6a_19 e f⟩
example : tests check_067042761f6a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第八条（节选）　鼓励企业事业单位、社会团体和个人参与骑楼街区的保护。
工作措施与目标分列核对
-/
def check_224adb9e9170_8 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位、社会团体和个人参与骑楼街区的保护"⟩
theorem rule_224adb9e9170_8 (e : Evidence) (f : String → Fact) :
    ((review check_224adb9e9170_8 e).1 = .recorded ↔
      check_224adb9e9170_8.verbs ≠ [] ∧ e.scope check_224adb9e9170_8.context = .yes ∧
      e.sameSubject check_224adb9e9170_8.subject = .yes ∧
      ∀ v ∈ check_224adb9e9170_8.verbs, e.measure v check_224adb9e9170_8.subject = .yes) ∧
    review check_224adb9e9170_8 {e with outcome := f} = ((review check_224adb9e9170_8 e).1, f check_224adb9e9170_8.subject) :=
  ⟨recorded_iff check_224adb9e9170_8 e, outcome_independent check_224adb9e9170_8 e f⟩
example : tests check_224adb9e9170_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十八条（节选）　鼓励和支持社会力量在骑楼街区内兴办文化商店、茶楼、粤剧社等与骑楼文化相适应的文化产业、旅游产业以及其他相关产业。
两项措施逐项核对
-/
def check_224adb9e9170_18 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量在骑楼街区内兴办文化商店、茶楼、粤剧社等与骑楼文化相适应的文化产业、旅游产业以及其他相关产业"⟩
theorem rule_224adb9e9170_18 (e : Evidence) (f : String → Fact) :
    ((review check_224adb9e9170_18 e).1 = .recorded ↔
      check_224adb9e9170_18.verbs ≠ [] ∧ e.scope check_224adb9e9170_18.context = .yes ∧
      e.sameSubject check_224adb9e9170_18.subject = .yes ∧
      ∀ v ∈ check_224adb9e9170_18.verbs, e.measure v check_224adb9e9170_18.subject = .yes) ∧
    review check_224adb9e9170_18 {e with outcome := f} = ((review check_224adb9e9170_18 e).1, f check_224adb9e9170_18.subject) :=
  ⟨recorded_iff check_224adb9e9170_18 e, outcome_independent check_224adb9e9170_18 e f⟩
example : tests check_224adb9e9170_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十三条（节选）　自治区实行全年森林防火，每年9月10日至次年5月10日为重点森林防火期。
工作措施与目标分列核对
-/
def check_5b45c14116b7_13 : Rule :=
  ⟨"自治区", ["实行"], "全年森林防火，每年9月10日至次年5月10日为重点森林防火期"⟩
theorem rule_5b45c14116b7_13 (e : Evidence) (f : String → Fact) :
    ((review check_5b45c14116b7_13 e).1 = .recorded ↔
      check_5b45c14116b7_13.verbs ≠ [] ∧ e.scope check_5b45c14116b7_13.context = .yes ∧
      e.sameSubject check_5b45c14116b7_13.subject = .yes ∧
      ∀ v ∈ check_5b45c14116b7_13.verbs, e.measure v check_5b45c14116b7_13.subject = .yes) ∧
    review check_5b45c14116b7_13 {e with outcome := f} = ((review check_5b45c14116b7_13 e).1, f check_5b45c14116b7_13.subject) :=
  ⟨recorded_iff check_5b45c14116b7_13 e, outcome_independent check_5b45c14116b7_13 e f⟩
example : tests check_5b45c14116b7_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第七条（节选）　自治区鼓励和支持水文科学技术研究、推广和应用，发展水文信息产业，加强国际水文合作与交流。
两项措施逐项核对
-/
def check_11b53b821def_7 : Rule :=
  ⟨"自治区", ["鼓励", "支持"], "水文科学技术研究、推广和应用，发展水文信息产业，加强国际水文合作与交流"⟩
theorem rule_11b53b821def_7 (e : Evidence) (f : String → Fact) :
    ((review check_11b53b821def_7 e).1 = .recorded ↔
      check_11b53b821def_7.verbs ≠ [] ∧ e.scope check_11b53b821def_7.context = .yes ∧
      e.sameSubject check_11b53b821def_7.subject = .yes ∧
      ∀ v ∈ check_11b53b821def_7.verbs, e.measure v check_11b53b821def_7.subject = .yes) ∧
    review check_11b53b821def_7 {e with outcome := f} = ((review check_11b53b821def_7 e).1, f check_11b53b821def_7.subject) :=
  ⟨recorded_iff check_11b53b821def_7 e, outcome_independent check_11b53b821def_7 e f⟩
example : tests check_11b53b821def_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十一条（节选）　鼓励水路货物运输、载客十二人以下客运船舶运输以及乡镇客运渡船运输的经营者为其船舶投保承运人责任保险或者取得相应的财务担保，提高其抗风险能力。
工作措施与目标分列核对
-/
def check_df6a4cf76645_21 : Rule :=
  ⟨"", ["鼓励"], "水路货物运输、载客十二人以下客运船舶运输以及乡镇客运渡船运输的经营者为其船舶投保承运人责任保险或者取得相应的财务担保，提高其抗风险能力"⟩
theorem rule_df6a4cf76645_21 (e : Evidence) (f : String → Fact) :
    ((review check_df6a4cf76645_21 e).1 = .recorded ↔
      check_df6a4cf76645_21.verbs ≠ [] ∧ e.scope check_df6a4cf76645_21.context = .yes ∧
      e.sameSubject check_df6a4cf76645_21.subject = .yes ∧
      ∀ v ∈ check_df6a4cf76645_21.verbs, e.measure v check_df6a4cf76645_21.subject = .yes) ∧
    review check_df6a4cf76645_21 {e with outcome := f} = ((review check_df6a4cf76645_21 e).1, f check_df6a4cf76645_21.subject) :=
  ⟨recorded_iff check_df6a4cf76645_21 e, outcome_independent check_df6a4cf76645_21 e f⟩
example : tests check_df6a4cf76645_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第六条（节选）　鼓励和支持国内外经济组织和个人投资建设、经营港口以及与港口相配套的航道、铁路、公路、给排水、供电、通信、防污处理、仓储等设施，引进先进技术和管理经验，依法保护投资者合法权益。
两项措施逐项核对
-/
def check_e68db408a5d3_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "国内外经济组织和个人投资建设、经营港口以及与港口相配套的航道、铁路、公路、给排水、供电、通信、防污处理、仓储等设施，引进先进技术和管理经验，依法保护投资者合法权益"⟩
theorem rule_e68db408a5d3_6 (e : Evidence) (f : String → Fact) :
    ((review check_e68db408a5d3_6 e).1 = .recorded ↔
      check_e68db408a5d3_6.verbs ≠ [] ∧ e.scope check_e68db408a5d3_6.context = .yes ∧
      e.sameSubject check_e68db408a5d3_6.subject = .yes ∧
      ∀ v ∈ check_e68db408a5d3_6.verbs, e.measure v check_e68db408a5d3_6.subject = .yes) ∧
    review check_e68db408a5d3_6 {e with outcome := f} = ((review check_e68db408a5d3_6 e).1, f check_e68db408a5d3_6.subject) :=
  ⟨recorded_iff check_e68db408a5d3_6 e, outcome_independent check_e68db408a5d3_6 e f⟩
example : tests check_e68db408a5d3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十条（节选）　鼓励机关、企业事业单位、其他组织和个人捐资或者参与保护漓江流域生态环境。
工作措施与目标分列核对
-/
def check_7f50d9566151_10 : Rule :=
  ⟨"", ["鼓励"], "机关、企业事业单位、其他组织和个人捐资或者参与保护漓江流域生态环境"⟩
theorem rule_7f50d9566151_10 (e : Evidence) (f : String → Fact) :
    ((review check_7f50d9566151_10 e).1 = .recorded ↔
      check_7f50d9566151_10.verbs ≠ [] ∧ e.scope check_7f50d9566151_10.context = .yes ∧
      e.sameSubject check_7f50d9566151_10.subject = .yes ∧
      ∀ v ∈ check_7f50d9566151_10.verbs, e.measure v check_7f50d9566151_10.subject = .yes) ∧
    review check_7f50d9566151_10 {e with outcome := f} = ((review check_7f50d9566151_10 e).1, f check_7f50d9566151_10.subject) :=
  ⟨recorded_iff check_7f50d9566151_10 e, outcome_independent check_7f50d9566151_10 e f⟩
example : tests check_7f50d9566151_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十五条（节选）　自治区鼓励采用先进的科学技术，增强有关漓江流域生态环境保护规划的科学性，提高规划实施以及监督管理的效能。
工作措施与目标分列核对
-/
def check_7f50d9566151_15 : Rule :=
  ⟨"自治区", ["鼓励"], "采用先进的科学技术，增强有关漓江流域生态环境保护规划的科学性，提高规划实施以及监督管理的效能"⟩
theorem rule_7f50d9566151_15 (e : Evidence) (f : String → Fact) :
    ((review check_7f50d9566151_15 e).1 = .recorded ↔
      check_7f50d9566151_15.verbs ≠ [] ∧ e.scope check_7f50d9566151_15.context = .yes ∧
      e.sameSubject check_7f50d9566151_15.subject = .yes ∧
      ∀ v ∈ check_7f50d9566151_15.verbs, e.measure v check_7f50d9566151_15.subject = .yes) ∧
    review check_7f50d9566151_15 {e with outcome := f} = ((review check_7f50d9566151_15 e).1, f check_7f50d9566151_15.subject) :=
  ⟨recorded_iff check_7f50d9566151_15 e, outcome_independent check_7f50d9566151_15 e f⟩
example : tests check_7f50d9566151_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十五条（节选）　自治区和漓江流域市、县人民政府建立漓江流域生态环境保护奖励机制，对在保护和建设工作中做出显著成绩的单位和个人，给予表彰和奖励。
工作措施与目标分列核对
-/
def check_7f50d9566151_65 : Rule :=
  ⟨"自治区和漓江流域市、县人民政府", ["建立"], "漓江流域生态环境保护奖励机制，对在保护和建设工作中做出显著成绩的单位和个人，给予表彰和奖励"⟩
theorem rule_7f50d9566151_65 (e : Evidence) (f : String → Fact) :
    ((review check_7f50d9566151_65 e).1 = .recorded ↔
      check_7f50d9566151_65.verbs ≠ [] ∧ e.scope check_7f50d9566151_65.context = .yes ∧
      e.sameSubject check_7f50d9566151_65.subject = .yes ∧
      ∀ v ∈ check_7f50d9566151_65.verbs, e.measure v check_7f50d9566151_65.subject = .yes) ∧
    review check_7f50d9566151_65 {e with outcome := f} = ((review check_7f50d9566151_65 e).1, f check_7f50d9566151_65.subject) :=
  ⟨recorded_iff check_7f50d9566151_65 e, outcome_independent check_7f50d9566151_65 e f⟩
example : tests check_7f50d9566151_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十条（节选）　燃气经营者应当建立健全燃气用户服务信息平台，完善燃气用户服务信息档案，如实记录燃气用户的个人信息，并遵循合法、正当、必要和诚信的原则，依法保护、处理燃气用户的个人信息。
工作措施与目标分列核对
-/
def check_b298f7706940_30 : Rule :=
  ⟨"燃气经营者应当", ["建立"], "健全燃气用户服务信息平台，完善燃气用户服务信息档案，如实记录燃气用户的个人信息，并遵循合法、正当、必要和诚信的原则，依法保护、处理燃气用户的个人信息"⟩
theorem rule_b298f7706940_30 (e : Evidence) (f : String → Fact) :
    ((review check_b298f7706940_30 e).1 = .recorded ↔
      check_b298f7706940_30.verbs ≠ [] ∧ e.scope check_b298f7706940_30.context = .yes ∧
      e.sameSubject check_b298f7706940_30.subject = .yes ∧
      ∀ v ∈ check_b298f7706940_30.verbs, e.measure v check_b298f7706940_30.subject = .yes) ∧
    review check_b298f7706940_30 {e with outcome := f} = ((review check_b298f7706940_30 e).1, f check_b298f7706940_30.subject) :=
  ⟨recorded_iff check_b298f7706940_30 e, outcome_independent check_b298f7706940_30 e f⟩
example : tests check_b298f7706940_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十条（节选）　鼓励社会资本按照国家有关规定参与电信设施建设和维护。
工作措施与目标分列核对
-/
def check_26eca55bd551_10 : Rule :=
  ⟨"", ["鼓励"], "社会资本按照国家有关规定参与电信设施建设和维护"⟩
theorem rule_26eca55bd551_10 (e : Evidence) (f : String → Fact) :
    ((review check_26eca55bd551_10 e).1 = .recorded ↔
      check_26eca55bd551_10.verbs ≠ [] ∧ e.scope check_26eca55bd551_10.context = .yes ∧
      e.sameSubject check_26eca55bd551_10.subject = .yes ∧
      ∀ v ∈ check_26eca55bd551_10.verbs, e.measure v check_26eca55bd551_10.subject = .yes) ∧
    review check_26eca55bd551_10 {e with outcome := f} = ((review check_26eca55bd551_10 e).1, f check_26eca55bd551_10.subject) :=
  ⟨recorded_iff check_26eca55bd551_10 e, outcome_independent check_26eca55bd551_10 e f⟩
example : tests check_26eca55bd551_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十九条（节选）　鼓励对共建共享的电信设施实行集中管理、统一维护，确保电信设施有效使用、安全运行。
工作措施与目标分列核对
-/
def check_26eca55bd551_29 : Rule :=
  ⟨"", ["鼓励"], "对共建共享的电信设施实行集中管理、统一维护，确保电信设施有效使用、安全运行"⟩
theorem rule_26eca55bd551_29 (e : Evidence) (f : String → Fact) :
    ((review check_26eca55bd551_29 e).1 = .recorded ↔
      check_26eca55bd551_29.verbs ≠ [] ∧ e.scope check_26eca55bd551_29.context = .yes ∧
      e.sameSubject check_26eca55bd551_29.subject = .yes ∧
      ∀ v ∈ check_26eca55bd551_29.verbs, e.measure v check_26eca55bd551_29.subject = .yes) ∧
    review check_26eca55bd551_29 {e with outcome := f} = ((review check_26eca55bd551_29 e).1, f check_26eca55bd551_29.subject) :=
  ⟨recorded_iff check_26eca55bd551_29 e, outcome_independent check_26eca55bd551_29 e f⟩
example : tests check_26eca55bd551_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十一条（节选）　支持企业、高等学校、科研机构培育关键技术、核心技术相关高价值专利和标准必要专利，构建产业专利池，推动专利与产业发展融合。
工作措施与目标分列核对
-/
def check_ce6ed26cd901_11 : Rule :=
  ⟨"", ["支持"], "企业、高等学校、科研机构培育关键技术、核心技术相关高价值专利和标准必要专利，构建产业专利池，推动专利与产业发展融合"⟩
theorem rule_ce6ed26cd901_11 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_11 e).1 = .recorded ↔
      check_ce6ed26cd901_11.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_11.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_11.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_11.verbs, e.measure v check_ce6ed26cd901_11.subject = .yes) ∧
    review check_ce6ed26cd901_11 {e with outcome := f} = ((review check_ce6ed26cd901_11 e).1, f check_ce6ed26cd901_11.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_11 e, outcome_independent check_ce6ed26cd901_11 e f⟩
example : tests check_ce6ed26cd901_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十二条（节选）　支持城市和区域的形象标识、文化旅游标识申请注册商标，塑造特色城市和区域形象，打造文化旅游品牌。
工作措施与目标分列核对
-/
def check_ce6ed26cd901_12 : Rule :=
  ⟨"", ["支持"], "城市和区域的形象标识、文化旅游标识申请注册商标，塑造特色城市和区域形象，打造文化旅游品牌"⟩
theorem rule_ce6ed26cd901_12 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_12 e).1 = .recorded ↔
      check_ce6ed26cd901_12.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_12.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_12.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_12.verbs, e.measure v check_ce6ed26cd901_12.subject = .yes) ∧
    review check_ce6ed26cd901_12 {e with outcome := f} = ((review check_ce6ed26cd901_12 e).1, f check_ce6ed26cd901_12.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_12 e, outcome_independent check_ce6ed26cd901_12 e f⟩
example : tests check_ce6ed26cd901_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十四条（节选）　支持建设半导体和集成电路的优质项目和产业集聚区，全链条推进技术攻关、成果应用。
工作措施与目标分列核对
-/
def check_ce6ed26cd901_14 : Rule :=
  ⟨"", ["支持"], "建设半导体和集成电路的优质项目和产业集聚区，全链条推进技术攻关、成果应用"⟩
theorem rule_ce6ed26cd901_14 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_14 e).1 = .recorded ↔
      check_ce6ed26cd901_14.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_14.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_14.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_14.verbs, e.measure v check_ce6ed26cd901_14.subject = .yes) ∧
    review check_ce6ed26cd901_14 {e with outcome := f} = ((review check_ce6ed26cd901_14 e).1, f check_ce6ed26cd901_14.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_14 e, outcome_independent check_ce6ed26cd901_14 e f⟩
example : tests check_ce6ed26cd901_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十八条（节选）　自治区建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系，严格保护知识产权，维护知识产权权利人合法权益。
工作措施与目标分列核对
-/
def check_ce6ed26cd901_18 : Rule :=
  ⟨"自治区", ["建立"], "行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系，严格保护知识产权，维护知识产权权利人合法权益"⟩
theorem rule_ce6ed26cd901_18 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_18 e).1 = .recorded ↔
      check_ce6ed26cd901_18.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_18.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_18.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_18.verbs, e.measure v check_ce6ed26cd901_18.subject = .yes) ∧
    review check_ce6ed26cd901_18 {e with outcome := f} = ((review check_ce6ed26cd901_18 e).1, f check_ce6ed26cd901_18.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_18 e, outcome_independent check_ce6ed26cd901_18 e f⟩
example : tests check_ce6ed26cd901_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第二十一条（节选）　自治区健全知识产权纠纷多元化解决机制，推动和解、调解、行政裁决、行政复议、仲裁、诉讼等纠纷解决途径有效衔接，依法、及时、有效化解知识产权纠纷。
工作措施与目标分列核对
-/
def check_ce6ed26cd901_21 : Rule :=
  ⟨"自治区", ["健全"], "知识产权纠纷多元化解决机制，推动和解、调解、行政裁决、行政复议、仲裁、诉讼等纠纷解决途径有效衔接，依法、及时、有效化解知识产权纠纷"⟩
theorem rule_ce6ed26cd901_21 (e : Evidence) (f : String → Fact) :
    ((review check_ce6ed26cd901_21 e).1 = .recorded ↔
      check_ce6ed26cd901_21.verbs ≠ [] ∧ e.scope check_ce6ed26cd901_21.context = .yes ∧
      e.sameSubject check_ce6ed26cd901_21.subject = .yes ∧
      ∀ v ∈ check_ce6ed26cd901_21.verbs, e.measure v check_ce6ed26cd901_21.subject = .yes) ∧
    review check_ce6ed26cd901_21 {e with outcome := f} = ((review check_ce6ed26cd901_21 e).1, f check_ce6ed26cd901_21.subject) :=
  ⟨recorded_iff check_ce6ed26cd901_21 e, outcome_independent check_ce6ed26cd901_21 e f⟩
example : tests check_ce6ed26cd901_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四条（节选）　鼓励国内外投资者依法在自治区行政区域内合资、合作或者独资勘查、开采矿产资源。
工作措施与目标分列核对
-/
def check_965f39e06827_4 : Rule :=
  ⟨"", ["鼓励"], "国内外投资者依法在自治区行政区域内合资、合作或者独资勘查、开采矿产资源"⟩
theorem rule_965f39e06827_4 (e : Evidence) (f : String → Fact) :
    ((review check_965f39e06827_4 e).1 = .recorded ↔
      check_965f39e06827_4.verbs ≠ [] ∧ e.scope check_965f39e06827_4.context = .yes ∧
      e.sameSubject check_965f39e06827_4.subject = .yes ∧
      ∀ v ∈ check_965f39e06827_4.verbs, e.measure v check_965f39e06827_4.subject = .yes) ∧
    review check_965f39e06827_4 {e with outcome := f} = ((review check_965f39e06827_4 e).1, f check_965f39e06827_4.subject) :=
  ⟨recorded_iff check_965f39e06827_4 e, outcome_independent check_965f39e06827_4 e f⟩
example : tests check_965f39e06827_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十二条（节选）　各级人民政府及有关部门推行以社会保障卡为载体，发放直接兑付到人到户的惠民惠农财政补贴资金、就业创业补贴、社会救助资金和社会保险待遇等。
工作措施与目标分列核对
-/
def check_65ff37285e87_12 : Rule :=
  ⟨"各级人民政府及有关部门", ["推行"], "以社会保障卡为载体，发放直接兑付到人到户的惠民惠农财政补贴资金、就业创业补贴、社会救助资金和社会保险待遇等"⟩
theorem rule_65ff37285e87_12 (e : Evidence) (f : String → Fact) :
    ((review check_65ff37285e87_12 e).1 = .recorded ↔
      check_65ff37285e87_12.verbs ≠ [] ∧ e.scope check_65ff37285e87_12.context = .yes ∧
      e.sameSubject check_65ff37285e87_12.subject = .yes ∧
      ∀ v ∈ check_65ff37285e87_12.verbs, e.measure v check_65ff37285e87_12.subject = .yes) ∧
    review check_65ff37285e87_12 {e with outcome := f} = ((review check_65ff37285e87_12 e).1, f check_65ff37285e87_12.subject) :=
  ⟨recorded_iff check_65ff37285e87_12 e, outcome_independent check_65ff37285e87_12 e f⟩
example : tests check_65ff37285e87_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十六条（节选）　支持国家机关、人民团体、企业事业单位、社会组织拓展一卡通应用领域，开展便民服务，促进跨领域、跨行业集成应用，推进区域协同。
工作措施与目标分列核对
-/
def check_65ff37285e87_16 : Rule :=
  ⟨"", ["支持"], "国家机关、人民团体、企业事业单位、社会组织拓展一卡通应用领域，开展便民服务，促进跨领域、跨行业集成应用，推进区域协同"⟩
theorem rule_65ff37285e87_16 (e : Evidence) (f : String → Fact) :
    ((review check_65ff37285e87_16 e).1 = .recorded ↔
      check_65ff37285e87_16.verbs ≠ [] ∧ e.scope check_65ff37285e87_16.context = .yes ∧
      e.sameSubject check_65ff37285e87_16.subject = .yes ∧
      ∀ v ∈ check_65ff37285e87_16.verbs, e.measure v check_65ff37285e87_16.subject = .yes) ∧
    review check_65ff37285e87_16 {e with outcome := f} = ((review check_65ff37285e87_16 e).1, f check_65ff37285e87_16.subject) :=
  ⟨recorded_iff check_65ff37285e87_16 e, outcome_independent check_65ff37285e87_16 e f⟩
example : tests check_65ff37285e87_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十条（节选）　自治区建立健全社会信用体系，加强政务诚信、商务诚信、社会诚信和司法公信等重点领域诚信建设，规范和健全信用信息管理和应用以及信用主体权益保护等机制，为经济社会高质量发展提供有效支撑。
工作措施与目标分列核对
-/
def check_c7b050c547da_10 : Rule :=
  ⟨"自治区", ["建立"], "健全社会信用体系，加强政务诚信、商务诚信、社会诚信和司法公信等重点领域诚信建设，规范和健全信用信息管理和应用以及信用主体权益保护等机制，为经济社会高质量发展提供有效支撑"⟩
theorem rule_c7b050c547da_10 (e : Evidence) (f : String → Fact) :
    ((review check_c7b050c547da_10 e).1 = .recorded ↔
      check_c7b050c547da_10.verbs ≠ [] ∧ e.scope check_c7b050c547da_10.context = .yes ∧
      e.sameSubject check_c7b050c547da_10.subject = .yes ∧
      ∀ v ∈ check_c7b050c547da_10.verbs, e.measure v check_c7b050c547da_10.subject = .yes) ∧
    review check_c7b050c547da_10 {e with outcome := f} = ((review check_c7b050c547da_10 e).1, f check_c7b050c547da_10.subject) :=
  ⟨recorded_iff check_c7b050c547da_10 e, outcome_independent check_c7b050c547da_10 e f⟩
example : tests check_c7b050c547da_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十八条（节选）　鼓励县级人民政府和乡镇人民政府、街道办事处等创新应用信用信息加强基层社会治理，提供惠民便民信用服务。
工作措施与目标分列核对
-/
def check_c7b050c547da_28 : Rule :=
  ⟨"", ["鼓励"], "县级人民政府和乡镇人民政府、街道办事处等创新应用信用信息加强基层社会治理，提供惠民便民信用服务"⟩
theorem rule_c7b050c547da_28 (e : Evidence) (f : String → Fact) :
    ((review check_c7b050c547da_28 e).1 = .recorded ↔
      check_c7b050c547da_28.verbs ≠ [] ∧ e.scope check_c7b050c547da_28.context = .yes ∧
      e.sameSubject check_c7b050c547da_28.subject = .yes ∧
      ∀ v ∈ check_c7b050c547da_28.verbs, e.measure v check_c7b050c547da_28.subject = .yes) ∧
    review check_c7b050c547da_28 {e with outcome := f} = ((review check_c7b050c547da_28 e).1, f check_c7b050c547da_28.subject) :=
  ⟨recorded_iff check_c7b050c547da_28 e, outcome_independent check_c7b050c547da_28 e f⟩
example : tests check_c7b050c547da_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第八条（节选）　鼓励和支持私营企业采用参股、控股、兼并、收购等形式参与国有、集体企业改制。
两项措施逐项核对
-/
def check_7a9b32ae00ee_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "私营企业采用参股、控股、兼并、收购等形式参与国有、集体企业改制"⟩
theorem rule_7a9b32ae00ee_8 (e : Evidence) (f : String → Fact) :
    ((review check_7a9b32ae00ee_8 e).1 = .recorded ↔
      check_7a9b32ae00ee_8.verbs ≠ [] ∧ e.scope check_7a9b32ae00ee_8.context = .yes ∧
      e.sameSubject check_7a9b32ae00ee_8.subject = .yes ∧
      ∀ v ∈ check_7a9b32ae00ee_8.verbs, e.measure v check_7a9b32ae00ee_8.subject = .yes) ∧
    review check_7a9b32ae00ee_8 {e with outcome := f} = ((review check_7a9b32ae00ee_8 e).1, f check_7a9b32ae00ee_8.subject) :=
  ⟨recorded_iff check_7a9b32ae00ee_8 e, outcome_independent check_7a9b32ae00ee_8 e f⟩
example : tests check_7a9b32ae00ee_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第九条（节选）　鼓励和支持私营企业引进聘用各类专业技术人才。
两项措施逐项核对
-/
def check_7a9b32ae00ee_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "私营企业引进聘用各类专业技术人才"⟩
theorem rule_7a9b32ae00ee_9 (e : Evidence) (f : String → Fact) :
    ((review check_7a9b32ae00ee_9 e).1 = .recorded ↔
      check_7a9b32ae00ee_9.verbs ≠ [] ∧ e.scope check_7a9b32ae00ee_9.context = .yes ∧
      e.sameSubject check_7a9b32ae00ee_9.subject = .yes ∧
      ∀ v ∈ check_7a9b32ae00ee_9.verbs, e.measure v check_7a9b32ae00ee_9.subject = .yes) ∧
    review check_7a9b32ae00ee_9 {e with outcome := f} = ((review check_7a9b32ae00ee_9 e).1, f check_7a9b32ae00ee_9.subject) :=
  ⟨recorded_iff check_7a9b32ae00ee_9 e, outcome_independent check_7a9b32ae00ee_9 e f⟩
example : tests check_7a9b32ae00ee_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十一条（节选）　鼓励和支持私营企业积极参与社会公益活动。
两项措施逐项核对
-/
def check_7a9b32ae00ee_11 : Rule :=
  ⟨"", ["鼓励", "支持"], "私营企业积极参与社会公益活动"⟩
theorem rule_7a9b32ae00ee_11 (e : Evidence) (f : String → Fact) :
    ((review check_7a9b32ae00ee_11 e).1 = .recorded ↔
      check_7a9b32ae00ee_11.verbs ≠ [] ∧ e.scope check_7a9b32ae00ee_11.context = .yes ∧
      e.sameSubject check_7a9b32ae00ee_11.subject = .yes ∧
      ∀ v ∈ check_7a9b32ae00ee_11.verbs, e.measure v check_7a9b32ae00ee_11.subject = .yes) ∧
    review check_7a9b32ae00ee_11 {e with outcome := f} = ((review check_7a9b32ae00ee_11 e).1, f check_7a9b32ae00ee_11.subject) :=
  ⟨recorded_iff check_7a9b32ae00ee_11 e, outcome_independent check_7a9b32ae00ee_11 e f⟩
example : tests check_7a9b32ae00ee_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十七条（节选）　鼓励和支持社会力量按照市场机制兴办科普事业，鼓励多渠道筹措资金开展多种形式的科普活动。
两项措施逐项核对
-/
def check_a2780e125de7_17 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量按照市场机制兴办科普事业，鼓励多渠道筹措资金开展多种形式的科普活动"⟩
theorem rule_a2780e125de7_17 (e : Evidence) (f : String → Fact) :
    ((review check_a2780e125de7_17 e).1 = .recorded ↔
      check_a2780e125de7_17.verbs ≠ [] ∧ e.scope check_a2780e125de7_17.context = .yes ∧
      e.sameSubject check_a2780e125de7_17.subject = .yes ∧
      ∀ v ∈ check_a2780e125de7_17.verbs, e.measure v check_a2780e125de7_17.subject = .yes) ∧
    review check_a2780e125de7_17 {e with outcome := f} = ((review check_a2780e125de7_17 e).1, f check_a2780e125de7_17.subject) :=
  ⟨recorded_iff check_a2780e125de7_17 e, outcome_independent check_a2780e125de7_17 e f⟩
example : tests check_a2780e125de7_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十六条（节选）　支持中央在自治区的科学技术研究开发机构参与自治区各类科学技术研究、开发和科技成果转化活动，发挥科技创新引领带动作用。
工作措施与目标分列核对
-/
def check_54b7a84fb807_26 : Rule :=
  ⟨"", ["支持"], "中央在自治区的科学技术研究开发机构参与自治区各类科学技术研究、开发和科技成果转化活动，发挥科技创新引领带动作用"⟩
theorem rule_54b7a84fb807_26 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_26 e).1 = .recorded ↔
      check_54b7a84fb807_26.verbs ≠ [] ∧ e.scope check_54b7a84fb807_26.context = .yes ∧
      e.sameSubject check_54b7a84fb807_26.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_26.verbs, e.measure v check_54b7a84fb807_26.subject = .yes) ∧
    review check_54b7a84fb807_26 {e with outcome := f} = ((review check_54b7a84fb807_26 e).1, f check_54b7a84fb807_26.subject) :=
  ⟨recorded_iff check_54b7a84fb807_26 e, outcome_independent check_54b7a84fb807_26 e f⟩
example : tests check_54b7a84fb807_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十五条（节选）　支持国有企业探索股权出售、股权奖励、股票期权、项目收益分红、岗位分红、项目跟投等多种激励方式，激发国有企业科研人员创新积极性。
工作措施与目标分列核对
-/
def check_54b7a84fb807_45 : Rule :=
  ⟨"", ["支持"], "国有企业探索股权出售、股权奖励、股票期权、项目收益分红、岗位分红、项目跟投等多种激励方式，激发国有企业科研人员创新积极性"⟩
theorem rule_54b7a84fb807_45 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_45 e).1 = .recorded ↔
      check_54b7a84fb807_45.verbs ≠ [] ∧ e.scope check_54b7a84fb807_45.context = .yes ∧
      e.sameSubject check_54b7a84fb807_45.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_45.verbs, e.measure v check_54b7a84fb807_45.subject = .yes) ∧
    review check_54b7a84fb807_45 {e with outcome := f} = ((review check_54b7a84fb807_45 e).1, f check_54b7a84fb807_45.subject) :=
  ⟨recorded_iff check_54b7a84fb807_45 e, outcome_independent check_54b7a84fb807_45 e f⟩
example : tests check_54b7a84fb807_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十条（节选）　各级人民政府引导相关科学技术研究开发机构、高等院校、企业和社会组织等建立创新宽容机制，积极营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_54b7a84fb807_70 : Rule :=
  ⟨"各级人民政府", ["引导"], "相关科学技术研究开发机构、高等院校、企业和社会组织等建立创新宽容机制，积极营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_54b7a84fb807_70 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_70 e).1 = .recorded ↔
      check_54b7a84fb807_70.verbs ≠ [] ∧ e.scope check_54b7a84fb807_70.context = .yes ∧
      e.sameSubject check_54b7a84fb807_70.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_70.verbs, e.measure v check_54b7a84fb807_70.subject = .yes) ∧
    review check_54b7a84fb807_70 {e with outcome := f} = ((review check_54b7a84fb807_70 e).1, f check_54b7a84fb807_70.subject) :=
  ⟨recorded_iff check_54b7a84fb807_70 e, outcome_independent check_54b7a84fb807_70 e f⟩
example : tests check_54b7a84fb807_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十七条（节选）　鼓励保险机构创新产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保险服务。
工作措施与目标分列核对
-/
def check_54b7a84fb807_77 : Rule :=
  ⟨"", ["鼓励"], "保险机构创新产品和服务，为科技企业在产品研发、生产、销售各环节以及数据安全、知识产权保护等方面提供保险服务"⟩
theorem rule_54b7a84fb807_77 (e : Evidence) (f : String → Fact) :
    ((review check_54b7a84fb807_77 e).1 = .recorded ↔
      check_54b7a84fb807_77.verbs ≠ [] ∧ e.scope check_54b7a84fb807_77.context = .yes ∧
      e.sameSubject check_54b7a84fb807_77.subject = .yes ∧
      ∀ v ∈ check_54b7a84fb807_77.verbs, e.measure v check_54b7a84fb807_77.subject = .yes) ∧
    review check_54b7a84fb807_77 {e with outcome := f} = ((review check_54b7a84fb807_77 e).1, f check_54b7a84fb807_77.subject) :=
  ⟨recorded_iff check_54b7a84fb807_77 e, outcome_independent check_54b7a84fb807_77 e f⟩
example : tests check_54b7a84fb807_77 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十条（节选）　鼓励公民、法人和其他组织以投资、捐赠、资助、志愿服务、认种、认养等方式参与红树林资源保护。
工作措施与目标分列核对
-/
def check_22f85990662f_10 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织以投资、捐赠、资助、志愿服务、认种、认养等方式参与红树林资源保护"⟩
theorem rule_22f85990662f_10 (e : Evidence) (f : String → Fact) :
    ((review check_22f85990662f_10 e).1 = .recorded ↔
      check_22f85990662f_10.verbs ≠ [] ∧ e.scope check_22f85990662f_10.context = .yes ∧
      e.sameSubject check_22f85990662f_10.subject = .yes ∧
      ∀ v ∈ check_22f85990662f_10.verbs, e.measure v check_22f85990662f_10.subject = .yes) ∧
    review check_22f85990662f_10 {e with outcome := f} = ((review check_22f85990662f_10 e).1, f check_22f85990662f_10.subject) :=
  ⟨recorded_iff check_22f85990662f_10 e, outcome_independent check_22f85990662f_10 e f⟩
example : tests check_22f85990662f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十五条（节选）　鼓励利用市场机制，探索版权合作等多样化合作模式，引导各类市场主体利用红色资源开发文化创意产品，促进红色资源传承弘扬。
工作措施与目标分列核对
-/
def check_0e52eec342f2_35 : Rule :=
  ⟨"", ["鼓励"], "利用市场机制，探索版权合作等多样化合作模式，引导各类市场主体利用红色资源开发文化创意产品，促进红色资源传承弘扬"⟩
theorem rule_0e52eec342f2_35 (e : Evidence) (f : String → Fact) :
    ((review check_0e52eec342f2_35 e).1 = .recorded ↔
      check_0e52eec342f2_35.verbs ≠ [] ∧ e.scope check_0e52eec342f2_35.context = .yes ∧
      e.sameSubject check_0e52eec342f2_35.subject = .yes ∧
      ∀ v ∈ check_0e52eec342f2_35.verbs, e.measure v check_0e52eec342f2_35.subject = .yes) ∧
    review check_0e52eec342f2_35 {e with outcome := f} = ((review check_0e52eec342f2_35 e).1, f check_0e52eec342f2_35.subject) :=
  ⟨recorded_iff check_0e52eec342f2_35 e, outcome_independent check_0e52eec342f2_35 e f⟩
example : tests check_0e52eec342f2_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十七条（节选）　鼓励党史馆、档案馆、博物馆、方志馆、纪念馆、美术馆、图书馆以及其他红色资源收藏单位加强馆际交流，通过组建合作联盟、开展巡展联展等方式，促进协作共享。
工作措施与目标分列核对
-/
def check_0e52eec342f2_47 : Rule :=
  ⟨"", ["鼓励"], "党史馆、档案馆、博物馆、方志馆、纪念馆、美术馆、图书馆以及其他红色资源收藏单位加强馆际交流，通过组建合作联盟、开展巡展联展等方式，促进协作共享"⟩
theorem rule_0e52eec342f2_47 (e : Evidence) (f : String → Fact) :
    ((review check_0e52eec342f2_47 e).1 = .recorded ↔
      check_0e52eec342f2_47.verbs ≠ [] ∧ e.scope check_0e52eec342f2_47.context = .yes ∧
      e.sameSubject check_0e52eec342f2_47.subject = .yes ∧
      ∀ v ∈ check_0e52eec342f2_47.verbs, e.measure v check_0e52eec342f2_47.subject = .yes) ∧
    review check_0e52eec342f2_47 {e with outcome := f} = ((review check_0e52eec342f2_47 e).1, f check_0e52eec342f2_47.subject) :=
  ⟨recorded_iff check_0e52eec342f2_47 e, outcome_independent check_0e52eec342f2_47 e f⟩
example : tests check_0e52eec342f2_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
