import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十一条（节选）　海关、海事、金融、税务、公安等部门驻自贸试验区的工作机构，依法履行相关行政管理职责，落实有关自贸试验区的政策措施，支持自贸试验区改革创新工作。
制度和政策行动的记录与成效分核
-/
def check_717d784f77f3_11 : Rule :=
  ⟨"海关、海事、金融、税务、公安等部门驻自贸试验区的工作机构，依法履行相关行政管理职责，", ["落实"], "有关自贸试验区的政策措施，支持自贸试验区改革创新工作"⟩
theorem rule_717d784f77f3_11 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_11 e).1 = .recorded ↔
      check_717d784f77f3_11.verbs ≠ [] ∧ e.scope check_717d784f77f3_11.context = .yes ∧
      e.sameSubject check_717d784f77f3_11.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_11.verbs, e.measure v check_717d784f77f3_11.subject = .yes) ∧
    review check_717d784f77f3_11 {e with outcome := f} = ((review check_717d784f77f3_11 e).1, f check_717d784f77f3_11.subject) :=
  ⟨recorded_iff check_717d784f77f3_11 e, outcome_independent check_717d784f77f3_11 e f⟩
example : tests check_717d784f77f3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十六条（节选）　加快实现自贸试验区与东北其他地区口岸间互通互联，推进东北地区在研发设计、生产销售、物流配送、人才交流、教育培训等方面的协同配合。
制度和政策行动的记录与成效分核
-/
def check_717d784f77f3_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "实现自贸试验区与东北其他地区口岸间互通互联，推进东北地区在研发设计、生产销售、物流配送、人才交流、教育培训等方面的协同配合"⟩
theorem rule_717d784f77f3_36 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_36 e).1 = .recorded ↔
      check_717d784f77f3_36.verbs ≠ [] ∧ e.scope check_717d784f77f3_36.context = .yes ∧
      e.sameSubject check_717d784f77f3_36.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_36.verbs, e.measure v check_717d784f77f3_36.subject = .yes) ∧
    review check_717d784f77f3_36 {e with outcome := f} = ((review check_717d784f77f3_36 e).1, f check_717d784f77f3_36.subject) :=
  ⟨recorded_iff check_717d784f77f3_36 e, outcome_independent check_717d784f77f3_36 e f⟩
example : tests check_717d784f77f3_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第二十七条（节选）　在依法保护森林资源的前提下，鼓励在林下种植中药材。
制度和政策行动的记录与成效分核
-/
def check_83c1cf6cfbdb_27 : Rule :=
  ⟨"在依法保护森林资源的前提下，", ["鼓励"], "在林下种植中药材"⟩
theorem rule_83c1cf6cfbdb_27 (e : Evidence) (f : String → Fact) :
    ((review check_83c1cf6cfbdb_27 e).1 = .recorded ↔
      check_83c1cf6cfbdb_27.verbs ≠ [] ∧ e.scope check_83c1cf6cfbdb_27.context = .yes ∧
      e.sameSubject check_83c1cf6cfbdb_27.subject = .yes ∧
      ∀ v ∈ check_83c1cf6cfbdb_27.verbs, e.measure v check_83c1cf6cfbdb_27.subject = .yes) ∧
    review check_83c1cf6cfbdb_27 {e with outcome := f} = ((review check_83c1cf6cfbdb_27 e).1, f check_83c1cf6cfbdb_27.subject) :=
  ⟨recorded_iff check_83c1cf6cfbdb_27 e, outcome_independent check_83c1cf6cfbdb_27 e f⟩
example : tests check_83c1cf6cfbdb_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三十五条（节选）　省、市、县人民政府利用本地中医药资源优势，推动中医药与养生保健、养老服务、文化、旅游、体育等产业融合发展，开发具有中医药特点的旅游景点和线路、健康产品以及服务项目，推进中医药健康旅游基地、中医药健康养老基地建设。
制度和政策行动的记录与成效分核
-/
def check_83c1cf6cfbdb_35 : Rule :=
  ⟨"省、市、县人民政府利用本地中医药资源优势，", ["推动"], "中医药与养生保健、养老服务、文化、旅游、体育等产业融合发展，开发具有中医药特点的旅游景点和线路、健康产品以及服务项目，推进中医药健康旅游基地、中医药健康养老基地建设"⟩
