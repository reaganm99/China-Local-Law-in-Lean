import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十一条（节选）　完善中小企业服务体系，为中小企业技术创新、经营管理、人才引进、投资融资、对外合作、智能制造等提供公共服务，加大政策支持和精准服务力度。
地方行动与政策成效分开记录
-/
def check_2def7840c361_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "中小企业服务体系，为中小企业技术创新、经营管理、人才引进、投资融资、对外合作、智能制造等提供公共服务，加大政策支持和精准服务力度"⟩
theorem rule_2def7840c361_11 (e : Evidence) (f : String → Fact) :
    ((review check_2def7840c361_11 e).1 = .recorded ↔
      check_2def7840c361_11.verbs ≠ [] ∧ e.scope check_2def7840c361_11.context = .yes ∧
      e.sameSubject check_2def7840c361_11.subject = .yes ∧
      ∀ v ∈ check_2def7840c361_11.verbs, e.measure v check_2def7840c361_11.subject = .yes) ∧
    review check_2def7840c361_11 {e with outcome := f} = ((review check_2def7840c361_11 e).1, f check_2def7840c361_11.subject) :=
  ⟨recorded_iff check_2def7840c361_11 e, outcome_independent check_2def7840c361_11 e f⟩
example : tests check_2def7840c361_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十八条（节选）　加强对市场主体的知识产权保护，完善新业态新领域、重点产业及其关键技术环节的知识产权保护机制，强化对中小企业原始创新的保护。
地方行动与政策成效分开记录
-/
def check_2def7840c361_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对市场主体的知识产权保护，完善新业态新领域、重点产业及其关键技术环节的知识产权保护机制，强化对中小企业原始创新的保护"⟩
theorem rule_2def7840c361_18 (e : Evidence) (f : String → Fact) :
    ((review check_2def7840c361_18 e).1 = .recorded ↔
      check_2def7840c361_18.verbs ≠ [] ∧ e.scope check_2def7840c361_18.context = .yes ∧
      e.sameSubject check_2def7840c361_18.subject = .yes ∧
      ∀ v ∈ check_2def7840c361_18.verbs, e.measure v check_2def7840c361_18.subject = .yes) ∧
    review check_2def7840c361_18 {e with outcome := f} = ((review check_2def7840c361_18 e).1, f check_2def7840c361_18.subject) :=
  ⟨recorded_iff check_2def7840c361_18 e, outcome_independent check_2def7840c361_18 e f⟩
example : tests check_2def7840c361_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三条（节选）　建立健全社区党组织、社区居民委员会、业主委员会和物业服务企业议事协调机制，发挥社区党组织在基层社会治理中的领导作用。
地方行动与政策成效分开记录
-/
def check_2af68e9d832a_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区党组织、社区居民委员会、业主委员会和物业服务企业议事协调机制，发挥社区党组织在基层社会治理中的领导作用"⟩
theorem rule_2af68e9d832a_3 (e : Evidence) (f : String → Fact) :
    ((review check_2af68e9d832a_3 e).1 = .recorded ↔
      check_2af68e9d832a_3.verbs ≠ [] ∧ e.scope check_2af68e9d832a_3.context = .yes ∧
      e.sameSubject check_2af68e9d832a_3.subject = .yes ∧
      ∀ v ∈ check_2af68e9d832a_3.verbs, e.measure v check_2af68e9d832a_3.subject = .yes) ∧
    review check_2af68e9d832a_3 {e with outcome := f} = ((review check_2af68e9d832a_3 e).1, f check_2af68e9d832a_3.subject) :=
  ⟨recorded_iff check_2af68e9d832a_3 e, outcome_independent check_2af68e9d832a_3 e f⟩
example : tests check_2af68e9d832a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十二条（节选）　本市发展“链式养老”服务模式，促进社区居家机构协调发展，支持专业养老机构整合机构、社区、居家、医护等养老服务资源，承接运营社区养老服务设施，为老年人提供一体化综合养老服务。
地方行动与政策成效分开记录
-/
def check_0b0128ef2a8e_32 : Rule :=
  ⟨"本市", ["发展"], "“链式养老”服务模式，促进社区居家机构协调发展，支持专业养老机构整合机构、社区、居家、医护等养老服务资源，承接运营社区养老服务设施，为老年人提供一体化综合养老服务"⟩
