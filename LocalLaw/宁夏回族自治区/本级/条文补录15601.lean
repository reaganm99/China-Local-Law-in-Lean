import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第八条（节选）　鼓励和支持社会力量投资、捐赠、资助中医药事业发展。
同一事项的两项地方行动记录
-/
def check_76a53ed93c63_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量投资、捐赠、资助中医药事业发展"⟩
theorem rule_76a53ed93c63_8 (e : Evidence) (f : String → Fact) :
    ((review check_76a53ed93c63_8 e).1 = .recorded ↔
      check_76a53ed93c63_8.verbs ≠ [] ∧ e.scope check_76a53ed93c63_8.context = .yes ∧
      e.sameSubject check_76a53ed93c63_8.subject = .yes ∧
      ∀ v ∈ check_76a53ed93c63_8.verbs, e.measure v check_76a53ed93c63_8.subject = .yes) ∧
    review check_76a53ed93c63_8 {e with outcome := f} = ((review check_76a53ed93c63_8 e).1, f check_76a53ed93c63_8.subject) :=
  ⟨recorded_iff check_76a53ed93c63_8 e, outcome_independent check_76a53ed93c63_8 e f⟩
example : tests check_76a53ed93c63_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十五条（节选）　支持中医医疗机构牵头组建或者参与医疗联合体建设，提升中医药服务能力。
地方行动与政策成效分开记录
-/
def check_76a53ed93c63_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中医医疗机构牵头组建或者参与医疗联合体建设，提升中医药服务能力"⟩
theorem rule_76a53ed93c63_15 (e : Evidence) (f : String → Fact) :
    ((review check_76a53ed93c63_15 e).1 = .recorded ↔
      check_76a53ed93c63_15.verbs ≠ [] ∧ e.scope check_76a53ed93c63_15.context = .yes ∧
      e.sameSubject check_76a53ed93c63_15.subject = .yes ∧
      ∀ v ∈ check_76a53ed93c63_15.verbs, e.measure v check_76a53ed93c63_15.subject = .yes) ∧
    review check_76a53ed93c63_15 {e with outcome := f} = ((review check_76a53ed93c63_15 e).1, f check_76a53ed93c63_15.subject) :=
  ⟨recorded_iff check_76a53ed93c63_15 e, outcome_independent check_76a53ed93c63_15 e f⟩
example : tests check_76a53ed93c63_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二十二条（节选）　支持医疗机构开展中医药健康咨询、健康评估、干预调理、随访管理等治未病服务，鼓励家庭医生提供中医治未病签约服务。
地方行动与政策成效分开记录
-/
def check_76a53ed93c63_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "医疗机构开展中医药健康咨询、健康评估、干预调理、随访管理等治未病服务，鼓励家庭医生提供中医治未病签约服务"⟩
theorem rule_76a53ed93c63_22 (e : Evidence) (f : String → Fact) :
    ((review check_76a53ed93c63_22 e).1 = .recorded ↔
      check_76a53ed93c63_22.verbs ≠ [] ∧ e.scope check_76a53ed93c63_22.context = .yes ∧
      e.sameSubject check_76a53ed93c63_22.subject = .yes ∧
      ∀ v ∈ check_76a53ed93c63_22.verbs, e.measure v check_76a53ed93c63_22.subject = .yes) ∧
    review check_76a53ed93c63_22 {e with outcome := f} = ((review check_76a53ed93c63_22 e).1, f check_76a53ed93c63_22.subject) :=
  ⟨recorded_iff check_76a53ed93c63_22 e, outcome_independent check_76a53ed93c63_22 e f⟩
example : tests check_76a53ed93c63_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十二条（节选）　鼓励中医药科学技术成果参评科学技术奖。
地方行动与政策成效分开记录
-/
def check_76a53ed93c63_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "中医药科学技术成果参评科学技术奖"⟩
theorem rule_76a53ed93c63_42 (e : Evidence) (f : String → Fact) :
    ((review check_76a53ed93c63_42 e).1 = .recorded ↔
      check_76a53ed93c63_42.verbs ≠ [] ∧ e.scope check_76a53ed93c63_42.context = .yes ∧
      e.sameSubject check_76a53ed93c63_42.subject = .yes ∧
      ∀ v ∈ check_76a53ed93c63_42.verbs, e.measure v check_76a53ed93c63_42.subject = .yes) ∧
    review check_76a53ed93c63_42 {e with outcome := f} = ((review check_76a53ed93c63_42 e).1, f check_76a53ed93c63_42.subject) :=
  ⟨recorded_iff check_76a53ed93c63_42 e, outcome_independent check_76a53ed93c63_42 e f⟩
example : tests check_76a53ed93c63_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十七条（节选）　支持医疗机构、科研机构、高等院校等开展中医药学术、人才培养、健康服务、文化传播等领域的国内国际交流与合作。
地方行动与政策成效分开记录
-/
def check_76a53ed93c63_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "医疗机构、科研机构、高等院校等开展中医药学术、人才培养、健康服务、文化传播等领域的国内国际交流与合作"⟩
theorem rule_76a53ed93c63_47 (e : Evidence) (f : String → Fact) :
    ((review check_76a53ed93c63_47 e).1 = .recorded ↔
      check_76a53ed93c63_47.verbs ≠ [] ∧ e.scope check_76a53ed93c63_47.context = .yes ∧
      e.sameSubject check_76a53ed93c63_47.subject = .yes ∧
      ∀ v ∈ check_76a53ed93c63_47.verbs, e.measure v check_76a53ed93c63_47.subject = .yes) ∧
    review check_76a53ed93c63_47 {e with outcome := f} = ((review check_76a53ed93c63_47 e).1, f check_76a53ed93c63_47.subject) :=
  ⟨recorded_iff check_76a53ed93c63_47 e, outcome_independent check_76a53ed93c63_47 e f⟩
example : tests check_76a53ed93c63_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第二十七条（节选）　自治区建立健全乡村人才振兴长效机制，完善人才培养、引进、管理、激励制度，培育本土人才，引导城市人才下乡，推动教育科技、医疗卫生、经营管理、法律、公共文化、社会工作等专业人才服务乡村，打造懂农业、爱农村、爱农民的乡村人才队伍，保障乡村人才在工资待遇、社会保障和职业发展等方面的合法权益。
地方行动与政策成效分开记录
-/
def check_c19e42ea53c4_27 : Rule :=
  ⟨"自治区", ["建立健全"], "乡村人才振兴长效机制，完善人才培养、引进、管理、激励制度，培育本土人才，引导城市人才下乡，推动教育科技、医疗卫生、经营管理、法律、公共文化、社会工作等专业人才服务乡村，打造懂农业、爱农村、爱农民的乡村人才队伍，保障乡村人才在工资待遇、社会保障和职业发展等方面的合法权益"⟩
theorem rule_c19e42ea53c4_27 (e : Evidence) (f : String → Fact) :
    ((review check_c19e42ea53c4_27 e).1 = .recorded ↔
      check_c19e42ea53c4_27.verbs ≠ [] ∧ e.scope check_c19e42ea53c4_27.context = .yes ∧
      e.sameSubject check_c19e42ea53c4_27.subject = .yes ∧
      ∀ v ∈ check_c19e42ea53c4_27.verbs, e.measure v check_c19e42ea53c4_27.subject = .yes) ∧
    review check_c19e42ea53c4_27 {e with outcome := f} = ((review check_c19e42ea53c4_27 e).1, f check_c19e42ea53c4_27.subject) :=
  ⟨recorded_iff check_c19e42ea53c4_27 e, outcome_independent check_c19e42ea53c4_27 e f⟩
