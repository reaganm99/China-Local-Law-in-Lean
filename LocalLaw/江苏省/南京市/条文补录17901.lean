import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十九条（节选）　构建历史文化保护传承体系和总体格局，健全保护传承机制，鼓励和支持南京历史文化名城保护对象的合理利用和有序开放，发挥历史文化遗产的社会教育作用，推动历史文化保护传承可持续发展。
制度和政策行动的记录与成效分核
-/
def check_9c6f3c48c5e0_39 : Rule :=
  ⟨"构建历史文化保护传承体系和总体格局，", ["健全"], "保护传承机制，鼓励和支持南京历史文化名城保护对象的合理利用和有序开放，发挥历史文化遗产的社会教育作用，推动历史文化保护传承可持续发展"⟩
theorem rule_9c6f3c48c5e0_39 (e : Evidence) (f : String → Fact) :
    ((review check_9c6f3c48c5e0_39 e).1 = .recorded ↔
      check_9c6f3c48c5e0_39.verbs ≠ [] ∧ e.scope check_9c6f3c48c5e0_39.context = .yes ∧
      e.sameSubject check_9c6f3c48c5e0_39.subject = .yes ∧
      ∀ v ∈ check_9c6f3c48c5e0_39.verbs, e.measure v check_9c6f3c48c5e0_39.subject = .yes) ∧
    review check_9c6f3c48c5e0_39 {e with outcome := f} = ((review check_9c6f3c48c5e0_39 e).1, f check_9c6f3c48c5e0_39.subject) :=
  ⟨recorded_iff check_9c6f3c48c5e0_39 e, outcome_independent check_9c6f3c48c5e0_39 e f⟩