theorem rule_0b0128ef2a8e_32 (e : Evidence) (f : String → Fact) :
    ((review check_0b0128ef2a8e_32 e).1 = .recorded ↔
      check_0b0128ef2a8e_32.verbs ≠ [] ∧ e.scope check_0b0128ef2a8e_32.context = .yes ∧
      e.sameSubject check_0b0128ef2a8e_32.subject = .yes ∧
      ∀ v ∈ check_0b0128ef2a8e_32.verbs, e.measure v check_0b0128ef2a8e_32.subject = .yes) ∧
    review check_0b0128ef2a8e_32 {e with outcome := f} = ((review check_0b0128ef2a8e_32 e).1, f check_0b0128ef2a8e_32.subject) :=
  ⟨recorded_iff check_0b0128ef2a8e_32 e, outcome_independent check_0b0128ef2a8e_32 e f⟩
example : tests check_0b0128ef2a8e_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十二条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学、环保等慈善公益活动，推进“慈善之城”建设。
同一事项的两项地方行动记录
-/
def check_1aff33edb91e_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学、环保等慈善公益活动，推进“慈善之城”建设"⟩
theorem rule_1aff33edb91e_12 (e : Evidence) (f : String → Fact) :
    ((review check_1aff33edb91e_12 e).1 = .recorded ↔
      check_1aff33edb91e_12.verbs ≠ [] ∧ e.scope check_1aff33edb91e_12.context = .yes ∧
      e.sameSubject check_1aff33edb91e_12.subject = .yes ∧
      ∀ v ∈ check_1aff33edb91e_12.verbs, e.measure v check_1aff33edb91e_12.subject = .yes) ∧
    review check_1aff33edb91e_12 {e with outcome := f} = ((review check_1aff33edb91e_12 e).1, f check_1aff33edb91e_12.subject) :=
  ⟨recorded_iff check_1aff33edb91e_12 e, outcome_independent check_1aff33edb91e_12 e f⟩
example : tests check_1aff33edb91e_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十六条（节选）　推进移风易俗，摒弃陈规陋习，倡导文明新风。
地方行动与政策成效分开记录
-/
def check_1aff33edb91e_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "移风易俗，摒弃陈规陋习，倡导文明新风"⟩
theorem rule_1aff33edb91e_16 (e : Evidence) (f : String → Fact) :
    ((review check_1aff33edb91e_16 e).1 = .recorded ↔
      check_1aff33edb91e_16.verbs ≠ [] ∧ e.scope check_1aff33edb91e_16.context = .yes ∧
      e.sameSubject check_1aff33edb91e_16.subject = .yes ∧
      ∀ v ∈ check_1aff33edb91e_16.verbs, e.measure v check_1aff33edb91e_16.subject = .yes) ∧
    review check_1aff33edb91e_16 {e with outcome := f} = ((review check_1aff33edb91e_16 e).1, f check_1aff33edb91e_16.subject) :=
  ⟨recorded_iff check_1aff33edb91e_16 e, outcome_independent check_1aff33edb91e_16 e f⟩
example : tests check_1aff33edb91e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十八条（节选）　鼓励安装独立式火灾报警器、简易喷水灭火系统。
地方行动与政策成效分开记录
-/
def check_499aab650e6e_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "安装独立式火灾报警器、简易喷水灭火系统"⟩
theorem rule_499aab650e6e_18 (e : Evidence) (f : String → Fact) :
    ((review check_499aab650e6e_18 e).1 = .recorded ↔
      check_499aab650e6e_18.verbs ≠ [] ∧ e.scope check_499aab650e6e_18.context = .yes ∧
      e.sameSubject check_499aab650e6e_18.subject = .yes ∧
      ∀ v ∈ check_499aab650e6e_18.verbs, e.measure v check_499aab650e6e_18.subject = .yes) ∧
    review check_499aab650e6e_18 {e with outcome := f} = ((review check_499aab650e6e_18 e).1, f check_499aab650e6e_18.subject) :=
  ⟨recorded_iff check_499aab650e6e_18 e, outcome_independent check_499aab650e6e_18 e f⟩