example : tests check_c19e42ea53c4_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十条（节选）　鼓励、支持发展滴灌喷灌、地膜覆盖等节水技术和设备，提高农业用水效率。
同一事项的两项地方行动记录
-/
def check_c19e42ea53c4_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "发展滴灌喷灌、地膜覆盖等节水技术和设备，提高农业用水效率"⟩
theorem rule_c19e42ea53c4_40 (e : Evidence) (f : String → Fact) :
    ((review check_c19e42ea53c4_40 e).1 = .recorded ↔
      check_c19e42ea53c4_40.verbs ≠ [] ∧ e.scope check_c19e42ea53c4_40.context = .yes ∧
      e.sameSubject check_c19e42ea53c4_40.subject = .yes ∧
      ∀ v ∈ check_c19e42ea53c4_40.verbs, e.measure v check_c19e42ea53c4_40.subject = .yes) ∧
    review check_c19e42ea53c4_40 {e with outcome := f} = ((review check_c19e42ea53c4_40 e).1, f check_c19e42ea53c4_40.subject) :=
  ⟨recorded_iff check_c19e42ea53c4_40 e, outcome_independent check_c19e42ea53c4_40 e f⟩
example : tests check_c19e42ea53c4_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四十四条（节选）　自治区建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，建设充满活力、和谐有序的善治乡村。
地方行动与政策成效分开记录
-/
def check_c19e42ea53c4_44 : Rule :=
  ⟨"自治区", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，建设充满活力、和谐有序的善治乡村"⟩
theorem rule_c19e42ea53c4_44 (e : Evidence) (f : String → Fact) :
    ((review check_c19e42ea53c4_44 e).1 = .recorded ↔
      check_c19e42ea53c4_44.verbs ≠ [] ∧ e.scope check_c19e42ea53c4_44.context = .yes ∧
      e.sameSubject check_c19e42ea53c4_44.subject = .yes ∧
      ∀ v ∈ check_c19e42ea53c4_44.verbs, e.measure v check_c19e42ea53c4_44.subject = .yes) ∧
    review check_c19e42ea53c4_44 {e with outcome := f} = ((review check_c19e42ea53c4_44 e).1, f check_c19e42ea53c4_44.subject) :=
  ⟨recorded_iff check_c19e42ea53c4_44 e, outcome_independent check_c19e42ea53c4_44 e f⟩
example : tests check_c19e42ea53c4_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二条（节选）　自治区人民代表大会坚持党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，实行民主集中制原则，充分发扬民主、集体行使职权。
地方行动与政策成效分开记录
-/
def check_86c365e18969_2 : Rule :=
  ⟨"自治区人民代表大会", ["坚持"], "党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，实行民主集中制原则，充分发扬民主、集体行使职权"⟩
theorem rule_86c365e18969_2 (e : Evidence) (f : String → Fact) :
    ((review check_86c365e18969_2 e).1 = .recorded ↔
      check_86c365e18969_2.verbs ≠ [] ∧ e.scope check_86c365e18969_2.context = .yes ∧
      e.sameSubject check_86c365e18969_2.subject = .yes ∧
      ∀ v ∈ check_86c365e18969_2.verbs, e.measure v check_86c365e18969_2.subject = .yes) ∧
    review check_86c365e18969_2 {e with outcome := f} = ((review check_86c365e18969_2 e).1, f check_86c365e18969_2.subject) :=
  ⟨recorded_iff check_86c365e18969_2 e, outcome_independent check_86c365e18969_2 e f⟩
example : tests check_86c365e18969_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十四条（节选）　鼓励和支持人民调解委员会的设立单位为人民调解员购买人身意外伤害保险。
同一事项的两项地方行动记录
-/
def check_ccf5c4647fde_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "人民调解委员会的设立单位为人民调解员购买人身意外伤害保险"⟩
theorem rule_ccf5c4647fde_34 (e : Evidence) (f : String → Fact) :
    ((review check_ccf5c4647fde_34 e).1 = .recorded ↔
      check_ccf5c4647fde_34.verbs ≠ [] ∧ e.scope check_ccf5c4647fde_34.context = .yes ∧
      e.sameSubject check_ccf5c4647fde_34.subject = .yes ∧
      ∀ v ∈ check_ccf5c4647fde_34.verbs, e.measure v check_ccf5c4647fde_34.subject = .yes) ∧
    review check_ccf5c4647fde_34 {e with outcome := f} = ((review check_ccf5c4647fde_34 e).1, f check_ccf5c4647fde_34.subject) :=
  ⟨recorded_iff check_ccf5c4647fde_34 e, outcome_independent check_ccf5c4647fde_34 e f⟩
example : tests check_ccf5c4647fde_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十六条（节选）　自治区建立政府与市场相结合的竞技体育发展模式，优化竞技体育项目布局，鼓励运动员提高运动技术水平，在体育竞赛中创造优异成绩。
地方行动与政策成效分开记录
-/
def check_d998ad322815_26 : Rule :=
  ⟨"自治区", ["建立"], "政府与市场相结合的竞技体育发展模式，优化竞技体育项目布局，鼓励运动员提高运动技术水平，在体育竞赛中创造优异成绩"⟩
theorem rule_d998ad322815_26 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_26 e).1 = .recorded ↔
      check_d998ad322815_26.verbs ≠ [] ∧ e.scope check_d998ad322815_26.context = .yes ∧
      e.sameSubject check_d998ad322815_26.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_26.verbs, e.measure v check_d998ad322815_26.subject = .yes) ∧
    review check_d998ad322815_26 {e with outcome := f} = ((review check_d998ad322815_26 e).1, f check_d998ad322815_26.subject) :=
  ⟨recorded_iff check_d998ad322815_26 e, outcome_independent check_d998ad322815_26 e f⟩
example : tests check_d998ad322815_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十二条（节选）　鼓励引进国内外高水平运动员、教练员、裁判员等体育专业人才，以及体育产业、体育科研、运动医学等领域专业人才，支持普通高等学校发展体育专业教育，加强体育专业人才队伍建设。
地方行动与政策成效分开记录
-/
def check_d998ad322815_52 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "引进国内外高水平运动员、教练员、裁判员等体育专业人才，以及体育产业、体育科研、运动医学等领域专业人才，支持普通高等学校发展体育专业教育，加强体育专业人才队伍建设"⟩
theorem rule_d998ad322815_52 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_52 e).1 = .recorded ↔
      check_d998ad322815_52.verbs ≠ [] ∧ e.scope check_d998ad322815_52.context = .yes ∧
      e.sameSubject check_d998ad322815_52.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_52.verbs, e.measure v check_d998ad322815_52.subject = .yes) ∧
    review check_d998ad322815_52 {e with outcome := f} = ((review check_d998ad322815_52 e).1, f check_d998ad322815_52.subject) :=
  ⟨recorded_iff check_d998ad322815_52 e, outcome_independent check_d998ad322815_52 e f⟩
example : tests check_d998ad322815_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十五条（节选）　鼓励和支持车站、机场、宾馆、商场、银行、医院、公园、景区、体育场馆等场所，设立书架、报刊栏、电子阅读屏、移动图书馆等自助阅读设施或者提供数字阅读服务，方便公众就近阅读。
同一事项的两项地方行动记录
-/
def check_3627bc34ca93_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "车站、机场、宾馆、商场、银行、医院、公园、景区、体育场馆等场所，设立书架、报刊栏、电子阅读屏、移动图书馆等自助阅读设施或者提供数字阅读服务，方便公众就近阅读"⟩
theorem rule_3627bc34ca93_15 (e : Evidence) (f : String → Fact) :
    ((review check_3627bc34ca93_15 e).1 = .recorded ↔
      check_3627bc34ca93_15.verbs ≠ [] ∧ e.scope check_3627bc34ca93_15.context = .yes ∧
      e.sameSubject check_3627bc34ca93_15.subject = .yes ∧
      ∀ v ∈ check_3627bc34ca93_15.verbs, e.measure v check_3627bc34ca93_15.subject = .yes) ∧
    review check_3627bc34ca93_15 {e with outcome := f} = ((review check_3627bc34ca93_15 e).1, f check_3627bc34ca93_15.subject) :=
  ⟨recorded_iff check_3627bc34ca93_15 e, outcome_independent check_3627bc34ca93_15 e f⟩