theorem rule_83c1cf6cfbdb_35 (e : Evidence) (f : String → Fact) :
    ((review check_83c1cf6cfbdb_35 e).1 = .recorded ↔
      check_83c1cf6cfbdb_35.verbs ≠ [] ∧ e.scope check_83c1cf6cfbdb_35.context = .yes ∧
      e.sameSubject check_83c1cf6cfbdb_35.subject = .yes ∧
      ∀ v ∈ check_83c1cf6cfbdb_35.verbs, e.measure v check_83c1cf6cfbdb_35.subject = .yes) ∧
    review check_83c1cf6cfbdb_35 {e with outcome := f} = ((review check_83c1cf6cfbdb_35 e).1, f check_83c1cf6cfbdb_35.subject) :=
  ⟨recorded_iff check_83c1cf6cfbdb_35 e, outcome_independent check_83c1cf6cfbdb_35 e f⟩
example : tests check_83c1cf6cfbdb_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三十七条（节选）　市、县设立义务教育阶段教师培训专项资金，用于义务教育师资培训。
制度和政策行动的记录与成效分核
-/
def check_97cce4475a5f_37 : Rule :=
  ⟨"市、县", ["设立"], "义务教育阶段教师培训专项资金，用于义务教育师资培训"⟩
theorem rule_97cce4475a5f_37 (e : Evidence) (f : String → Fact) :
    ((review check_97cce4475a5f_37 e).1 = .recorded ↔
      check_97cce4475a5f_37.verbs ≠ [] ∧ e.scope check_97cce4475a5f_37.context = .yes ∧
      e.sameSubject check_97cce4475a5f_37.subject = .yes ∧
      ∀ v ∈ check_97cce4475a5f_37.verbs, e.measure v check_97cce4475a5f_37.subject = .yes) ∧
    review check_97cce4475a5f_37 {e with outcome := f} = ((review check_97cce4475a5f_37 e).1, f check_97cce4475a5f_37.subject) :=
  ⟨recorded_iff check_97cce4475a5f_37 e, outcome_independent check_97cce4475a5f_37 e f⟩
example : tests check_97cce4475a5f_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第三十六条（节选）　建立健全农业农村工作干部队伍培养、配备、使用、管理机制，选拔优秀干部充实到农业农村工作干部队伍。
制度和政策行动的记录与成效分核
-/
def check_eb0bbe4c8b6d_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "农业农村工作干部队伍培养、配备、使用、管理机制，选拔优秀干部充实到农业农村工作干部队伍"⟩
theorem rule_eb0bbe4c8b6d_36 (e : Evidence) (f : String → Fact) :
    ((review check_eb0bbe4c8b6d_36 e).1 = .recorded ↔
      check_eb0bbe4c8b6d_36.verbs ≠ [] ∧ e.scope check_eb0bbe4c8b6d_36.context = .yes ∧
      e.sameSubject check_eb0bbe4c8b6d_36.subject = .yes ∧
      ∀ v ∈ check_eb0bbe4c8b6d_36.verbs, e.measure v check_eb0bbe4c8b6d_36.subject = .yes) ∧
    review check_eb0bbe4c8b6d_36 {e with outcome := f} = ((review check_eb0bbe4c8b6d_36 e).1, f check_eb0bbe4c8b6d_36.subject) :=
  ⟨recorded_iff check_eb0bbe4c8b6d_36 e, outcome_independent check_eb0bbe4c8b6d_36 e f⟩
example : tests check_eb0bbe4c8b6d_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十六条（节选）　省人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职和有关部门听取代表审议意见提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_43e1d2b81e64_26 : Rule :=
  ⟨"省人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为代表履职和有关部门听取代表审议意见提供便利和服务"⟩
theorem rule_43e1d2b81e64_26 (e : Evidence) (f : String → Fact) :
    ((review check_43e1d2b81e64_26 e).1 = .recorded ↔
      check_43e1d2b81e64_26.verbs ≠ [] ∧ e.scope check_43e1d2b81e64_26.context = .yes ∧
      e.sameSubject check_43e1d2b81e64_26.subject = .yes ∧
      ∀ v ∈ check_43e1d2b81e64_26.verbs, e.measure v check_43e1d2b81e64_26.subject = .yes) ∧
    review check_43e1d2b81e64_26 {e with outcome := f} = ((review check_43e1d2b81e64_26 e).1, f check_43e1d2b81e64_26.subject) :=
  ⟨recorded_iff check_43e1d2b81e64_26 e, outcome_independent check_43e1d2b81e64_26 e f⟩