example : tests check_9c6f3c48c5e0_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三条（节选）　遵循中医药发展规律，坚持以人为本、守正创新、增强能力、广泛受益的原则，发挥金陵医派等地方中医流派的特色优势，促进中西医协同发展，满足人民群众日益增长的中医药需求。
制度和政策行动的记录与成效分核
-/
def check_afaf7c9fd468_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["遵循"], "中医药发展规律，坚持以人为本、守正创新、增强能力、广泛受益的原则，发挥金陵医派等地方中医流派的特色优势，促进中西医协同发展，满足人民群众日益增长的中医药需求"⟩
theorem rule_afaf7c9fd468_3 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_3 e).1 = .recorded ↔
      check_afaf7c9fd468_3.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_3.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_3.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_3.verbs, e.measure v check_afaf7c9fd468_3.subject = .yes) ∧
    review check_afaf7c9fd468_3 {e with outcome := f} = ((review check_afaf7c9fd468_3 e).1, f check_afaf7c9fd468_3.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_3 e, outcome_independent check_afaf7c9fd468_3 e f⟩
example : tests check_afaf7c9fd468_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第六条（节选）　将中医药文化纳入文化强市建设，加强中医药文化宣传，提升公众的中医药健康文化素养，营造全社会关心和支持中医药的氛围，增强民族自信和文化自信。
制度和政策行动的记录与成效分核
-/
def check_afaf7c9fd468_6 : Rule :=
  ⟨"将中医药文化纳入文化强市建设，", ["加强"], "中医药文化宣传，提升公众的中医药健康文化素养，营造全社会关心和支持中医药的氛围，增强民族自信和文化自信"⟩
theorem rule_afaf7c9fd468_6 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_6 e).1 = .recorded ↔
      check_afaf7c9fd468_6.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_6.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_6.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_6.verbs, e.measure v check_afaf7c9fd468_6.subject = .yes) ∧
    review check_afaf7c9fd468_6 {e with outcome := f} = ((review check_afaf7c9fd468_6 e).1, f check_afaf7c9fd468_6.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_6 e, outcome_independent check_afaf7c9fd468_6 e f⟩
example : tests check_afaf7c9fd468_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十二条（节选）　挖掘中医药非物质文化遗产旅游资源，加强中医药旅游项目建设，开发中医药旅游线路。
制度和政策行动的记录与成效分核
-/
def check_afaf7c9fd468_32 : Rule :=
  ⟨"挖掘中医药非物质文化遗产旅游资源，", ["加强"], "中医药旅游项目建设，开发中医药旅游线路"⟩
theorem rule_afaf7c9fd468_32 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_32 e).1 = .recorded ↔
      check_afaf7c9fd468_32.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_32.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_32.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_32.verbs, e.measure v check_afaf7c9fd468_32.subject = .yes) ∧
    review check_afaf7c9fd468_32 {e with outcome := f} = ((review check_afaf7c9fd468_32 e).1, f check_afaf7c9fd468_32.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_32 e, outcome_independent check_afaf7c9fd468_32 e f⟩
example : tests check_afaf7c9fd468_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第四十四条（节选）　依法设立中医药科普奖项，支持开展中医药科普活动。
制度和政策行动的记录与成效分核
-/
def check_afaf7c9fd468_44 : Rule :=
  ⟨"依法", ["设立"], "中医药科普奖项，支持开展中医药科普活动"⟩
theorem rule_afaf7c9fd468_44 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_44 e).1 = .recorded ↔
      check_afaf7c9fd468_44.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_44.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_44.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_44.verbs, e.measure v check_afaf7c9fd468_44.subject = .yes) ∧
    review check_afaf7c9fd468_44 {e with outcome := f} = ((review check_afaf7c9fd468_44 e).1, f check_afaf7c9fd468_44.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_44 e, outcome_independent check_afaf7c9fd468_44 e f⟩
example : tests check_afaf7c9fd468_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十一条（节选）　鼓励用人单位在老年人患病住院治疗期间，给予其子女以及其他依法负有赡养、扶养义务的人员一定时间的护理照料假，支持其进行护理照料。
制度和政策行动的记录与成效分核
-/
def check_bec7f38206cb_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "用人单位在老年人患病住院治疗期间，给予其子女以及其他依法负有赡养、扶养义务的人员一定时间的护理照料假，支持其进行护理照料"⟩
theorem rule_bec7f38206cb_21 (e : Evidence) (f : String → Fact) :
    ((review check_bec7f38206cb_21 e).1 = .recorded ↔
      check_bec7f38206cb_21.verbs ≠ [] ∧ e.scope check_bec7f38206cb_21.context = .yes ∧
      e.sameSubject check_bec7f38206cb_21.subject = .yes ∧
      ∀ v ∈ check_bec7f38206cb_21.verbs, e.measure v check_bec7f38206cb_21.subject = .yes) ∧
    review check_bec7f38206cb_21 {e with outcome := f} = ((review check_bec7f38206cb_21 e).1, f check_bec7f38206cb_21.subject) :=
  ⟨recorded_iff check_bec7f38206cb_21 e, outcome_independent check_bec7f38206cb_21 e f⟩
example : tests check_bec7f38206cb_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第十六条（节选）　志愿者组织参与城市治理，在文化卫生、环境保护等领域以及大型赛会活动中，开展志愿服务活动。
制度和政策行动的记录与成效分核
-/
def check_d8a6dd6de064_16 : Rule :=
  ⟨"志愿者组织参与城市治理，在文化卫生、环境保护等领域以及大型赛会活动中，", ["开展"], "志愿服务活动"⟩
theorem rule_d8a6dd6de064_16 (e : Evidence) (f : String → Fact) :
    ((review check_d8a6dd6de064_16 e).1 = .recorded ↔
      check_d8a6dd6de064_16.verbs ≠ [] ∧ e.scope check_d8a6dd6de064_16.context = .yes ∧
      e.sameSubject check_d8a6dd6de064_16.subject = .yes ∧
      ∀ v ∈ check_d8a6dd6de064_16.verbs, e.measure v check_d8a6dd6de064_16.subject = .yes) ∧
    review check_d8a6dd6de064_16 {e with outcome := f} = ((review check_d8a6dd6de064_16 e).1, f check_d8a6dd6de064_16.subject) :=
  ⟨recorded_iff check_d8a6dd6de064_16 e, outcome_independent check_d8a6dd6de064_16 e f⟩
example : tests check_d8a6dd6de064_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第十七条（节选）　社区（居民委员会、村民委员会）依法协助街道办事处、镇人民政府开展城市治理工作，承担事务性管理工作，承接政府委托的公共服务项目，发现、报告社区内城市治理工作中存在的问题，调处矛盾纠纷，动员、组织社区内单位和居民、村民参与相关城市治理活动。
制度和政策行动的记录与成效分核
-/
def check_d8a6dd6de064_17 : Rule :=
  ⟨"社区（居民委员会、村民委员会）依法协助街道办事处、镇人民政府", ["开展"], "城市治理工作，承担事务性管理工作，承接政府委托的公共服务项目，发现、报告社区内城市治理工作中存在的问题，调处矛盾纠纷，动员、组织社区内单位和居民、村民参与相关城市治理活动"⟩
theorem rule_d8a6dd6de064_17 (e : Evidence) (f : String → Fact) :
    ((review check_d8a6dd6de064_17 e).1 = .recorded ↔
      check_d8a6dd6de064_17.verbs ≠ [] ∧ e.scope check_d8a6dd6de064_17.context = .yes ∧
      e.sameSubject check_d8a6dd6de064_17.subject = .yes ∧
      ∀ v ∈ check_d8a6dd6de064_17.verbs, e.measure v check_d8a6dd6de064_17.subject = .yes) ∧
    review check_d8a6dd6de064_17 {e with outcome := f} = ((review check_d8a6dd6de064_17 e).1, f check_d8a6dd6de064_17.subject) :=
  ⟨recorded_iff check_d8a6dd6de064_17 e, outcome_independent check_d8a6dd6de064_17 e f⟩
example : tests check_d8a6dd6de064_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四条（节选）　文明行为促进工作坚持党委统一领导，遵循政府组织实施与社会参与相结合、法治与德治相结合、规范与引导相结合、处罚与激励相结合的原则，形成共建、共治、共享的长效机制。
制度和政策行动的记录与成效分核
-/
def check_df0d94c62513_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导，遵循政府组织实施与社会参与相结合、法治与德治相结合、规范与引导相结合、处罚与激励相结合的原则，形成共建、共治、共享的长效机制"⟩
theorem rule_df0d94c62513_4 (e : Evidence) (f : String → Fact) :
    ((review check_df0d94c62513_4 e).1 = .recorded ↔
      check_df0d94c62513_4.verbs ≠ [] ∧ e.scope check_df0d94c62513_4.context = .yes ∧
      e.sameSubject check_df0d94c62513_4.subject = .yes ∧
      ∀ v ∈ check_df0d94c62513_4.verbs, e.measure v check_df0d94c62513_4.subject = .yes) ∧
    review check_df0d94c62513_4 {e with outcome := f} = ((review check_df0d94c62513_4 e).1, f check_df0d94c62513_4.subject) :=
  ⟨recorded_iff check_df0d94c62513_4 e, outcome_independent check_df0d94c62513_4 e f⟩
example : tests check_df0d94c62513_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十三条（节选）　本市推行散装水泥、预拌混凝土和预拌砂浆的应用，鼓励使用以粉煤灰、建筑渣土等无毒无害的固体废物生产的节能墙体材料。
制度和政策行动的记录与成效分核
-/
def check_4ac63fd6c002_13 : Rule :=
  ⟨"本市", ["推行"], "散装水泥、预拌混凝土和预拌砂浆的应用，鼓励使用以粉煤灰、建筑渣土等无毒无害的固体废物生产的节能墙体材料"⟩
theorem rule_4ac63fd6c002_13 (e : Evidence) (f : String → Fact) :
    ((review check_4ac63fd6c002_13 e).1 = .recorded ↔
      check_4ac63fd6c002_13.verbs ≠ [] ∧ e.scope check_4ac63fd6c002_13.context = .yes ∧
      e.sameSubject check_4ac63fd6c002_13.subject = .yes ∧
      ∀ v ∈ check_4ac63fd6c002_13.verbs, e.measure v check_4ac63fd6c002_13.subject = .yes) ∧
    review check_4ac63fd6c002_13 {e with outcome := f} = ((review check_4ac63fd6c002_13 e).1, f check_4ac63fd6c002_13.subject) :=
  ⟨recorded_iff check_4ac63fd6c002_13 e, outcome_independent check_4ac63fd6c002_13 e f⟩
example : tests check_4ac63fd6c002_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第四条（节选）　本市生活垃圾管理遵循党委领导、政府主导、全民参与、社会协同、城乡统筹、系统推进的原则；
制度和政策行动的记录与成效分核
-/
def check_ed9d801dc2e4_4 : Rule :=
  ⟨"本市生活垃圾管理", ["遵循"], "党委领导、政府主导、全民参与、社会协同、城乡统筹、系统推进的原则"⟩
theorem rule_ed9d801dc2e4_4 (e : Evidence) (f : String → Fact) :
    ((review check_ed9d801dc2e4_4 e).1 = .recorded ↔
      check_ed9d801dc2e4_4.verbs ≠ [] ∧ e.scope check_ed9d801dc2e4_4.context = .yes ∧
      e.sameSubject check_ed9d801dc2e4_4.subject = .yes ∧
      ∀ v ∈ check_ed9d801dc2e4_4.verbs, e.measure v check_ed9d801dc2e4_4.subject = .yes) ∧
    review check_ed9d801dc2e4_4 {e with outcome := f} = ((review check_ed9d801dc2e4_4 e).1, f check_ed9d801dc2e4_4.subject) :=
  ⟨recorded_iff check_ed9d801dc2e4_4 e, outcome_independent check_ed9d801dc2e4_4 e f⟩
example : tests check_ed9d801dc2e4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第二十一条（节选）　引导安全、正确乘用电梯，制止危险乘用行为；
制度和政策行动的记录与成效分核
-/
def check_f55a0c3ff2b0_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["引导"], "安全、正确乘用电梯，制止危险乘用行为"⟩
theorem rule_f55a0c3ff2b0_21 (e : Evidence) (f : String → Fact) :
    ((review check_f55a0c3ff2b0_21 e).1 = .recorded ↔
      check_f55a0c3ff2b0_21.verbs ≠ [] ∧ e.scope check_f55a0c3ff2b0_21.context = .yes ∧
      e.sameSubject check_f55a0c3ff2b0_21.subject = .yes ∧
      ∀ v ∈ check_f55a0c3ff2b0_21.verbs, e.measure v check_f55a0c3ff2b0_21.subject = .yes) ∧
    review check_f55a0c3ff2b0_21 {e with outcome := f} = ((review check_f55a0c3ff2b0_21 e).1, f check_f55a0c3ff2b0_21.subject) :=
  ⟨recorded_iff check_f55a0c3ff2b0_21 e, outcome_independent check_f55a0c3ff2b0_21 e f⟩
example : tests check_f55a0c3ff2b0_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十四条（节选）　加强国家安全人民防线建设，做好国家安全风险研判、防控协同、防范化解工作，推动基层人民防线工作融入网格化服务管理。
制度和政策行动的记录与成效分核
-/
def check_5567adcc145b_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "国家安全人民防线建设，做好国家安全风险研判、防控协同、防范化解工作，推动基层人民防线工作融入网格化服务管理"⟩
theorem rule_5567adcc145b_14 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_14 e).1 = .recorded ↔
      check_5567adcc145b_14.verbs ≠ [] ∧ e.scope check_5567adcc145b_14.context = .yes ∧
      e.sameSubject check_5567adcc145b_14.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_14.verbs, e.measure v check_5567adcc145b_14.subject = .yes) ∧
    review check_5567adcc145b_14 {e with outcome := f} = ((review check_5567adcc145b_14 e).1, f check_5567adcc145b_14.subject) :=
  ⟨recorded_iff check_5567adcc145b_14 e, outcome_independent check_5567adcc145b_14 e f⟩