example : tests check_3627bc34ca93_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十七条（节选）　支持高等学校、中等职业学校和培训机构，设置老年医学、康复、护理、社会工作等养老服务相关专业或者培训项目，在养老机构设立实习基地，培养养老服务专业人才。
地方行动与政策成效分开记录
-/
def check_89febef5e369_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等学校、中等职业学校和培训机构，设置老年医学、康复、护理、社会工作等养老服务相关专业或者培训项目，在养老机构设立实习基地，培养养老服务专业人才"⟩
theorem rule_89febef5e369_37 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_37 e).1 = .recorded ↔
      check_89febef5e369_37.verbs ≠ [] ∧ e.scope check_89febef5e369_37.context = .yes ∧
      e.sameSubject check_89febef5e369_37.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_37.verbs, e.measure v check_89febef5e369_37.subject = .yes) ∧
    review check_89febef5e369_37 {e with outcome := f} = ((review check_89febef5e369_37 e).1, f check_89febef5e369_37.subject) :=
  ⟨recorded_iff check_89febef5e369_37 e, outcome_independent check_89febef5e369_37 e f⟩
example : tests check_89febef5e369_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十四条（节选）　推进政府购买兽医社会化服务，保证购买服务经费投入。
地方行动与政策成效分开记录
-/
def check_4a2c796ccf81_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "政府购买兽医社会化服务，保证购买服务经费投入"⟩
theorem rule_4a2c796ccf81_14 (e : Evidence) (f : String → Fact) :
    ((review check_4a2c796ccf81_14 e).1 = .recorded ↔
      check_4a2c796ccf81_14.verbs ≠ [] ∧ e.scope check_4a2c796ccf81_14.context = .yes ∧
      e.sameSubject check_4a2c796ccf81_14.subject = .yes ∧
      ∀ v ∈ check_4a2c796ccf81_14.verbs, e.measure v check_4a2c796ccf81_14.subject = .yes) ∧
    review check_4a2c796ccf81_14 {e with outcome := f} = ((review check_4a2c796ccf81_14 e).1, f check_4a2c796ccf81_14.subject) :=
  ⟨recorded_iff check_4a2c796ccf81_14 e, outcome_independent check_4a2c796ccf81_14 e f⟩
example : tests check_4a2c796ccf81_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十二条（节选）　自治区采取措施，加强回族医药文献、秘方、验方的保护、挖掘、整理、开发和利用；
地方行动与政策成效分开记录
-/
def check_b10012f1c9bd_22 : Rule :=
  ⟨"自治区", ["采取"], "措施，加强回族医药文献、秘方、验方的保护、挖掘、整理、开发和利用"⟩
theorem rule_b10012f1c9bd_22 (e : Evidence) (f : String → Fact) :
    ((review check_b10012f1c9bd_22 e).1 = .recorded ↔
      check_b10012f1c9bd_22.verbs ≠ [] ∧ e.scope check_b10012f1c9bd_22.context = .yes ∧
      e.sameSubject check_b10012f1c9bd_22.subject = .yes ∧
      ∀ v ∈ check_b10012f1c9bd_22.verbs, e.measure v check_b10012f1c9bd_22.subject = .yes) ∧
    review check_b10012f1c9bd_22 {e with outcome := f} = ((review check_b10012f1c9bd_22 e).1, f check_b10012f1c9bd_22.subject) :=
  ⟨recorded_iff check_b10012f1c9bd_22 e, outcome_independent check_b10012f1c9bd_22 e f⟩
example : tests check_b10012f1c9bd_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第八条（节选）　自治区人民政府司法行政部门与公安机关、检察机关、国家安全机关、监察机关、审判机关等办案机关（以下统称办案机关）以及有关部门建立司法鉴定工作衔接协调机制，研究解决司法鉴定中的重大问题，完善信息交流和情况通报制度，推动部门间信息化管理平台对接和数据共享。
地方行动与政策成效分开记录
-/
def check_9325cd749710_8 : Rule :=
  ⟨"自治区人民政府司法行政部门与公安机关、检察机关、国家安全机关、监察机关、审判机关等办案机关（以下统称办案机关）以及有关部门", ["建立"], "司法鉴定工作衔接协调机制，研究解决司法鉴定中的重大问题，完善信息交流和情况通报制度，推动部门间信息化管理平台对接和数据共享"⟩
theorem rule_9325cd749710_8 (e : Evidence) (f : String → Fact) :
    ((review check_9325cd749710_8 e).1 = .recorded ↔
      check_9325cd749710_8.verbs ≠ [] ∧ e.scope check_9325cd749710_8.context = .yes ∧
      e.sameSubject check_9325cd749710_8.subject = .yes ∧
      ∀ v ∈ check_9325cd749710_8.verbs, e.measure v check_9325cd749710_8.subject = .yes) ∧
    review check_9325cd749710_8 {e with outcome := f} = ((review check_9325cd749710_8 e).1, f check_9325cd749710_8.subject) :=
  ⟨recorded_iff check_9325cd749710_8 e, outcome_independent check_9325cd749710_8 e f⟩
example : tests check_9325cd749710_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第二十条（节选）　鼓励依托高等院校、科研机构、医疗机构等社会资源依法设立司法鉴定机构。
地方行动与政策成效分开记录
-/
def check_9325cd749710_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依托高等院校、科研机构、医疗机构等社会资源依法设立司法鉴定机构"⟩
theorem rule_9325cd749710_20 (e : Evidence) (f : String → Fact) :
    ((review check_9325cd749710_20 e).1 = .recorded ↔
      check_9325cd749710_20.verbs ≠ [] ∧ e.scope check_9325cd749710_20.context = .yes ∧
      e.sameSubject check_9325cd749710_20.subject = .yes ∧
      ∀ v ∈ check_9325cd749710_20.verbs, e.measure v check_9325cd749710_20.subject = .yes) ∧
    review check_9325cd749710_20 {e with outcome := f} = ((review check_9325cd749710_20 e).1, f check_9325cd749710_20.subject) :=
  ⟨recorded_iff check_9325cd749710_20 e, outcome_independent check_9325cd749710_20 e f⟩