example : tests check_43e1d2b81e64_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十七条（节选）　应进行农业资源分类、分区评估，建立农业资源核算体系，并纳入农业及农村经济核算体系。
制度和政策行动的记录与成效分核
-/
def check_fab2807a45f4_17 : Rule :=
  ⟨"应进行农业资源分类、分区评估，", ["建立"], "农业资源核算体系，并纳入农业及农村经济核算体系"⟩
theorem rule_fab2807a45f4_17 (e : Evidence) (f : String → Fact) :
    ((review check_fab2807a45f4_17 e).1 = .recorded ↔
      check_fab2807a45f4_17.verbs ≠ [] ∧ e.scope check_fab2807a45f4_17.context = .yes ∧
      e.sameSubject check_fab2807a45f4_17.subject = .yes ∧
      ∀ v ∈ check_fab2807a45f4_17.verbs, e.measure v check_fab2807a45f4_17.subject = .yes) ∧
    review check_fab2807a45f4_17 {e with outcome := f} = ((review check_fab2807a45f4_17 e).1, f check_fab2807a45f4_17.subject) :=
  ⟨recorded_iff check_fab2807a45f4_17 e, outcome_independent check_fab2807a45f4_17 e f⟩
example : tests check_fab2807a45f4_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十四条（节选）　发展资源节约型农业，充分利用农业气候资源，推广农业资源综合利用和加工技术，推广太阳能、风能和生物能等能源利用技术，推广农业生产空间利用和有机废物循环利用技术。
制度和政策行动的记录与成效分核
-/
def check_fab2807a45f4_24 : Rule :=
  ⟨"发展资源节约型农业，充分利用农业气候资源，", ["推广"], "农业资源综合利用和加工技术，推广太阳能、风能和生物能等能源利用技术，推广农业生产空间利用和有机废物循环利用技术"⟩
theorem rule_fab2807a45f4_24 (e : Evidence) (f : String → Fact) :
    ((review check_fab2807a45f4_24 e).1 = .recorded ↔
      check_fab2807a45f4_24.verbs ≠ [] ∧ e.scope check_fab2807a45f4_24.context = .yes ∧
      e.sameSubject check_fab2807a45f4_24.subject = .yes ∧
      ∀ v ∈ check_fab2807a45f4_24.verbs, e.measure v check_fab2807a45f4_24.subject = .yes) ∧
    review check_fab2807a45f4_24 {e with outcome := f} = ((review check_fab2807a45f4_24 e).1, f check_fab2807a45f4_24.subject) :=
  ⟨recorded_iff check_fab2807a45f4_24 e, outcome_independent check_fab2807a45f4_24 e f⟩
example : tests check_fab2807a45f4_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第七条（节选）　合理利用化石以及化石保护区，开展化石的科学研究、科普教育以及相关旅游项目等活动。
制度和政策行动的记录与成效分核
-/
def check_936531c486b1_7 : Rule :=
  ⟨"合理利用化石以及化石保护区，", ["开展"], "化石的科学研究、科普教育以及相关旅游项目等活动"⟩
theorem rule_936531c486b1_7 (e : Evidence) (f : String → Fact) :
    ((review check_936531c486b1_7 e).1 = .recorded ↔
      check_936531c486b1_7.verbs ≠ [] ∧ e.scope check_936531c486b1_7.context = .yes ∧
      e.sameSubject check_936531c486b1_7.subject = .yes ∧
      ∀ v ∈ check_936531c486b1_7.verbs, e.measure v check_936531c486b1_7.subject = .yes) ∧
    review check_936531c486b1_7 {e with outcome := f} = ((review check_936531c486b1_7 e).1, f check_936531c486b1_7.subject) :=
  ⟨recorded_iff check_936531c486b1_7 e, outcome_independent check_936531c486b1_7 e f⟩
example : tests check_936531c486b1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民代表大会常务委员会依法开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，实行有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
制度和政策行动的记录与成效分核
-/
def check_21c4442da8a2_4 : Rule :=
  ⟨"省、市、县（含县级市、区，下同）人民代表大会常务委员会依法", ["开展"], "备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，实行有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一"⟩
