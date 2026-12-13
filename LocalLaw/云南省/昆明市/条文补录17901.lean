import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_2a43a59234a9_30 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务"⟩
theorem rule_2a43a59234a9_30 (e : Evidence) (f : String → Fact) :
    ((review check_2a43a59234a9_30 e).1 = .recorded ↔
      check_2a43a59234a9_30.verbs ≠ [] ∧ e.scope check_2a43a59234a9_30.context = .yes ∧
      e.sameSubject check_2a43a59234a9_30.subject = .yes ∧
      ∀ v ∈ check_2a43a59234a9_30.verbs, e.measure v check_2a43a59234a9_30.subject = .yes) ∧
    review check_2a43a59234a9_30 {e with outcome := f} = ((review check_2a43a59234a9_30 e).1, f check_2a43a59234a9_30.subject) :=
  ⟨recorded_iff check_2a43a59234a9_30 e, outcome_independent check_2a43a59234a9_30 e f⟩
example : tests check_2a43a59234a9_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十五条（节选）　城市、镇村公共汽车客运实行政府定价；
制度和政策行动的记录与成效分核
-/
def check_d63762267307_25 : Rule :=
  ⟨"城市、镇村公共汽车客运", ["实行"], "政府定价"⟩
theorem rule_d63762267307_25 (e : Evidence) (f : String → Fact) :
    ((review check_d63762267307_25 e).1 = .recorded ↔
      check_d63762267307_25.verbs ≠ [] ∧ e.scope check_d63762267307_25.context = .yes ∧
      e.sameSubject check_d63762267307_25.subject = .yes ∧
      ∀ v ∈ check_d63762267307_25.verbs, e.measure v check_d63762267307_25.subject = .yes) ∧
    review check_d63762267307_25 {e with outcome := f} = ((review check_d63762267307_25 e).1, f check_d63762267307_25.subject) :=
  ⟨recorded_iff check_d63762267307_25 e, outcome_independent check_d63762267307_25 e f⟩
example : tests check_d63762267307_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第三条（节选）　养犬管理实行政府监管，基层组织和社会组织参与，公民监督，养犬人自律相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_989a2c6474d8_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府监管，基层组织和社会组织参与，公民监督，养犬人自律相结合的原则"⟩
theorem rule_989a2c6474d8_3 (e : Evidence) (f : String → Fact) :
    ((review check_989a2c6474d8_3 e).1 = .recorded ↔
      check_989a2c6474d8_3.verbs ≠ [] ∧ e.scope check_989a2c6474d8_3.context = .yes ∧
      e.sameSubject check_989a2c6474d8_3.subject = .yes ∧
      ∀ v ∈ check_989a2c6474d8_3.verbs, e.measure v check_989a2c6474d8_3.subject = .yes) ∧
    review check_989a2c6474d8_3 {e with outcome := f} = ((review check_989a2c6474d8_3 e).1, f check_989a2c6474d8_3.subject) :=
  ⟨recorded_iff check_989a2c6474d8_3 e, outcome_independent check_989a2c6474d8_3 e f⟩
example : tests check_989a2c6474d8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第五条（节选）　养犬管理按照重点区域和一般区域实行分类管理。
制度和政策行动的记录与成效分核
-/
def check_989a2c6474d8_5 : Rule :=
  ⟨"养犬管理按照重点区域和一般区域", ["实行"], "分类管理"⟩
theorem rule_989a2c6474d8_5 (e : Evidence) (f : String → Fact) :
    ((review check_989a2c6474d8_5 e).1 = .recorded ↔
      check_989a2c6474d8_5.verbs ≠ [] ∧ e.scope check_989a2c6474d8_5.context = .yes ∧
      e.sameSubject check_989a2c6474d8_5.subject = .yes ∧
      ∀ v ∈ check_989a2c6474d8_5.verbs, e.measure v check_989a2c6474d8_5.subject = .yes) ∧
    review check_989a2c6474d8_5 {e with outcome := f} = ((review check_989a2c6474d8_5 e).1, f check_989a2c6474d8_5.subject) :=
  ⟨recorded_iff check_989a2c6474d8_5 e, outcome_independent check_989a2c6474d8_5 e f⟩