example : tests check_499aab650e6e_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第九条（节选）　完善市县联动组织方式，围绕重点产业链，以“揭榜挂帅”等形式加强关键核心技术协同攻关，推动重点技术突破和重大成果产出。
地方行动与政策成效分开记录
-/
def check_84f95c50e780_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "市县联动组织方式，围绕重点产业链，以“揭榜挂帅”等形式加强关键核心技术协同攻关，推动重点技术突破和重大成果产出"⟩
theorem rule_84f95c50e780_9 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_9 e).1 = .recorded ↔
      check_84f95c50e780_9.verbs ≠ [] ∧ e.scope check_84f95c50e780_9.context = .yes ∧
      e.sameSubject check_84f95c50e780_9.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_9.verbs, e.measure v check_84f95c50e780_9.subject = .yes) ∧
    review check_84f95c50e780_9 {e with outcome := f} = ((review check_84f95c50e780_9 e).1, f check_84f95c50e780_9.subject) :=
  ⟨recorded_iff check_84f95c50e780_9 e, outcome_independent check_84f95c50e780_9 e f⟩
example : tests check_84f95c50e780_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十四条（节选）　加大青年科技人才培养力度，在职称评聘、选拔任用、学术评比等方面给予政策支持，探索青年科技人才长周期考核机制。
地方行动与政策成效分开记录
-/
def check_84f95c50e780_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "青年科技人才培养力度，在职称评聘、选拔任用、学术评比等方面给予政策支持，探索青年科技人才长周期考核机制"⟩
theorem rule_84f95c50e780_24 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_24 e).1 = .recorded ↔
      check_84f95c50e780_24.verbs ≠ [] ∧ e.scope check_84f95c50e780_24.context = .yes ∧
      e.sameSubject check_84f95c50e780_24.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_24.verbs, e.measure v check_84f95c50e780_24.subject = .yes) ∧
    review check_84f95c50e780_24 {e with outcome := f} = ((review check_84f95c50e780_24 e).1, f check_84f95c50e780_24.subject) :=
  ⟨recorded_iff check_84f95c50e780_24 e, outcome_independent check_84f95c50e780_24 e f⟩
example : tests check_84f95c50e780_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十八条（节选）　鼓励企业发挥在科技创新中的主体作用。
地方行动与政策成效分开记录
-/
def check_84f95c50e780_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业发挥在科技创新中的主体作用"⟩
theorem rule_84f95c50e780_28 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_28 e).1 = .recorded ↔
      check_84f95c50e780_28.verbs ≠ [] ∧ e.scope check_84f95c50e780_28.context = .yes ∧
      e.sameSubject check_84f95c50e780_28.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_28.verbs, e.measure v check_84f95c50e780_28.subject = .yes) ∧
    review check_84f95c50e780_28 {e with outcome := f} = ((review check_84f95c50e780_28 e).1, f check_84f95c50e780_28.subject) :=
  ⟨recorded_iff check_84f95c50e780_28 e, outcome_independent check_84f95c50e780_28 e f⟩
example : tests check_84f95c50e780_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十一条（节选）　鼓励企业与科研机构、高等学校等成立产业协同创新联合体，共同承担国家、省、市级科技项目，开展技术研发，转化科技成果，提供科技服务，孵化科技企业，集聚高端人才，提升创新能级。
地方行动与政策成效分开记录
-/
def check_84f95c50e780_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业与科研机构、高等学校等成立产业协同创新联合体，共同承担国家、省、市级科技项目，开展技术研发，转化科技成果，提供科技服务，孵化科技企业，集聚高端人才，提升创新能级"⟩
theorem rule_84f95c50e780_31 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_31 e).1 = .recorded ↔
      check_84f95c50e780_31.verbs ≠ [] ∧ e.scope check_84f95c50e780_31.context = .yes ∧
      e.sameSubject check_84f95c50e780_31.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_31.verbs, e.measure v check_84f95c50e780_31.subject = .yes) ∧
    review check_84f95c50e780_31 {e with outcome := f} = ((review check_84f95c50e780_31 e).1, f check_84f95c50e780_31.subject) :=
  ⟨recorded_iff check_84f95c50e780_31 e, outcome_independent check_84f95c50e780_31 e f⟩
example : tests check_84f95c50e780_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五十条（节选）　弘扬追求真理、勇攀高峰的科学精神。
地方行动与政策成效分开记录
-/
def check_84f95c50e780_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "追求真理、勇攀高峰的科学精神"⟩
theorem rule_84f95c50e780_50 (e : Evidence) (f : String → Fact) :
    ((review check_84f95c50e780_50 e).1 = .recorded ↔
      check_84f95c50e780_50.verbs ≠ [] ∧ e.scope check_84f95c50e780_50.context = .yes ∧
      e.sameSubject check_84f95c50e780_50.subject = .yes ∧
      ∀ v ∈ check_84f95c50e780_50.verbs, e.measure v check_84f95c50e780_50.subject = .yes) ∧
    review check_84f95c50e780_50 {e with outcome := f} = ((review check_84f95c50e780_50 e).1, f check_84f95c50e780_50.subject) :=
  ⟨recorded_iff check_84f95c50e780_50 e, outcome_independent check_84f95c50e780_50 e f⟩