theorem rule_21c4442da8a2_4 (e : Evidence) (f : String → Fact) :
    ((review check_21c4442da8a2_4 e).1 = .recorded ↔
      check_21c4442da8a2_4.verbs ≠ [] ∧ e.scope check_21c4442da8a2_4.context = .yes ∧
      e.sameSubject check_21c4442da8a2_4.subject = .yes ∧
      ∀ v ∈ check_21c4442da8a2_4.verbs, e.measure v check_21c4442da8a2_4.subject = .yes) ∧
    review check_21c4442da8a2_4 {e with outcome := f} = ((review check_21c4442da8a2_4 e).1, f check_21c4442da8a2_4.subject) :=
  ⟨recorded_iff check_21c4442da8a2_4 e, outcome_independent check_21c4442da8a2_4 e f⟩
example : tests check_21c4442da8a2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十二条（节选）　教育行政部门应采取择优保送办法，鼓励中学优秀毕业生进入师范院校学习。
制度和政策行动的记录与成效分核
-/
def check_1f943f699e04_12 : Rule :=
  ⟨"教育行政部门应采取择优保送办法，", ["鼓励"], "中学优秀毕业生进入师范院校学习"⟩
theorem rule_1f943f699e04_12 (e : Evidence) (f : String → Fact) :
    ((review check_1f943f699e04_12 e).1 = .recorded ↔
      check_1f943f699e04_12.verbs ≠ [] ∧ e.scope check_1f943f699e04_12.context = .yes ∧
      e.sameSubject check_1f943f699e04_12.subject = .yes ∧
      ∀ v ∈ check_1f943f699e04_12.verbs, e.measure v check_1f943f699e04_12.subject = .yes) ∧
    review check_1f943f699e04_12 {e with outcome := f} = ((review check_1f943f699e04_12 e).1, f check_1f943f699e04_12.subject) :=
  ⟨recorded_iff check_1f943f699e04_12 e, outcome_independent check_1f943f699e04_12 e f⟩
example : tests check_1f943f699e04_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第七条（节选）　坚持经济建设和社会发展依靠科学技术，科学技术工作面向经济建设和社会发展的方针，不断提高我省劳动生产率和经济效益。
制度和政策行动的记录与成效分核
-/
def check_6624395082bc_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "经济建设和社会发展依靠科学技术，科学技术工作面向经济建设和社会发展的方针，不断提高我省劳动生产率和经济效益"⟩
theorem rule_6624395082bc_7 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_7 e).1 = .recorded ↔
      check_6624395082bc_7.verbs ≠ [] ∧ e.scope check_6624395082bc_7.context = .yes ∧
      e.sameSubject check_6624395082bc_7.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_7.verbs, e.measure v check_6624395082bc_7.subject = .yes) ∧
    review check_6624395082bc_7 {e with outcome := f} = ((review check_6624395082bc_7 e).1, f check_6624395082bc_7.subject) :=
  ⟨recorded_iff check_6624395082bc_7 e, outcome_independent check_6624395082bc_7 e f⟩
example : tests check_6624395082bc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第五条（节选）　招标代理机构受招标人指使，限制或者排斥潜在投标人，对潜在投标人实行歧视待遇，限制投标人之间竞争；
制度和政策行动的记录与成效分核
-/
def check_57b5101e62f8_5 : Rule :=
  ⟨"招标代理机构受招标人指使，限制或者排斥潜在投标人，对潜在投标人", ["实行"], "歧视待遇，限制投标人之间竞争"⟩
theorem rule_57b5101e62f8_5 (e : Evidence) (f : String → Fact) :
    ((review check_57b5101e62f8_5 e).1 = .recorded ↔
      check_57b5101e62f8_5.verbs ≠ [] ∧ e.scope check_57b5101e62f8_5.context = .yes ∧
      e.sameSubject check_57b5101e62f8_5.subject = .yes ∧
      ∀ v ∈ check_57b5101e62f8_5.verbs, e.measure v check_57b5101e62f8_5.subject = .yes) ∧
    review check_57b5101e62f8_5 {e with outcome := f} = ((review check_57b5101e62f8_5 e).1, f check_57b5101e62f8_5.subject) :=
  ⟨recorded_iff check_57b5101e62f8_5 e, outcome_independent check_57b5101e62f8_5 e f⟩
example : tests check_57b5101e62f8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第八条（节选）　县以上人民代表大会及其常务委员会和乡人民代表大会，依法加强监督，保障村民委员会选举工作顺利进行。
制度和政策行动的记录与成效分核
-/
def check_444f7ceef8f3_8 : Rule :=
  ⟨"县以上人民代表大会及其常务委员会和乡人民代表大会，依法", ["加强"], "监督，保障村民委员会选举工作顺利进行"⟩