example : tests check_989a2c6474d8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第八条（节选）　人大街道工委会议实行民主集中制，主要传达贯彻上级有关会议精神，总结研究年度工作，通过向区（市）人大常委会的工作情况报告，以及研究本条例第四条中需经会议讨论的有关事项。
制度和政策行动的记录与成效分核
-/
def check_40cac6144dfc_8 : Rule :=
  ⟨"人大街道工委会议", ["实行"], "民主集中制，主要传达贯彻上级有关会议精神，总结研究年度工作，通过向区（市）人大常委会的工作情况报告，以及研究本条例第四条中需经会议讨论的有关事项"⟩
theorem rule_40cac6144dfc_8 (e : Evidence) (f : String → Fact) :
    ((review check_40cac6144dfc_8 e).1 = .recorded ↔
      check_40cac6144dfc_8.verbs ≠ [] ∧ e.scope check_40cac6144dfc_8.context = .yes ∧
      e.sameSubject check_40cac6144dfc_8.subject = .yes ∧
      ∀ v ∈ check_40cac6144dfc_8.verbs, e.measure v check_40cac6144dfc_8.subject = .yes) ∧
    review check_40cac6144dfc_8 {e with outcome := f} = ((review check_40cac6144dfc_8 e).1, f check_40cac6144dfc_8.subject) :=
  ⟨recorded_iff check_40cac6144dfc_8 e, outcome_independent check_40cac6144dfc_8 e f⟩
example : tests check_40cac6144dfc_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三条（节选）　本市城市供水用水管理遵循合理开发与科学保护水源，计划用水与节约用水，优先保证居民生活用水、统筹工业和其他用水，鼓励使用供水与节水先进技术设施设备的原则。
制度和政策行动的记录与成效分核
-/
def check_bc9b53592022_3 : Rule :=
  ⟨"本市城市供水用水管理", ["遵循"], "合理开发与科学保护水源，计划用水与节约用水，优先保证居民生活用水、统筹工业和其他用水，鼓励使用供水与节水先进技术设施设备的原则"⟩
theorem rule_bc9b53592022_3 (e : Evidence) (f : String → Fact) :
    ((review check_bc9b53592022_3 e).1 = .recorded ↔
      check_bc9b53592022_3.verbs ≠ [] ∧ e.scope check_bc9b53592022_3.context = .yes ∧
      e.sameSubject check_bc9b53592022_3.subject = .yes ∧
      ∀ v ∈ check_bc9b53592022_3.verbs, e.measure v check_bc9b53592022_3.subject = .yes) ∧
    review check_bc9b53592022_3 {e with outcome := f} = ((review check_bc9b53592022_3 e).1, f check_bc9b53592022_3.subject) :=
  ⟨recorded_iff check_bc9b53592022_3 e, outcome_independent check_bc9b53592022_3 e f⟩
example : tests check_bc9b53592022_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十六条（节选）　消防用水设施设备实行专用并装表计量。
制度和政策行动的记录与成效分核
-/
def check_bc9b53592022_26 : Rule :=
  ⟨"消防用水设施设备", ["实行"], "专用并装表计量"⟩
theorem rule_bc9b53592022_26 (e : Evidence) (f : String → Fact) :
    ((review check_bc9b53592022_26 e).1 = .recorded ↔
      check_bc9b53592022_26.verbs ≠ [] ∧ e.scope check_bc9b53592022_26.context = .yes ∧
      e.sameSubject check_bc9b53592022_26.subject = .yes ∧
      ∀ v ∈ check_bc9b53592022_26.verbs, e.measure v check_bc9b53592022_26.subject = .yes) ∧
    review check_bc9b53592022_26 {e with outcome := f} = ((review check_bc9b53592022_26 e).1, f check_bc9b53592022_26.subject) :=
  ⟨recorded_iff check_bc9b53592022_26 e, outcome_independent check_bc9b53592022_26 e f⟩
example : tests check_bc9b53592022_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第三条（节选）　推行移风易俗，提倡文明节俭办丧事。
制度和政策行动的记录与成效分核
-/
def check_966939bbf22f_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "移风易俗，提倡文明节俭办丧事"⟩
theorem rule_966939bbf22f_3 (e : Evidence) (f : String → Fact) :
    ((review check_966939bbf22f_3 e).1 = .recorded ↔
      check_966939bbf22f_3.verbs ≠ [] ∧ e.scope check_966939bbf22f_3.context = .yes ∧
      e.sameSubject check_966939bbf22f_3.subject = .yes ∧
      ∀ v ∈ check_966939bbf22f_3.verbs, e.measure v check_966939bbf22f_3.subject = .yes) ∧
    review check_966939bbf22f_3 {e with outcome := f} = ((review check_966939bbf22f_3 e).1, f check_966939bbf22f_3.subject) :=
  ⟨recorded_iff check_966939bbf22f_3 e, outcome_independent check_966939bbf22f_3 e f⟩