example : tests check_9325cd749710_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第九条（节选）　鼓励和支持奶牛养殖者建设现代智慧牧场。
同一事项的两项地方行动记录
-/
def check_ebafe9aca48f_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "奶牛养殖者建设现代智慧牧场"⟩
theorem rule_ebafe9aca48f_9 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_9 e).1 = .recorded ↔
      check_ebafe9aca48f_9.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_9.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_9.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_9.verbs, e.measure v check_ebafe9aca48f_9.subject = .yes) ∧
    review check_ebafe9aca48f_9 {e with outcome := f} = ((review check_ebafe9aca48f_9 e).1, f check_ebafe9aca48f_9.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_9 e, outcome_independent check_ebafe9aca48f_9 e f⟩
example : tests check_ebafe9aca48f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十五条（节选）　鼓励其他农产品生产者建立农产品生产记录。
地方行动与政策成效分开记录
-/
def check_06422e514f3a_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其他农产品生产者建立农产品生产记录"⟩
theorem rule_06422e514f3a_25 (e : Evidence) (f : String → Fact) :
    ((review check_06422e514f3a_25 e).1 = .recorded ↔
      check_06422e514f3a_25.verbs ≠ [] ∧ e.scope check_06422e514f3a_25.context = .yes ∧
      e.sameSubject check_06422e514f3a_25.subject = .yes ∧
      ∀ v ∈ check_06422e514f3a_25.verbs, e.measure v check_06422e514f3a_25.subject = .yes) ∧
    review check_06422e514f3a_25 {e with outcome := f} = ((review check_06422e514f3a_25 e).1, f check_06422e514f3a_25.subject) :=
  ⟨recorded_iff check_06422e514f3a_25 e, outcome_independent check_06422e514f3a_25 e f⟩
example : tests check_06422e514f3a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第五条（节选）　工会推动产业工人队伍建设改革，加强产业工人思想政治引领，提高产业工人队伍整体素质，发挥企业主体作用和产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的产业工人队伍。
地方行动与政策成效分开记录
-/
def check_14a8966173ab_5 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，加强产业工人思想政治引领，提高产业工人队伍整体素质，发挥企业主体作用和产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的产业工人队伍"⟩
theorem rule_14a8966173ab_5 (e : Evidence) (f : String → Fact) :
    ((review check_14a8966173ab_5 e).1 = .recorded ↔
      check_14a8966173ab_5.verbs ≠ [] ∧ e.scope check_14a8966173ab_5.context = .yes ∧
      e.sameSubject check_14a8966173ab_5.subject = .yes ∧
      ∀ v ∈ check_14a8966173ab_5.verbs, e.measure v check_14a8966173ab_5.subject = .yes) ∧
    review check_14a8966173ab_5 {e with outcome := f} = ((review check_14a8966173ab_5 e).1, f check_14a8966173ab_5.subject) :=
  ⟨recorded_iff check_14a8966173ab_5 e, outcome_independent check_14a8966173ab_5 e f⟩
example : tests check_14a8966173ab_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十三条（节选）　鼓励和支持各医疗机构对残疾人就医个人承担的费用给予适当的减免。
同一事项的两项地方行动记录
-/
def check_fba39083c630_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "各医疗机构对残疾人就医个人承担的费用给予适当的减免"⟩
theorem rule_fba39083c630_13 (e : Evidence) (f : String → Fact) :
    ((review check_fba39083c630_13 e).1 = .recorded ↔
      check_fba39083c630_13.verbs ≠ [] ∧ e.scope check_fba39083c630_13.context = .yes ∧
      e.sameSubject check_fba39083c630_13.subject = .yes ∧
      ∀ v ∈ check_fba39083c630_13.verbs, e.measure v check_fba39083c630_13.subject = .yes) ∧
    review check_fba39083c630_13 {e with outcome := f} = ((review check_fba39083c630_13 e).1, f check_fba39083c630_13.subject) :=
  ⟨recorded_iff check_fba39083c630_13 e, outcome_independent check_fba39083c630_13 e f⟩
example : tests check_fba39083c630_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十五条（节选）　鼓励退役军人积极投身乡村振兴事业，支持退役军人返乡创业，参与乡村产业发展、乡村建设和乡村治理。
地方行动与政策成效分开记录
-/
def check_0892df52fbc2_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "退役军人积极投身乡村振兴事业，支持退役军人返乡创业，参与乡村产业发展、乡村建设和乡村治理"⟩
theorem rule_0892df52fbc2_15 (e : Evidence) (f : String → Fact) :
    ((review check_0892df52fbc2_15 e).1 = .recorded ↔
      check_0892df52fbc2_15.verbs ≠ [] ∧ e.scope check_0892df52fbc2_15.context = .yes ∧
      e.sameSubject check_0892df52fbc2_15.subject = .yes ∧
      ∀ v ∈ check_0892df52fbc2_15.verbs, e.measure v check_0892df52fbc2_15.subject = .yes) ∧
    review check_0892df52fbc2_15 {e with outcome := f} = ((review check_0892df52fbc2_15 e).1, f check_0892df52fbc2_15.subject) :=
  ⟨recorded_iff check_0892df52fbc2_15 e, outcome_independent check_0892df52fbc2_15 e f⟩
example : tests check_0892df52fbc2_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十七条（节选）　鼓励区内高等学校对退役军人大学生减免住宿费以及其他服务性收费。
地方行动与政策成效分开记录
-/
def check_0892df52fbc2_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "区内高等学校对退役军人大学生减免住宿费以及其他服务性收费"⟩
theorem rule_0892df52fbc2_17 (e : Evidence) (f : String → Fact) :
    ((review check_0892df52fbc2_17 e).1 = .recorded ↔
      check_0892df52fbc2_17.verbs ≠ [] ∧ e.scope check_0892df52fbc2_17.context = .yes ∧
      e.sameSubject check_0892df52fbc2_17.subject = .yes ∧
      ∀ v ∈ check_0892df52fbc2_17.verbs, e.measure v check_0892df52fbc2_17.subject = .yes) ∧
    review check_0892df52fbc2_17 {e with outcome := f} = ((review check_0892df52fbc2_17 e).1, f check_0892df52fbc2_17.subject) :=
  ⟨recorded_iff check_0892df52fbc2_17 e, outcome_independent check_0892df52fbc2_17 e f⟩
example : tests check_0892df52fbc2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十五条（节选）　县级以上人民政府设立退役军人服务中心，对乡镇、街道、农村和城市社区依法设立的退役军人服务站点给予相应保障，提高退役军人服务的标准化、规范化、便利化水平。
地方行动与政策成效分开记录
-/
def check_0892df52fbc2_25 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "退役军人服务中心，对乡镇、街道、农村和城市社区依法设立的退役军人服务站点给予相应保障，提高退役军人服务的标准化、规范化、便利化水平"⟩
theorem rule_0892df52fbc2_25 (e : Evidence) (f : String → Fact) :
    ((review check_0892df52fbc2_25 e).1 = .recorded ↔
      check_0892df52fbc2_25.verbs ≠ [] ∧ e.scope check_0892df52fbc2_25.context = .yes ∧
      e.sameSubject check_0892df52fbc2_25.subject = .yes ∧
      ∀ v ∈ check_0892df52fbc2_25.verbs, e.measure v check_0892df52fbc2_25.subject = .yes) ∧
    review check_0892df52fbc2_25 {e with outcome := f} = ((review check_0892df52fbc2_25 e).1, f check_0892df52fbc2_25.subject) :=
  ⟨recorded_iff check_0892df52fbc2_25 e, outcome_independent check_0892df52fbc2_25 e f⟩
example : tests check_0892df52fbc2_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第十七条（节选）　自治区加强生态环境保护，坚持山水林田湖草沙综合治理，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，统筹推进农业、工业和城乡生活污染防治，维护生态功能稳定，提升生态环境质量。
地方行动与政策成效分开记录
-/
def check_14ccc0c73646_17 : Rule :=
  ⟨"自治区", ["加强"], "生态环境保护，坚持山水林田湖草沙综合治理，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，统筹推进农业、工业和城乡生活污染防治，维护生态功能稳定，提升生态环境质量"⟩
theorem rule_14ccc0c73646_17 (e : Evidence) (f : String → Fact) :
    ((review check_14ccc0c73646_17 e).1 = .recorded ↔
      check_14ccc0c73646_17.verbs ≠ [] ∧ e.scope check_14ccc0c73646_17.context = .yes ∧
      e.sameSubject check_14ccc0c73646_17.subject = .yes ∧
      ∀ v ∈ check_14ccc0c73646_17.verbs, e.measure v check_14ccc0c73646_17.subject = .yes) ∧
    review check_14ccc0c73646_17 {e with outcome := f} = ((review check_14ccc0c73646_17 e).1, f check_14ccc0c73646_17.subject) :=
  ⟨recorded_iff check_14ccc0c73646_17 e, outcome_independent check_14ccc0c73646_17 e f⟩
example : tests check_14ccc0c73646_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十条（节选）　普通高等学校开展征兵工作所需经费由自治区予以适当补助。
地方行动与政策成效分开记录
-/
def check_2e6d9f9fe35d_30 : Rule :=
  ⟨"普通高等学校", ["开展"], "征兵工作所需经费由自治区予以适当补助"⟩
theorem rule_2e6d9f9fe35d_30 (e : Evidence) (f : String → Fact) :
    ((review check_2e6d9f9fe35d_30 e).1 = .recorded ↔
      check_2e6d9f9fe35d_30.verbs ≠ [] ∧ e.scope check_2e6d9f9fe35d_30.context = .yes ∧
      e.sameSubject check_2e6d9f9fe35d_30.subject = .yes ∧
      ∀ v ∈ check_2e6d9f9fe35d_30.verbs, e.measure v check_2e6d9f9fe35d_30.subject = .yes) ∧
    review check_2e6d9f9fe35d_30 {e with outcome := f} = ((review check_2e6d9f9fe35d_30 e).1, f check_2e6d9f9fe35d_30.subject) :=
  ⟨recorded_iff check_2e6d9f9fe35d_30 e, outcome_independent check_2e6d9f9fe35d_30 e f⟩
example : tests check_2e6d9f9fe35d_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四条（节选）　自治区坚持以铸牢中华民族共同体意识为主线，坚持把铸牢中华民族共同体意识贯穿经济、政治、文化、社会和生态文明建设全过程各领域，以增进共同性为方向，努力创建铸牢中华民族共同体意识示范区，加快建设经济繁荣、民族团结、环境优美、人民富裕的美丽新宁夏。
地方行动与政策成效分开记录
-/
def check_486237c3273b_4 : Rule :=
  ⟨"自治区", ["坚持"], "以铸牢中华民族共同体意识为主线，坚持把铸牢中华民族共同体意识贯穿经济、政治、文化、社会和生态文明建设全过程各领域，以增进共同性为方向，努力创建铸牢中华民族共同体意识示范区，加快建设经济繁荣、民族团结、环境优美、人民富裕的美丽新宁夏"⟩
theorem rule_486237c3273b_4 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_4 e).1 = .recorded ↔
      check_486237c3273b_4.verbs ≠ [] ∧ e.scope check_486237c3273b_4.context = .yes ∧
      e.sameSubject check_486237c3273b_4.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_4.verbs, e.measure v check_486237c3273b_4.subject = .yes) ∧
    review check_486237c3273b_4 {e with outcome := f} = ((review check_486237c3273b_4 e).1, f check_486237c3273b_4.subject) :=
  ⟨recorded_iff check_486237c3273b_4 e, outcome_independent check_486237c3273b_4 e f⟩