example : tests check_84f95c50e780_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十五条（节选）　实行质量管理全过程监测，推进建设工程质量标准化管理。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "质量管理全过程监测，推进建设工程质量标准化管理"⟩
theorem rule_e331550be6ae_15 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_15 e).1 = .recorded ↔
      check_e331550be6ae_15.verbs ≠ [] ∧ e.scope check_e331550be6ae_15.context = .yes ∧
      e.sameSubject check_e331550be6ae_15.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_15.verbs, e.measure v check_e331550be6ae_15.subject = .yes) ∧
    review check_e331550be6ae_15 {e with outcome := f} = ((review check_e331550be6ae_15 e).1, f check_e331550be6ae_15.subject) :=
  ⟨recorded_iff check_e331550be6ae_15 e, outcome_independent check_e331550be6ae_15 e f⟩
example : tests check_e331550be6ae_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十七条（节选）　加快海绵城市建设和地下综合管廊建设。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "海绵城市建设和地下综合管廊建设"⟩
theorem rule_e331550be6ae_17 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_17 e).1 = .recorded ↔
      check_e331550be6ae_17.verbs ≠ [] ∧ e.scope check_e331550be6ae_17.context = .yes ∧
      e.sameSubject check_e331550be6ae_17.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_17.verbs, e.measure v check_e331550be6ae_17.subject = .yes) ∧
    review check_e331550be6ae_17 {e with outcome := f} = ((review check_e331550be6ae_17 e).1, f check_e331550be6ae_17.subject) :=
  ⟨recorded_iff check_e331550be6ae_17 e, outcome_independent check_e331550be6ae_17 e f⟩
example : tests check_e331550be6ae_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十九条（节选）　强化水利工程质量专项巡查，实现全市域水利工程智慧管控全覆盖。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "水利工程质量专项巡查，实现全市域水利工程智慧管控全覆盖"⟩
theorem rule_e331550be6ae_19 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_19 e).1 = .recorded ↔
      check_e331550be6ae_19.verbs ≠ [] ∧ e.scope check_e331550be6ae_19.context = .yes ∧
      e.sameSubject check_e331550be6ae_19.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_19.verbs, e.measure v check_e331550be6ae_19.subject = .yes) ∧
    review check_e331550be6ae_19 {e with outcome := f} = ((review check_e331550be6ae_19 e).1, f check_e331550be6ae_19.subject) :=
  ⟨recorded_iff check_e331550be6ae_19 e, outcome_independent check_e331550be6ae_19 e f⟩
example : tests check_e331550be6ae_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十三条（节选）　优化一站式审批服务，扩展代办、帮办服务范围，推进政务服务综合标准化体系建设。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["优化"], "一站式审批服务，扩展代办、帮办服务范围，推进政务服务综合标准化体系建设"⟩
theorem rule_e331550be6ae_23 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_23 e).1 = .recorded ↔
      check_e331550be6ae_23.verbs ≠ [] ∧ e.scope check_e331550be6ae_23.context = .yes ∧
      e.sameSubject check_e331550be6ae_23.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_23.verbs, e.measure v check_e331550be6ae_23.subject = .yes) ∧
    review check_e331550be6ae_23 {e with outcome := f} = ((review check_e331550be6ae_23 e).1, f check_e331550be6ae_23.subject) :=
  ⟨recorded_iff check_e331550be6ae_23 e, outcome_independent check_e331550be6ae_23 e f⟩
example : tests check_e331550be6ae_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十六条（节选）　扶持小微企业应用质量管理体系认证方法提升质量管理水平。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["扶持"], "小微企业应用质量管理体系认证方法提升质量管理水平"⟩
theorem rule_e331550be6ae_26 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_26 e).1 = .recorded ↔
      check_e331550be6ae_26.verbs ≠ [] ∧ e.scope check_e331550be6ae_26.context = .yes ∧
      e.sameSubject check_e331550be6ae_26.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_26.verbs, e.measure v check_e331550be6ae_26.subject = .yes) ∧
    review check_e331550be6ae_26 {e with outcome := f} = ((review check_e331550be6ae_26 e).1, f check_e331550be6ae_26.subject) :=
  ⟨recorded_iff check_e331550be6ae_26 e, outcome_independent check_e331550be6ae_26 e f⟩