example : tests check_966939bbf22f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十一条（节选）　清水海水源保护区实行封山育林，种植水源涵养林。
制度和政策行动的记录与成效分核
-/
def check_09c65fb6cccb_21 : Rule :=
  ⟨"清水海水源保护区", ["实行"], "封山育林，种植水源涵养林"⟩
theorem rule_09c65fb6cccb_21 (e : Evidence) (f : String → Fact) :
    ((review check_09c65fb6cccb_21 e).1 = .recorded ↔
      check_09c65fb6cccb_21.verbs ≠ [] ∧ e.scope check_09c65fb6cccb_21.context = .yes ∧
      e.sameSubject check_09c65fb6cccb_21.subject = .yes ∧
      ∀ v ∈ check_09c65fb6cccb_21.verbs, e.measure v check_09c65fb6cccb_21.subject = .yes) ∧
    review check_09c65fb6cccb_21 {e with outcome := f} = ((review check_09c65fb6cccb_21 e).1, f check_09c65fb6cccb_21.subject) :=
  ⟨recorded_iff check_09c65fb6cccb_21 e, outcome_independent check_09c65fb6cccb_21 e f⟩
example : tests check_09c65fb6cccb_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第十五条（节选）　增强健康生活意识，推广社交距离、勤于洗手、科学健身、控烟限酒、科学佩戴口罩等健康文明生活方式。
制度和政策行动的记录与成效分核
-/
def check_52a38d29d67c_15 : Rule :=
  ⟨"增强健康生活意识，", ["推广"], "社交距离、勤于洗手、科学健身、控烟限酒、科学佩戴口罩等健康文明生活方式"⟩
theorem rule_52a38d29d67c_15 (e : Evidence) (f : String → Fact) :
    ((review check_52a38d29d67c_15 e).1 = .recorded ↔
      check_52a38d29d67c_15.verbs ≠ [] ∧ e.scope check_52a38d29d67c_15.context = .yes ∧
      e.sameSubject check_52a38d29d67c_15.subject = .yes ∧
      ∀ v ∈ check_52a38d29d67c_15.verbs, e.measure v check_52a38d29d67c_15.subject = .yes) ∧
    review check_52a38d29d67c_15 {e with outcome := f} = ((review check_52a38d29d67c_15 e).1, f check_52a38d29d67c_15.subject) :=
  ⟨recorded_iff check_52a38d29d67c_15 e, outcome_independent check_52a38d29d67c_15 e f⟩
example : tests check_52a38d29d67c_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第十条（节选）　物业管理行业协会是实行行业服务和自律管理的社会组织，依法制定和组织实施自律性规范，在住房城乡建设部门的指导下编制服务标准、组织业务培训，对物业服务人之间的纠纷进行行业调解，维护物业服务人合法权益。
制度和政策行动的记录与成效分核
-/
def check_d9b6de488bcc_10 : Rule :=
  ⟨"物业管理行业协会是", ["实行"], "行业服务和自律管理的社会组织，依法制定和组织实施自律性规范，在住房城乡建设部门的指导下编制服务标准、组织业务培训，对物业服务人之间的纠纷进行行业调解，维护物业服务人合法权益"⟩
theorem rule_d9b6de488bcc_10 (e : Evidence) (f : String → Fact) :
    ((review check_d9b6de488bcc_10 e).1 = .recorded ↔
      check_d9b6de488bcc_10.verbs ≠ [] ∧ e.scope check_d9b6de488bcc_10.context = .yes ∧
      e.sameSubject check_d9b6de488bcc_10.subject = .yes ∧
      ∀ v ∈ check_d9b6de488bcc_10.verbs, e.measure v check_d9b6de488bcc_10.subject = .yes) ∧
    review check_d9b6de488bcc_10 {e with outcome := f} = ((review check_d9b6de488bcc_10 e).1, f check_d9b6de488bcc_10.subject) :=
  ⟨recorded_iff check_d9b6de488bcc_10 e, outcome_independent check_d9b6de488bcc_10 e f⟩
example : tests check_d9b6de488bcc_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第四条（节选）　特种行业和公共场所的治安管理，坚持管理与服务、教育与处罚相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_d2131391aadc_4 : Rule :=
  ⟨"特种行业和公共场所的治安管理，", ["坚持"], "管理与服务、教育与处罚相结合的原则"⟩