example : tests check_486237c3273b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五条（节选）　自治区坚持依法治理民族事务，依法保障各族群众合法权益，加强宪法和法律法规的宣传教育，引导各族群众尊法、学法、守法、用法，增强各族群众的国家意识、公民意识、法治意识，在法治轨道上推进民族事务治理体系和治理能力现代化。
地方行动与政策成效分开记录
-/
def check_486237c3273b_5 : Rule :=
  ⟨"自治区", ["坚持"], "依法治理民族事务，依法保障各族群众合法权益，加强宪法和法律法规的宣传教育，引导各族群众尊法、学法、守法、用法，增强各族群众的国家意识、公民意识、法治意识，在法治轨道上推进民族事务治理体系和治理能力现代化"⟩
theorem rule_486237c3273b_5 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_5 e).1 = .recorded ↔
      check_486237c3273b_5.verbs ≠ [] ∧ e.scope check_486237c3273b_5.context = .yes ∧
      e.sameSubject check_486237c3273b_5.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_5.verbs, e.measure v check_486237c3273b_5.subject = .yes) ∧
    review check_486237c3273b_5 {e with outcome := f} = ((review check_486237c3273b_5 e).1, f check_486237c3273b_5.subject) :=
  ⟨recorded_iff check_486237c3273b_5 e, outcome_independent check_486237c3273b_5 e f⟩
example : tests check_486237c3273b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第九条（节选）　自治区坚持以社会主义核心价值观为引领，深化爱国主义、集体主义、社会主义教育，引导各族群众弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
地方行动与政策成效分开记录
-/
def check_486237c3273b_9 : Rule :=
  ⟨"自治区", ["坚持"], "以社会主义核心价值观为引领，深化爱国主义、集体主义、社会主义教育，引导各族群众弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同"⟩
theorem rule_486237c3273b_9 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_9 e).1 = .recorded ↔
      check_486237c3273b_9.verbs ≠ [] ∧ e.scope check_486237c3273b_9.context = .yes ∧
      e.sameSubject check_486237c3273b_9.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_9.verbs, e.measure v check_486237c3273b_9.subject = .yes) ∧
    review check_486237c3273b_9 {e with outcome := f} = ((review check_486237c3273b_9 e).1, f check_486237c3273b_9.subject) :=
  ⟨recorded_iff check_486237c3273b_9 e, outcome_independent check_486237c3273b_9 e f⟩
example : tests check_486237c3273b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十一条（节选）　自治区发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，坚持以社会主义先进文化引领各民族优秀传统文化的创造性转化和创新性发展，支持创作推广具有中华文化底蕴、体现各民族交往交流交融的优秀作品，引导各族群众增进中华文化认同，增强中华文化自信。
地方行动与政策成效分开记录
-/
def check_486237c3273b_11 : Rule :=
  ⟨"自治区", ["发展"], "社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，坚持以社会主义先进文化引领各民族优秀传统文化的创造性转化和创新性发展，支持创作推广具有中华文化底蕴、体现各民族交往交流交融的优秀作品，引导各族群众增进中华文化认同，增强中华文化自信"⟩
theorem rule_486237c3273b_11 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_11 e).1 = .recorded ↔
      check_486237c3273b_11.verbs ≠ [] ∧ e.scope check_486237c3273b_11.context = .yes ∧
      e.sameSubject check_486237c3273b_11.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_11.verbs, e.measure v check_486237c3273b_11.subject = .yes) ∧
    review check_486237c3273b_11 {e with outcome := f} = ((review check_486237c3273b_11 e).1, f check_486237c3273b_11.subject) :=
  ⟨recorded_iff check_486237c3273b_11 e, outcome_independent check_486237c3273b_11 e f⟩
example : tests check_486237c3273b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十三条（节选）　自治区促进区域协调发展，完善区域一体化发展机制和差别化区域支持政策，推动形成山川共济、城乡融合、区域联动的发展格局。
地方行动与政策成效分开记录
-/
def check_486237c3273b_33 : Rule :=
  ⟨"自治区", ["促进"], "区域协调发展，完善区域一体化发展机制和差别化区域支持政策，推动形成山川共济、城乡融合、区域联动的发展格局"⟩
theorem rule_486237c3273b_33 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_33 e).1 = .recorded ↔
      check_486237c3273b_33.verbs ≠ [] ∧ e.scope check_486237c3273b_33.context = .yes ∧
      e.sameSubject check_486237c3273b_33.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_33.verbs, e.measure v check_486237c3273b_33.subject = .yes) ∧
    review check_486237c3273b_33 {e with outcome := f} = ((review check_486237c3273b_33 e).1, f check_486237c3273b_33.subject) :=
  ⟨recorded_iff check_486237c3273b_33 e, outcome_independent check_486237c3273b_33 e f⟩
example : tests check_486237c3273b_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十三条（节选）　鼓励商业秘密权利人建立健全商业秘密保护机制，通过明确管理规则、约定保密义务、签订竞业限制协议、采取技术措施、定期排查风险和开展教育培训等方式保护商业秘密。
地方行动与政策成效分开记录
-/
def check_34823ee79c50_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "商业秘密权利人建立健全商业秘密保护机制，通过明确管理规则、约定保密义务、签订竞业限制协议、采取技术措施、定期排查风险和开展教育培训等方式保护商业秘密"⟩
theorem rule_34823ee79c50_43 (e : Evidence) (f : String → Fact) :
    ((review check_34823ee79c50_43 e).1 = .recorded ↔
      check_34823ee79c50_43.verbs ≠ [] ∧ e.scope check_34823ee79c50_43.context = .yes ∧
      e.sameSubject check_34823ee79c50_43.subject = .yes ∧
      ∀ v ∈ check_34823ee79c50_43.verbs, e.measure v check_34823ee79c50_43.subject = .yes) ∧
    review check_34823ee79c50_43 {e with outcome := f} = ((review check_34823ee79c50_43 e).1, f check_34823ee79c50_43.subject) :=
  ⟨recorded_iff check_34823ee79c50_43 e, outcome_independent check_34823ee79c50_43 e f⟩
example : tests check_34823ee79c50_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第六条（节选）　自治区鼓励国内外投资者依法在本行政区域内合资、合作或者独资勘查、开采矿产资源，并保障投资者的合法权益不受侵犯。
地方行动与政策成效分开记录
-/
def check_c3bf56cf6a9a_6 : Rule :=
  ⟨"自治区", ["鼓励"], "国内外投资者依法在本行政区域内合资、合作或者独资勘查、开采矿产资源，并保障投资者的合法权益不受侵犯"⟩