theorem rule_444f7ceef8f3_8 (e : Evidence) (f : String → Fact) :
    ((review check_444f7ceef8f3_8 e).1 = .recorded ↔
      check_444f7ceef8f3_8.verbs ≠ [] ∧ e.scope check_444f7ceef8f3_8.context = .yes ∧
      e.sameSubject check_444f7ceef8f3_8.subject = .yes ∧
      ∀ v ∈ check_444f7ceef8f3_8.verbs, e.measure v check_444f7ceef8f3_8.subject = .yes) ∧
    review check_444f7ceef8f3_8 {e with outcome := f} = ((review check_444f7ceef8f3_8 e).1, f check_444f7ceef8f3_8.subject) :=
  ⟨recorded_iff check_444f7ceef8f3_8 e, outcome_independent check_444f7ceef8f3_8 e f⟩
example : tests check_444f7ceef8f3_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第四条（节选）　水产苗种管理坚持保护与发展并重原则，保持生物多样性，积极发展名特优水产品种。
制度和政策行动的记录与成效分核
-/
def check_24cfc3f36006_4 : Rule :=
  ⟨"水产苗种管理", ["坚持"], "保护与发展并重原则，保持生物多样性，积极发展名特优水产品种"⟩
theorem rule_24cfc3f36006_4 (e : Evidence) (f : String → Fact) :
    ((review check_24cfc3f36006_4 e).1 = .recorded ↔
      check_24cfc3f36006_4.verbs ≠ [] ∧ e.scope check_24cfc3f36006_4.context = .yes ∧
      e.sameSubject check_24cfc3f36006_4.subject = .yes ∧
      ∀ v ∈ check_24cfc3f36006_4.verbs, e.measure v check_24cfc3f36006_4.subject = .yes) ∧
    review check_24cfc3f36006_4 {e with outcome := f} = ((review check_24cfc3f36006_4 e).1, f check_24cfc3f36006_4.subject) :=
  ⟨recorded_iff check_24cfc3f36006_4 e, outcome_independent check_24cfc3f36006_4 e f⟩
example : tests check_24cfc3f36006_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第十三条（节选）　水产苗种生产实行许可制度。
制度和政策行动的记录与成效分核
-/
def check_24cfc3f36006_13 : Rule :=
  ⟨"水产苗种生产", ["实行"], "许可制度"⟩
theorem rule_24cfc3f36006_13 (e : Evidence) (f : String → Fact) :
    ((review check_24cfc3f36006_13 e).1 = .recorded ↔
      check_24cfc3f36006_13.verbs ≠ [] ∧ e.scope check_24cfc3f36006_13.context = .yes ∧
      e.sameSubject check_24cfc3f36006_13.subject = .yes ∧
      ∀ v ∈ check_24cfc3f36006_13.verbs, e.measure v check_24cfc3f36006_13.subject = .yes) ∧
    review check_24cfc3f36006_13 {e with outcome := f} = ((review check_24cfc3f36006_13 e).1, f check_24cfc3f36006_13.subject) :=
  ⟨recorded_iff check_24cfc3f36006_13 e, outcome_independent check_24cfc3f36006_13 e f⟩
example : tests check_24cfc3f36006_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第二十五条（节选）　鼓励吸毒人员自行前往具有资质的戒毒医疗机构、强制隔离戒毒场所或者戒毒康复场所接受戒毒治疗。
制度和政策行动的记录与成效分核
-/
def check_cb6b65fc9be5_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "吸毒人员自行前往具有资质的戒毒医疗机构、强制隔离戒毒场所或者戒毒康复场所接受戒毒治疗"⟩
theorem rule_cb6b65fc9be5_25 (e : Evidence) (f : String → Fact) :
    ((review check_cb6b65fc9be5_25 e).1 = .recorded ↔
      check_cb6b65fc9be5_25.verbs ≠ [] ∧ e.scope check_cb6b65fc9be5_25.context = .yes ∧
      e.sameSubject check_cb6b65fc9be5_25.subject = .yes ∧
      ∀ v ∈ check_cb6b65fc9be5_25.verbs, e.measure v check_cb6b65fc9be5_25.subject = .yes) ∧
    review check_cb6b65fc9be5_25 {e with outcome := f} = ((review check_cb6b65fc9be5_25 e).1, f check_cb6b65fc9be5_25.subject) :=
  ⟨recorded_iff check_cb6b65fc9be5_25 e, outcome_independent check_cb6b65fc9be5_25 e f⟩