theorem rule_d2131391aadc_4 (e : Evidence) (f : String → Fact) :
    ((review check_d2131391aadc_4 e).1 = .recorded ↔
      check_d2131391aadc_4.verbs ≠ [] ∧ e.scope check_d2131391aadc_4.context = .yes ∧
      e.sameSubject check_d2131391aadc_4.subject = .yes ∧
      ∀ v ∈ check_d2131391aadc_4.verbs, e.measure v check_d2131391aadc_4.subject = .yes) ∧
    review check_d2131391aadc_4 {e with outcome := f} = ((review check_d2131391aadc_4 e).1, f check_d2131391aadc_4.subject) :=
  ⟨recorded_iff check_d2131391aadc_4 e, outcome_independent check_d2131391aadc_4 e f⟩
example : tests check_d2131391aadc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第七条（节选）　鼓励生猪养殖、屠宰、加工、配送、销售一体化发展，推行标准化屠宰、信息化溯源管理，支持建设冷链流通和配送体系。
制度和政策行动的记录与成效分核
-/
def check_a2b58e7ec9d4_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "生猪养殖、屠宰、加工、配送、销售一体化发展，推行标准化屠宰、信息化溯源管理，支持建设冷链流通和配送体系"⟩
theorem rule_a2b58e7ec9d4_7 (e : Evidence) (f : String → Fact) :
    ((review check_a2b58e7ec9d4_7 e).1 = .recorded ↔
      check_a2b58e7ec9d4_7.verbs ≠ [] ∧ e.scope check_a2b58e7ec9d4_7.context = .yes ∧
      e.sameSubject check_a2b58e7ec9d4_7.subject = .yes ∧
      ∀ v ∈ check_a2b58e7ec9d4_7.verbs, e.measure v check_a2b58e7ec9d4_7.subject = .yes) ∧
    review check_a2b58e7ec9d4_7 {e with outcome := f} = ((review check_a2b58e7ec9d4_7 e).1, f check_a2b58e7ec9d4_7.subject) :=
  ⟨recorded_iff check_a2b58e7ec9d4_7 e, outcome_independent check_a2b58e7ec9d4_7 e f⟩
example : tests check_a2b58e7ec9d4_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第七条（节选）　本市与其他统筹区建立社会医疗保险协同发展工作机制，做好区域间社会医疗保险协同工作。
制度和政策行动的记录与成效分核
-/
def check_b32455d340b4_7 : Rule :=
  ⟨"本市与其他统筹区", ["建立"], "社会医疗保险协同发展工作机制，做好区域间社会医疗保险协同工作"⟩
theorem rule_b32455d340b4_7 (e : Evidence) (f : String → Fact) :
    ((review check_b32455d340b4_7 e).1 = .recorded ↔
      check_b32455d340b4_7.verbs ≠ [] ∧ e.scope check_b32455d340b4_7.context = .yes ∧
      e.sameSubject check_b32455d340b4_7.subject = .yes ∧
      ∀ v ∈ check_b32455d340b4_7.verbs, e.measure v check_b32455d340b4_7.subject = .yes) ∧
    review check_b32455d340b4_7 {e with outcome := f} = ((review check_b32455d340b4_7 e).1, f check_b32455d340b4_7.subject) :=
  ⟨recorded_iff check_b32455d340b4_7 e, outcome_independent check_b32455d340b4_7 e f⟩
example : tests check_b32455d340b4_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三条（节选）　科学技术事业坚持中国共产党的领导，坚持新发展理念，把高水平科技自立自强作为发展的战略支撑，完善科技创新体系，推动创新链产业链资金链人才链深度融合，打造带动全省、服务全国的创新策源地，建设面向南亚东南亚的区域性中心城市。
制度和政策行动的记录与成效分核
-/
def check_9a320f1e1525_3 : Rule :=
  ⟨"科学技术事业", ["坚持"], "中国共产党的领导，坚持新发展理念，把高水平科技自立自强作为发展的战略支撑，完善科技创新体系，推动创新链产业链资金链人才链深度融合，打造带动全省、服务全国的创新策源地，建设面向南亚东南亚的区域性中心城市"⟩
theorem rule_9a320f1e1525_3 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_3 e).1 = .recorded ↔
      check_9a320f1e1525_3.verbs ≠ [] ∧ e.scope check_9a320f1e1525_3.context = .yes ∧
      e.sameSubject check_9a320f1e1525_3.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_3.verbs, e.measure v check_9a320f1e1525_3.subject = .yes) ∧
    review check_9a320f1e1525_3 {e with outcome := f} = ((review check_9a320f1e1525_3 e).1, f check_9a320f1e1525_3.subject) :=
  ⟨recorded_iff check_9a320f1e1525_3 e, outcome_independent check_9a320f1e1525_3 e f⟩