theorem rule_c3bf56cf6a9a_6 (e : Evidence) (f : String → Fact) :
    ((review check_c3bf56cf6a9a_6 e).1 = .recorded ↔
      check_c3bf56cf6a9a_6.verbs ≠ [] ∧ e.scope check_c3bf56cf6a9a_6.context = .yes ∧
      e.sameSubject check_c3bf56cf6a9a_6.subject = .yes ∧
      ∀ v ∈ check_c3bf56cf6a9a_6.verbs, e.measure v check_c3bf56cf6a9a_6.subject = .yes) ∧
    review check_c3bf56cf6a9a_6 {e with outcome := f} = ((review check_c3bf56cf6a9a_6 e).1, f check_c3bf56cf6a9a_6.subject) :=
  ⟨recorded_iff check_c3bf56cf6a9a_6 e, outcome_independent check_c3bf56cf6a9a_6 e f⟩
example : tests check_c3bf56cf6a9a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第九条（节选）　自治区统筹推动社会信用体系建设示范区创建，推进落实信用标准体系，促进社会信用体系健康发展。
地方行动与政策成效分开记录
-/
def check_54615066a49c_9 : Rule :=
  ⟨"自治区", ["统筹"], "推动社会信用体系建设示范区创建，推进落实信用标准体系，促进社会信用体系健康发展"⟩
theorem rule_54615066a49c_9 (e : Evidence) (f : String → Fact) :
    ((review check_54615066a49c_9 e).1 = .recorded ↔
      check_54615066a49c_9.verbs ≠ [] ∧ e.scope check_54615066a49c_9.context = .yes ∧
      e.sameSubject check_54615066a49c_9.subject = .yes ∧
      ∀ v ∈ check_54615066a49c_9.verbs, e.measure v check_54615066a49c_9.subject = .yes) ∧
    review check_54615066a49c_9 {e with outcome := f} = ((review check_54615066a49c_9 e).1, f check_54615066a49c_9.subject) :=
  ⟨recorded_iff check_54615066a49c_9 e, outcome_independent check_54615066a49c_9 e f⟩
example : tests check_54615066a49c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四条（节选）　自治区加强农村的科普工作，均衡城乡科普资源配置，推进农村科普阵地建设，推动科普资源向农村地区倾斜，提高农民科学文化素质，充分发挥科普在加强民族团结、促进乡村全面振兴等方面的重要作用。
地方行动与政策成效分开记录
-/
def check_01dabb1abfae_4 : Rule :=
  ⟨"自治区", ["加强"], "农村的科普工作，均衡城乡科普资源配置，推进农村科普阵地建设，推动科普资源向农村地区倾斜，提高农民科学文化素质，充分发挥科普在加强民族团结、促进乡村全面振兴等方面的重要作用"⟩
theorem rule_01dabb1abfae_4 (e : Evidence) (f : String → Fact) :
    ((review check_01dabb1abfae_4 e).1 = .recorded ↔
      check_01dabb1abfae_4.verbs ≠ [] ∧ e.scope check_01dabb1abfae_4.context = .yes ∧
      e.sameSubject check_01dabb1abfae_4.subject = .yes ∧
      ∀ v ∈ check_01dabb1abfae_4.verbs, e.measure v check_01dabb1abfae_4.subject = .yes) ∧
    review check_01dabb1abfae_4 {e with outcome := f} = ((review check_01dabb1abfae_4 e).1, f check_01dabb1abfae_4.subject) :=
  ⟨recorded_iff check_01dabb1abfae_4 e, outcome_independent check_01dabb1abfae_4 e f⟩
example : tests check_01dabb1abfae_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十六条（节选）　自治区建立健全从事科普工作人员的培养、评价和激励机制，完善科学传播专业技术职称评审制度，对于长期从事基层科普工作的人员，在科学传播专业技术职称评审时给予倾斜。
地方行动与政策成效分开记录
-/
def check_01dabb1abfae_36 : Rule :=
  ⟨"自治区", ["建立健全"], "从事科普工作人员的培养、评价和激励机制，完善科学传播专业技术职称评审制度，对于长期从事基层科普工作的人员，在科学传播专业技术职称评审时给予倾斜"⟩
theorem rule_01dabb1abfae_36 (e : Evidence) (f : String → Fact) :
    ((review check_01dabb1abfae_36 e).1 = .recorded ↔
      check_01dabb1abfae_36.verbs ≠ [] ∧ e.scope check_01dabb1abfae_36.context = .yes ∧
      e.sameSubject check_01dabb1abfae_36.subject = .yes ∧
      ∀ v ∈ check_01dabb1abfae_36.verbs, e.measure v check_01dabb1abfae_36.subject = .yes) ∧
    review check_01dabb1abfae_36 {e with outcome := f} = ((review check_01dabb1abfae_36 e).1, f check_01dabb1abfae_36.subject) :=
  ⟨recorded_iff check_01dabb1abfae_36 e, outcome_independent check_01dabb1abfae_36 e f⟩
example : tests check_01dabb1abfae_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十七条（节选）　鼓励和支持有条件的高等学校、职业学校依法设置和调整科普相关学科和专业，开展科普理论研究，开发科普课程和教材，培养科普专业人才。
同一事项的两项地方行动记录
-/
def check_01dabb1abfae_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "有条件的高等学校、职业学校依法设置和调整科普相关学科和专业，开展科普理论研究，开发科普课程和教材，培养科普专业人才"⟩
theorem rule_01dabb1abfae_37 (e : Evidence) (f : String → Fact) :
    ((review check_01dabb1abfae_37 e).1 = .recorded ↔
      check_01dabb1abfae_37.verbs ≠ [] ∧ e.scope check_01dabb1abfae_37.context = .yes ∧
      e.sameSubject check_01dabb1abfae_37.subject = .yes ∧
      ∀ v ∈ check_01dabb1abfae_37.verbs, e.measure v check_01dabb1abfae_37.subject = .yes) ∧
    review check_01dabb1abfae_37 {e with outcome := f} = ((review check_01dabb1abfae_37 e).1, f check_01dabb1abfae_37.subject) :=
  ⟨recorded_iff check_01dabb1abfae_37 e, outcome_independent check_01dabb1abfae_37 e f⟩
example : tests check_01dabb1abfae_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十四条（节选）　自治区设立自然科学基金。
地方行动与政策成效分开记录
-/
def check_898d4aa30c8c_14 : Rule :=
  ⟨"自治区", ["设立"], "自然科学基金"⟩