example : tests check_5567adcc145b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第三条（节选）　科协以宪法、法律和法规为活动准则，坚持民主办会的原则，依照科协章程独立自主地开展工作和活动。
制度和政策行动的记录与成效分核
-/
def check_eadd4a8c392f_3 : Rule :=
  ⟨"科协以宪法、法律和法规为活动准则，", ["坚持"], "民主办会的原则，依照科协章程独立自主地开展工作和活动"⟩
theorem rule_eadd4a8c392f_3 (e : Evidence) (f : String → Fact) :
    ((review check_eadd4a8c392f_3 e).1 = .recorded ↔
      check_eadd4a8c392f_3.verbs ≠ [] ∧ e.scope check_eadd4a8c392f_3.context = .yes ∧
      e.sameSubject check_eadd4a8c392f_3.subject = .yes ∧
      ∀ v ∈ check_eadd4a8c392f_3.verbs, e.measure v check_eadd4a8c392f_3.subject = .yes) ∧
    review check_eadd4a8c392f_3 {e with outcome := f} = ((review check_eadd4a8c392f_3 e).1, f check_eadd4a8c392f_3.subject) :=
  ⟨recorded_iff check_eadd4a8c392f_3 e, outcome_independent check_eadd4a8c392f_3 e f⟩
example : tests check_eadd4a8c392f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十一条（节选）　坚持人才引领发展的战略地位，深化人才发展的体制机制改革，建设高水平人才集聚平台，根据需要和实际向用人单位充分授权，优化人才服务体系，全方位培养、引进、用好人才。
制度和政策行动的记录与成效分核
-/
def check_3287e27298cb_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "人才引领发展的战略地位，深化人才发展的体制机制改革，建设高水平人才集聚平台，根据需要和实际向用人单位充分授权，优化人才服务体系，全方位培养、引进、用好人才"⟩
theorem rule_3287e27298cb_31 (e : Evidence) (f : String → Fact) :
    ((review check_3287e27298cb_31 e).1 = .recorded ↔
      check_3287e27298cb_31.verbs ≠ [] ∧ e.scope check_3287e27298cb_31.context = .yes ∧
      e.sameSubject check_3287e27298cb_31.subject = .yes ∧
      ∀ v ∈ check_3287e27298cb_31.verbs, e.measure v check_3287e27298cb_31.subject = .yes) ∧
    review check_3287e27298cb_31 {e with outcome := f} = ((review check_3287e27298cb_31 e).1, f check_3287e27298cb_31.subject) :=
  ⟨recorded_iff check_3287e27298cb_31 e, outcome_independent check_3287e27298cb_31 e f⟩