example : tests check_9a320f1e1525_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第五条（节选）　度假区设立昆明滇池国家旅游度假区管理委员会（以下简称管委会），在昆明市人民政府的领导下，对度假区实行统一管理，行使市级经济、社会管理和相应行政审批权。
制度和政策行动的记录与成效分核
-/
def check_673143c14a88_5 : Rule :=
  ⟨"度假区", ["设立"], "昆明滇池国家旅游度假区管理委员会（以下简称管委会），在昆明市人民政府的领导下，对度假区实行统一管理，行使市级经济、社会管理和相应行政审批权"⟩
theorem rule_673143c14a88_5 (e : Evidence) (f : String → Fact) :
    ((review check_673143c14a88_5 e).1 = .recorded ↔
      check_673143c14a88_5.verbs ≠ [] ∧ e.scope check_673143c14a88_5.context = .yes ∧
      e.sameSubject check_673143c14a88_5.subject = .yes ∧
      ∀ v ∈ check_673143c14a88_5.verbs, e.measure v check_673143c14a88_5.subject = .yes) ∧
    review check_673143c14a88_5 {e with outcome := f} = ((review check_673143c14a88_5 e).1, f check_673143c14a88_5.subject) :=
  ⟨recorded_iff check_673143c14a88_5 e, outcome_independent check_673143c14a88_5 e f⟩
example : tests check_673143c14a88_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第五条（节选）　昆明经济技术开发区管理委员会（以下简称管委会）是昆明市人民政府的派出机构，对经开区实行统一领导和管理，行使市级经济管理权限和相应的行政审批权限，根据授权管理区域内的社会事务。
制度和政策行动的记录与成效分核
-/
def check_757eb7f43d28_5 : Rule :=
  ⟨"昆明经济技术开发区管理委员会（以下简称管委会）是昆明市人民政府的派出机构，对经开区", ["实行"], "统一领导和管理，行使市级经济管理权限和相应的行政审批权限，根据授权管理区域内的社会事务"⟩
theorem rule_757eb7f43d28_5 (e : Evidence) (f : String → Fact) :
    ((review check_757eb7f43d28_5 e).1 = .recorded ↔
      check_757eb7f43d28_5.verbs ≠ [] ∧ e.scope check_757eb7f43d28_5.context = .yes ∧
      e.sameSubject check_757eb7f43d28_5.subject = .yes ∧
      ∀ v ∈ check_757eb7f43d28_5.verbs, e.measure v check_757eb7f43d28_5.subject = .yes) ∧
    review check_757eb7f43d28_5 {e with outcome := f} = ((review check_757eb7f43d28_5 e).1, f check_757eb7f43d28_5.subject) :=
  ⟨recorded_iff check_757eb7f43d28_5 e, outcome_independent check_757eb7f43d28_5 e f⟩
example : tests check_757eb7f43d28_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十四条（节选）　管委会根据国家、省、市产业政策，结合经开区实际，制定区域产业发展指导目录和投资规模、投资强度、技术水平、环境保护、产值、税收等项目准入条件。
制度和政策行动的记录与成效分核
-/
def check_757eb7f43d28_14 : Rule :=
  ⟨"管委会根据国家、省、市产业政策，结合经开区实际，", ["制定"], "区域产业发展指导目录和投资规模、投资强度、技术水平、环境保护、产值、税收等项目准入条件"⟩
theorem rule_757eb7f43d28_14 (e : Evidence) (f : String → Fact) :
    ((review check_757eb7f43d28_14 e).1 = .recorded ↔
      check_757eb7f43d28_14.verbs ≠ [] ∧ e.scope check_757eb7f43d28_14.context = .yes ∧
      e.sameSubject check_757eb7f43d28_14.subject = .yes ∧
      ∀ v ∈ check_757eb7f43d28_14.verbs, e.measure v check_757eb7f43d28_14.subject = .yes) ∧
    review check_757eb7f43d28_14 {e with outcome := f} = ((review check_757eb7f43d28_14 e).1, f check_757eb7f43d28_14.subject) :=
  ⟨recorded_iff check_757eb7f43d28_14 e, outcome_independent check_757eb7f43d28_14 e f⟩
example : tests check_757eb7f43d28_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