theorem rule_898d4aa30c8c_14 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_14 e).1 = .recorded ↔
      check_898d4aa30c8c_14.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_14.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_14.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_14.verbs, e.measure v check_898d4aa30c8c_14.subject = .yes) ∧
    review check_898d4aa30c8c_14 {e with outcome := f} = ((review check_898d4aa30c8c_14 e).1, f check_898d4aa30c8c_14.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_14 e, outcome_independent check_898d4aa30c8c_14 e f⟩
example : tests check_898d4aa30c8c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十六条（节选）　自治区加大基础研究人才培养力度，建立与基础研究相适应的评价体系和激励机制，强化对基础研究人才的长周期支持，鼓励和吸引优秀科学技术人员开展基础研究。
地方行动与政策成效分开记录
-/
def check_898d4aa30c8c_16 : Rule :=
  ⟨"自治区", ["加大"], "基础研究人才培养力度，建立与基础研究相适应的评价体系和激励机制，强化对基础研究人才的长周期支持，鼓励和吸引优秀科学技术人员开展基础研究"⟩
theorem rule_898d4aa30c8c_16 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_16 e).1 = .recorded ↔
      check_898d4aa30c8c_16.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_16.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_16.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_16.verbs, e.measure v check_898d4aa30c8c_16.subject = .yes) ∧
    review check_898d4aa30c8c_16 {e with outcome := f} = ((review check_898d4aa30c8c_16 e).1, f check_898d4aa30c8c_16.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_16 e, outcome_independent check_898d4aa30c8c_16 e f⟩
example : tests check_898d4aa30c8c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十六条（节选）　自治区支持在公共安全、公共交通、医疗健康、文化教育、农业农村、生态环境、综合能源利用等领域应用新技术、新模式、新产品，培育科技成果转化示范基地、示范企业，提升综合治理的数字化、智能化、科学化水平。
地方行动与政策成效分开记录
-/
def check_898d4aa30c8c_26 : Rule :=
  ⟨"自治区", ["支持"], "在公共安全、公共交通、医疗健康、文化教育、农业农村、生态环境、综合能源利用等领域应用新技术、新模式、新产品，培育科技成果转化示范基地、示范企业，提升综合治理的数字化、智能化、科学化水平"⟩
theorem rule_898d4aa30c8c_26 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_26 e).1 = .recorded ↔
      check_898d4aa30c8c_26.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_26.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_26.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_26.verbs, e.measure v check_898d4aa30c8c_26.subject = .yes) ∧
    review check_898d4aa30c8c_26 {e with outcome := f} = ((review check_898d4aa30c8c_26 e).1, f check_898d4aa30c8c_26.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_26 e, outcome_independent check_898d4aa30c8c_26 e f⟩
example : tests check_898d4aa30c8c_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十八条（节选）　自治区建立健全促进企业与科学技术研究开发机构、高等学校等合作创新机制。
地方行动与政策成效分开记录
-/
def check_898d4aa30c8c_28 : Rule :=
  ⟨"自治区", ["建立健全"], "促进企业与科学技术研究开发机构、高等学校等合作创新机制"⟩
theorem rule_898d4aa30c8c_28 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_28 e).1 = .recorded ↔
      check_898d4aa30c8c_28.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_28.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_28.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_28.verbs, e.measure v check_898d4aa30c8c_28.subject = .yes) ∧
    review check_898d4aa30c8c_28 {e with outcome := f} = ((review check_898d4aa30c8c_28 e).1, f check_898d4aa30c8c_28.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_28 e, outcome_independent check_898d4aa30c8c_28 e f⟩
example : tests check_898d4aa30c8c_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十条（节选）　自治区优化区域创新布局，发挥示范引领作用，培育发展新动能，促进县域创新驱动发展和经济转型升级。
地方行动与政策成效分开记录
-/
def check_898d4aa30c8c_50 : Rule :=
  ⟨"自治区", ["优化"], "区域创新布局，发挥示范引领作用，培育发展新动能，促进县域创新驱动发展和经济转型升级"⟩
theorem rule_898d4aa30c8c_50 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_50 e).1 = .recorded ↔
      check_898d4aa30c8c_50.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_50.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_50.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_50.verbs, e.measure v check_898d4aa30c8c_50.subject = .yes) ∧
    review check_898d4aa30c8c_50 {e with outcome := f} = ((review check_898d4aa30c8c_50 e).1, f check_898d4aa30c8c_50.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_50 e, outcome_independent check_898d4aa30c8c_50 e f⟩
example : tests check_898d4aa30c8c_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十三条（节选）　自治区设立政府投资基金支持科技创新，引导社会资本参与，建立覆盖科技型企业全生命周期的投融资体系，推动科技成果产业化。
地方行动与政策成效分开记录
-/
def check_898d4aa30c8c_53 : Rule :=
  ⟨"自治区", ["设立"], "政府投资基金支持科技创新，引导社会资本参与，建立覆盖科技型企业全生命周期的投融资体系，推动科技成果产业化"⟩
theorem rule_898d4aa30c8c_53 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_53 e).1 = .recorded ↔
      check_898d4aa30c8c_53.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_53.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_53.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_53.verbs, e.measure v check_898d4aa30c8c_53.subject = .yes) ∧
    review check_898d4aa30c8c_53 {e with outcome := f} = ((review check_898d4aa30c8c_53 e).1, f check_898d4aa30c8c_53.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_53 e, outcome_independent check_898d4aa30c8c_53 e f⟩
example : tests check_898d4aa30c8c_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第四条（节选）　自治区建立统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制和综合协调、分类管理、分级负责、属地管理为主的工作体系。
地方行动与政策成效分开记录
-/
def check_92ca26063da8_4 : Rule :=
  ⟨"自治区", ["建立"], "统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制和综合协调、分类管理、分级负责、属地管理为主的工作体系"⟩
theorem rule_92ca26063da8_4 (e : Evidence) (f : String → Fact) :
    ((review check_92ca26063da8_4 e).1 = .recorded ↔
      check_92ca26063da8_4.verbs ≠ [] ∧ e.scope check_92ca26063da8_4.context = .yes ∧
      e.sameSubject check_92ca26063da8_4.subject = .yes ∧
      ∀ v ∈ check_92ca26063da8_4.verbs, e.measure v check_92ca26063da8_4.subject = .yes) ∧
    review check_92ca26063da8_4 {e with outcome := f} = ((review check_92ca26063da8_4 e).1, f check_92ca26063da8_4.subject) :=
  ⟨recorded_iff check_92ca26063da8_4 e, outcome_independent check_92ca26063da8_4 e f⟩
example : tests check_92ca26063da8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第五条（节选）　县级以上人民政府设立突发事件应急指挥机构，统一领导、协调本行政区域内的突发事件应对工作；
地方行动与政策成效分开记录
-/
def check_92ca26063da8_5 : Rule :=
  ⟨"县级以上人民政府", ["设立"], "突发事件应急指挥机构，统一领导、协调本行政区域内的突发事件应对工作"⟩
theorem rule_92ca26063da8_5 (e : Evidence) (f : String → Fact) :
    ((review check_92ca26063da8_5 e).1 = .recorded ↔
      check_92ca26063da8_5.verbs ≠ [] ∧ e.scope check_92ca26063da8_5.context = .yes ∧
      e.sameSubject check_92ca26063da8_5.subject = .yes ∧
      ∀ v ∈ check_92ca26063da8_5.verbs, e.measure v check_92ca26063da8_5.subject = .yes) ∧
    review check_92ca26063da8_5 {e with outcome := f} = ((review check_92ca26063da8_5 e).1, f check_92ca26063da8_5.subject) :=
  ⟨recorded_iff check_92ca26063da8_5 e, outcome_independent check_92ca26063da8_5 e f⟩
example : tests check_92ca26063da8_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第八条（节选）　自治区加强省际粮食产销合作，建立健全区域粮食安全保障互联互保机制，支持跨省（区）开展粮食订单收购、地方政府原粮储备异地代储、应急保障中心建设等，促进粮食高效流通和资源优势互补。
地方行动与政策成效分开记录
-/
def check_35c773aaf66f_8 : Rule :=
  ⟨"自治区", ["加强"], "省际粮食产销合作，建立健全区域粮食安全保障互联互保机制，支持跨省（区）开展粮食订单收购、地方政府原粮储备异地代储、应急保障中心建设等，促进粮食高效流通和资源优势互补"⟩
theorem rule_35c773aaf66f_8 (e : Evidence) (f : String → Fact) :
    ((review check_35c773aaf66f_8 e).1 = .recorded ↔
      check_35c773aaf66f_8.verbs ≠ [] ∧ e.scope check_35c773aaf66f_8.context = .yes ∧
      e.sameSubject check_35c773aaf66f_8.subject = .yes ∧
      ∀ v ∈ check_35c773aaf66f_8.verbs, e.measure v check_35c773aaf66f_8.subject = .yes) ∧
    review check_35c773aaf66f_8 {e with outcome := f} = ((review check_35c773aaf66f_8 e).1, f check_35c773aaf66f_8.subject) :=
  ⟨recorded_iff check_35c773aaf66f_8 e, outcome_independent check_35c773aaf66f_8 e f⟩
example : tests check_35c773aaf66f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十七条（节选）　鼓励有条件的县级以上人民政府将严重精神障碍患者抗精神类长效针剂纳入免费治疗范围。
地方行动与政策成效分开记录
-/
def check_375cf2a653a3_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的县级以上人民政府将严重精神障碍患者抗精神类长效针剂纳入免费治疗范围"⟩
theorem rule_375cf2a653a3_27 (e : Evidence) (f : String → Fact) :
    ((review check_375cf2a653a3_27 e).1 = .recorded ↔
      check_375cf2a653a3_27.verbs ≠ [] ∧ e.scope check_375cf2a653a3_27.context = .yes ∧
      e.sameSubject check_375cf2a653a3_27.subject = .yes ∧
      ∀ v ∈ check_375cf2a653a3_27.verbs, e.measure v check_375cf2a653a3_27.subject = .yes) ∧
    review check_375cf2a653a3_27 {e with outcome := f} = ((review check_375cf2a653a3_27 e).1, f check_375cf2a653a3_27.subject) :=
  ⟨recorded_iff check_375cf2a653a3_27 e, outcome_independent check_375cf2a653a3_27 e f⟩
example : tests check_375cf2a653a3_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十条（节选）　鼓励计算机信息系统运营、使用单位采取先进的安全保护技术措施。
地方行动与政策成效分开记录
-/
def check_9eda0f7342eb_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "计算机信息系统运营、使用单位采取先进的安全保护技术措施"⟩
theorem rule_9eda0f7342eb_10 (e : Evidence) (f : String → Fact) :
    ((review check_9eda0f7342eb_10 e).1 = .recorded ↔
      check_9eda0f7342eb_10.verbs ≠ [] ∧ e.scope check_9eda0f7342eb_10.context = .yes ∧
      e.sameSubject check_9eda0f7342eb_10.subject = .yes ∧
      ∀ v ∈ check_9eda0f7342eb_10.verbs, e.measure v check_9eda0f7342eb_10.subject = .yes) ∧
    review check_9eda0f7342eb_10 {e with outcome := f} = ((review check_9eda0f7342eb_10 e).1, f check_9eda0f7342eb_10.subject) :=
  ⟨recorded_iff check_9eda0f7342eb_10 e, outcome_independent check_9eda0f7342eb_10 e f⟩
example : tests check_9eda0f7342eb_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十三条（节选）　鼓励和支持产区内具备条件的酿酒葡萄、葡萄酒生产经营者申请使用“贺兰山东麓葡萄酒”地理标志保护产品专用标志和“贺兰山东麓酿酒葡萄”“贺兰山东麓葡萄酒”地理标志证明商标。
同一事项的两项地方行动记录
-/
def check_c53e3c463fea_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "产区内具备条件的酿酒葡萄、葡萄酒生产经营者申请使用“贺兰山东麓葡萄酒”地理标志保护产品专用标志和“贺兰山东麓酿酒葡萄”“贺兰山东麓葡萄酒”地理标志证明商标"⟩
theorem rule_c53e3c463fea_33 (e : Evidence) (f : String → Fact) :
    ((review check_c53e3c463fea_33 e).1 = .recorded ↔
      check_c53e3c463fea_33.verbs ≠ [] ∧ e.scope check_c53e3c463fea_33.context = .yes ∧
      e.sameSubject check_c53e3c463fea_33.subject = .yes ∧
      ∀ v ∈ check_c53e3c463fea_33.verbs, e.measure v check_c53e3c463fea_33.subject = .yes) ∧
    review check_c53e3c463fea_33 {e with outcome := f} = ((review check_c53e3c463fea_33 e).1, f check_c53e3c463fea_33.subject) :=
  ⟨recorded_iff check_c53e3c463fea_33 e, outcome_independent check_c53e3c463fea_33 e f⟩
example : tests check_c53e3c463fea_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十二条（节选）　鼓励和支持智慧酿酒葡萄种植基地、智慧葡萄酒庄建设。
同一事项的两项地方行动记录
-/
def check_c53e3c463fea_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "智慧酿酒葡萄种植基地、智慧葡萄酒庄建设"⟩
theorem rule_c53e3c463fea_42 (e : Evidence) (f : String → Fact) :
    ((review check_c53e3c463fea_42 e).1 = .recorded ↔
      check_c53e3c463fea_42.verbs ≠ [] ∧ e.scope check_c53e3c463fea_42.context = .yes ∧
      e.sameSubject check_c53e3c463fea_42.subject = .yes ∧
      ∀ v ∈ check_c53e3c463fea_42.verbs, e.measure v check_c53e3c463fea_42.subject = .yes) ∧
    review check_c53e3c463fea_42 {e with outcome := f} = ((review check_c53e3c463fea_42 e).1, f check_c53e3c463fea_42.subject) :=
  ⟨recorded_iff check_c53e3c463fea_42 e, outcome_independent check_c53e3c463fea_42 e f⟩
example : tests check_c53e3c463fea_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十六条（节选）　建立自治区、市、县三级非物质文化遗产代表性项目名录保护制度，将非物质文化遗产项目列入名录予以保护。
地方行动与政策成效分开记录
-/
def check_a37e4e8b3cfc_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "自治区、市、县三级非物质文化遗产代表性项目名录保护制度，将非物质文化遗产项目列入名录予以保护"⟩
theorem rule_a37e4e8b3cfc_16 (e : Evidence) (f : String → Fact) :
    ((review check_a37e4e8b3cfc_16 e).1 = .recorded ↔
      check_a37e4e8b3cfc_16.verbs ≠ [] ∧ e.scope check_a37e4e8b3cfc_16.context = .yes ∧
      e.sameSubject check_a37e4e8b3cfc_16.subject = .yes ∧
      ∀ v ∈ check_a37e4e8b3cfc_16.verbs, e.measure v check_a37e4e8b3cfc_16.subject = .yes) ∧
    review check_a37e4e8b3cfc_16 {e with outcome := f} = ((review check_a37e4e8b3cfc_16 e).1, f check_a37e4e8b3cfc_16.subject) :=
  ⟨recorded_iff check_a37e4e8b3cfc_16 e, outcome_independent check_a37e4e8b3cfc_16 e f⟩
example : tests check_a37e4e8b3cfc_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三十三条（节选）　鼓励具备条件的高等院校、中等职业学校开设非物质文化遗产相关专业或者课程，建立非物质文化遗产教学和研究基地，开展非物质文化遗产研究和专业人才培养。
地方行动与政策成效分开记录
-/
def check_a37e4e8b3cfc_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "具备条件的高等院校、中等职业学校开设非物质文化遗产相关专业或者课程，建立非物质文化遗产教学和研究基地，开展非物质文化遗产研究和专业人才培养"⟩
theorem rule_a37e4e8b3cfc_33 (e : Evidence) (f : String → Fact) :
    ((review check_a37e4e8b3cfc_33 e).1 = .recorded ↔
      check_a37e4e8b3cfc_33.verbs ≠ [] ∧ e.scope check_a37e4e8b3cfc_33.context = .yes ∧
      e.sameSubject check_a37e4e8b3cfc_33.subject = .yes ∧
      ∀ v ∈ check_a37e4e8b3cfc_33.verbs, e.measure v check_a37e4e8b3cfc_33.subject = .yes) ∧
    review check_a37e4e8b3cfc_33 {e with outcome := f} = ((review check_a37e4e8b3cfc_33 e).1, f check_a37e4e8b3cfc_33.subject) :=
  ⟨recorded_iff check_a37e4e8b3cfc_33 e, outcome_independent check_a37e4e8b3cfc_33 e f⟩
example : tests check_a37e4e8b3cfc_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十三条（节选）　鼓励、支持单位和个人参与预防接种的宣传教育、志愿服务和捐赠等活动。
同一事项的两项地方行动记录
-/
def check_e7c441122edf_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "单位和个人参与预防接种的宣传教育、志愿服务和捐赠等活动"⟩
theorem rule_e7c441122edf_33 (e : Evidence) (f : String → Fact) :
    ((review check_e7c441122edf_33 e).1 = .recorded ↔
      check_e7c441122edf_33.verbs ≠ [] ∧ e.scope check_e7c441122edf_33.context = .yes ∧
      e.sameSubject check_e7c441122edf_33.subject = .yes ∧
      ∀ v ∈ check_e7c441122edf_33.verbs, e.measure v check_e7c441122edf_33.subject = .yes) ∧
    review check_e7c441122edf_33 {e with outcome := f} = ((review check_e7c441122edf_33 e).1, f check_e7c441122edf_33.subject) :=
  ⟨recorded_iff check_e7c441122edf_33 e, outcome_independent check_e7c441122edf_33 e f⟩
example : tests check_e7c441122edf_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