example : tests check_e331550be6ae_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十七条（节选）　加强产品质量检验中心、产业计量测试中心建设，检验、测试达到国内领先水平；
地方行动与政策成效分开记录
-/
def check_e331550be6ae_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "产品质量检验中心、产业计量测试中心建设，检验、测试达到国内领先水平"⟩
theorem rule_e331550be6ae_27 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_27 e).1 = .recorded ↔
      check_e331550be6ae_27.verbs ≠ [] ∧ e.scope check_e331550be6ae_27.context = .yes ∧
      e.sameSubject check_e331550be6ae_27.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_27.verbs, e.measure v check_e331550be6ae_27.subject = .yes) ∧
    review check_e331550be6ae_27 {e with outcome := f} = ((review check_e331550be6ae_27 e).1, f check_e331550be6ae_27.subject) :=
  ⟨recorded_iff check_e331550be6ae_27 e, outcome_independent check_e331550be6ae_27 e f⟩
example : tests check_e331550be6ae_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十一条（节选）　建立知识产权协同创新保护机制，支持企业商标国际注册和国际专利申请，引导企业建立覆盖生产经营各个环节的知识产权创造、保护、运用管理体系，依法开展知识产权出质活动。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "知识产权协同创新保护机制，支持企业商标国际注册和国际专利申请，引导企业建立覆盖生产经营各个环节的知识产权创造、保护、运用管理体系，依法开展知识产权出质活动"⟩
theorem rule_e331550be6ae_31 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_31 e).1 = .recorded ↔
      check_e331550be6ae_31.verbs ≠ [] ∧ e.scope check_e331550be6ae_31.context = .yes ∧
      e.sameSubject check_e331550be6ae_31.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_31.verbs, e.measure v check_e331550be6ae_31.subject = .yes) ∧
    review check_e331550be6ae_31 {e with outcome := f} = ((review check_e331550be6ae_31 e).1, f check_e331550be6ae_31.subject) :=
  ⟨recorded_iff check_e331550be6ae_31 e, outcome_independent check_e331550be6ae_31 e f⟩
example : tests check_e331550be6ae_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十四条（节选）　加强质量文化宣传，开展城市质量节、质量月、消费者权益保护日等宣传活动，建设质量主题公园和中小学质量教育基地等宣传载体。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "质量文化宣传，开展城市质量节、质量月、消费者权益保护日等宣传活动，建设质量主题公园和中小学质量教育基地等宣传载体"⟩
theorem rule_e331550be6ae_34 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_34 e).1 = .recorded ↔
      check_e331550be6ae_34.verbs ≠ [] ∧ e.scope check_e331550be6ae_34.context = .yes ∧
      e.sameSubject check_e331550be6ae_34.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_34.verbs, e.measure v check_e331550be6ae_34.subject = .yes) ∧
    review check_e331550be6ae_34 {e with outcome := f} = ((review check_e331550be6ae_34 e).1, f check_e331550be6ae_34.subject) :=
  ⟨recorded_iff check_e331550be6ae_34 e, outcome_independent check_e331550be6ae_34 e f⟩
example : tests check_e331550be6ae_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十七条（节选）　健全企业质量信用评价体系，完善企业质量信用档案，推进重点领域云端智慧信用监管，依法公布质量信用信息。
地方行动与政策成效分开记录
-/
def check_e331550be6ae_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "企业质量信用评价体系，完善企业质量信用档案，推进重点领域云端智慧信用监管，依法公布质量信用信息"⟩
theorem rule_e331550be6ae_37 (e : Evidence) (f : String → Fact) :
    ((review check_e331550be6ae_37 e).1 = .recorded ↔
      check_e331550be6ae_37.verbs ≠ [] ∧ e.scope check_e331550be6ae_37.context = .yes ∧
      e.sameSubject check_e331550be6ae_37.subject = .yes ∧
      ∀ v ∈ check_e331550be6ae_37.verbs, e.measure v check_e331550be6ae_37.subject = .yes) ∧
    review check_e331550be6ae_37 {e with outcome := f} = ((review check_e331550be6ae_37 e).1, f check_e331550be6ae_37.subject) :=
  ⟨recorded_iff check_e331550be6ae_37 e, outcome_independent check_e331550be6ae_37 e f⟩
example : tests check_e331550be6ae_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