example : tests check_cb6b65fc9be5_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十八条（节选）　在有效治理和严格保护的基础上，鼓励公民、法人和其他组织依法开发沙地资源，种植沙生林果、沙生药材、固沙牧草等沙生经济作物，发展沙地旱作农业、设施农业、养殖业、林业、农林产品加工业和生态旅游，促进沙化土地所在地区生态环境的改善和经济发展。
制度和政策行动的记录与成效分核
-/
def check_d260a09f575a_28 : Rule :=
  ⟨"在有效治理和严格保护的基础上，", ["鼓励"], "公民、法人和其他组织依法开发沙地资源，种植沙生林果、沙生药材、固沙牧草等沙生经济作物，发展沙地旱作农业、设施农业、养殖业、林业、农林产品加工业和生态旅游，促进沙化土地所在地区生态环境的改善和经济发展"⟩
theorem rule_d260a09f575a_28 (e : Evidence) (f : String → Fact) :
    ((review check_d260a09f575a_28 e).1 = .recorded ↔
      check_d260a09f575a_28.verbs ≠ [] ∧ e.scope check_d260a09f575a_28.context = .yes ∧
      e.sameSubject check_d260a09f575a_28.subject = .yes ∧
      ∀ v ∈ check_d260a09f575a_28.verbs, e.measure v check_d260a09f575a_28.subject = .yes) ∧
    review check_d260a09f575a_28 {e with outcome := f} = ((review check_d260a09f575a_28 e).1, f check_d260a09f575a_28.subject) :=
  ⟨recorded_iff check_d260a09f575a_28 e, outcome_independent check_d260a09f575a_28 e f⟩
example : tests check_d260a09f575a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十六条（节选）　所有风景名胜区，都要设置必要的卫生设施，加强卫生管理；
制度和政策行动的记录与成效分核
-/
def check_0fb4fa168b77_16 : Rule :=
  ⟨"所有风景名胜区，都要设置必要的卫生设施，", ["加强"], "卫生管理"⟩
theorem rule_0fb4fa168b77_16 (e : Evidence) (f : String → Fact) :
    ((review check_0fb4fa168b77_16 e).1 = .recorded ↔
      check_0fb4fa168b77_16.verbs ≠ [] ∧ e.scope check_0fb4fa168b77_16.context = .yes ∧
      e.sameSubject check_0fb4fa168b77_16.subject = .yes ∧
      ∀ v ∈ check_0fb4fa168b77_16.verbs, e.measure v check_0fb4fa168b77_16.subject = .yes) ∧
    review check_0fb4fa168b77_16 {e with outcome := f} = ((review check_0fb4fa168b77_16 e).1, f check_0fb4fa168b77_16.subject) :=
  ⟨recorded_iff check_0fb4fa168b77_16 e, outcome_independent check_0fb4fa168b77_16 e f⟩
example : tests check_0fb4fa168b77_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第三条（节选）　食品安全工作实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度，落实食品生产经营者主体责任、政府属地管理责任、部门监管责任和行业自律责任。
制度和政策行动的记录与成效分核
-/
def check_7eb974fe22eb_3 : Rule :=
  ⟨"食品安全工作", ["实行"], "预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度，落实食品生产经营者主体责任、政府属地管理责任、部门监管责任和行业自律责任"⟩
theorem rule_7eb974fe22eb_3 (e : Evidence) (f : String → Fact) :
    ((review check_7eb974fe22eb_3 e).1 = .recorded ↔
      check_7eb974fe22eb_3.verbs ≠ [] ∧ e.scope check_7eb974fe22eb_3.context = .yes ∧
      e.sameSubject check_7eb974fe22eb_3.subject = .yes ∧
      ∀ v ∈ check_7eb974fe22eb_3.verbs, e.measure v check_7eb974fe22eb_3.subject = .yes) ∧
    review check_7eb974fe22eb_3 {e with outcome := f} = ((review check_7eb974fe22eb_3 e).1, f check_7eb974fe22eb_3.subject) :=
  ⟨recorded_iff check_7eb974fe22eb_3 e, outcome_independent check_7eb974fe22eb_3 e f⟩
example : tests check_7eb974fe22eb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