example : tests check_3287e27298cb_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第四十三条（节选）　围绕本市产业发展布局，统筹推进技术创新中心、产业创新中心和制造业创新中心建设，支持科学技术研究开发机构、高等学校联合企业建设工程技术创新平台，促进科教资源与产业创新有效集成、资源共享和交流协作。
制度和政策行动的记录与成效分核
-/
def check_3287e27298cb_43 : Rule :=
  ⟨"围绕本市产业发展布局，统筹", ["推进"], "技术创新中心、产业创新中心和制造业创新中心建设，支持科学技术研究开发机构、高等学校联合企业建设工程技术创新平台，促进科教资源与产业创新有效集成、资源共享和交流协作"⟩
theorem rule_3287e27298cb_43 (e : Evidence) (f : String → Fact) :
    ((review check_3287e27298cb_43 e).1 = .recorded ↔
      check_3287e27298cb_43.verbs ≠ [] ∧ e.scope check_3287e27298cb_43.context = .yes ∧
      e.sameSubject check_3287e27298cb_43.subject = .yes ∧
      ∀ v ∈ check_3287e27298cb_43.verbs, e.measure v check_3287e27298cb_43.subject = .yes) ∧
    review check_3287e27298cb_43 {e with outcome := f} = ((review check_3287e27298cb_43 e).1, f check_3287e27298cb_43.subject) :=
  ⟨recorded_iff check_3287e27298cb_43 e, outcome_independent check_3287e27298cb_43 e f⟩
example : tests check_3287e27298cb_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十条（节选）　坚持长江岸线节约集约、高效利用，推进沿江绿色产业带建设，统筹安排沿江产业和港口、过江通道、取排水口等布局，实现绿色发展。
制度和政策行动的记录与成效分核
-/
def check_44474dc3f795_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "长江岸线节约集约、高效利用，推进沿江绿色产业带建设，统筹安排沿江产业和港口、过江通道、取排水口等布局，实现绿色发展"⟩
theorem rule_44474dc3f795_40 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_40 e).1 = .recorded ↔
      check_44474dc3f795_40.verbs ≠ [] ∧ e.scope check_44474dc3f795_40.context = .yes ∧
      e.sameSubject check_44474dc3f795_40.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_40.verbs, e.measure v check_44474dc3f795_40.subject = .yes) ∧
    review check_44474dc3f795_40 {e with outcome := f} = ((review check_44474dc3f795_40 e).1, f check_44474dc3f795_40.subject) :=
  ⟨recorded_iff check_44474dc3f795_40 e, outcome_independent check_44474dc3f795_40 e f⟩
example : tests check_44474dc3f795_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第六条（节选）　预防职务犯罪实行统一领导，单位依法各负其责，专门机构指导、督促，有关职能部门配合，社会各界共同参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_05ec6cf29c2d_6 : Rule :=
  ⟨"预防职务犯罪", ["实行"], "统一领导，单位依法各负其责，专门机构指导、督促，有关职能部门配合，社会各界共同参与的工作机制"⟩
theorem rule_05ec6cf29c2d_6 (e : Evidence) (f : String → Fact) :
    ((review check_05ec6cf29c2d_6 e).1 = .recorded ↔
      check_05ec6cf29c2d_6.verbs ≠ [] ∧ e.scope check_05ec6cf29c2d_6.context = .yes ∧
      e.sameSubject check_05ec6cf29c2d_6.subject = .yes ∧
      ∀ v ∈ check_05ec6cf29c2d_6.verbs, e.measure v check_05ec6cf29c2d_6.subject = .yes) ∧
    review check_05ec6cf29c2d_6 {e with outcome := f} = ((review check_05ec6cf29c2d_6 e).1, f check_05ec6cf29c2d_6.subject) :=
  ⟨recorded_iff check_05ec6cf29c2d_6 e, outcome_independent check_05ec6cf29c2d_6 e f⟩
example : tests check_05ec6cf29c2d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
