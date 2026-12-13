import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第六十条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，增强乡村治理能力。
地方行动与政策成效分开记录
-/
def check_445e192f3103_60 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，增强乡村治理能力"⟩
theorem rule_445e192f3103_60 (e : Evidence) (f : String → Fact) :
    ((review check_445e192f3103_60 e).1 = .recorded ↔
      check_445e192f3103_60.verbs ≠ [] ∧ e.scope check_445e192f3103_60.context = .yes ∧
      e.sameSubject check_445e192f3103_60.subject = .yes ∧
      ∀ v ∈ check_445e192f3103_60.verbs, e.measure v check_445e192f3103_60.subject = .yes) ∧
    review check_445e192f3103_60 {e with outcome := f} = ((review check_445e192f3103_60 e).1, f check_445e192f3103_60.subject) :=
  ⟨recorded_iff check_445e192f3103_60 e, outcome_independent check_445e192f3103_60 e f⟩
example : tests check_445e192f3103_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十二条（节选）　鼓励和支持与食品餐饮、医疗保健、美容养生、观光旅游、长白山文化等相结合的人参产品销售市场的建设和发展。
同一事项的两项地方行动记录
-/
def check_2e4d9cf7473b_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "与食品餐饮、医疗保健、美容养生、观光旅游、长白山文化等相结合的人参产品销售市场的建设和发展"⟩
theorem rule_2e4d9cf7473b_42 (e : Evidence) (f : String → Fact) :
    ((review check_2e4d9cf7473b_42 e).1 = .recorded ↔
      check_2e4d9cf7473b_42.verbs ≠ [] ∧ e.scope check_2e4d9cf7473b_42.context = .yes ∧
      e.sameSubject check_2e4d9cf7473b_42.subject = .yes ∧
      ∀ v ∈ check_2e4d9cf7473b_42.verbs, e.measure v check_2e4d9cf7473b_42.subject = .yes) ∧
    review check_2e4d9cf7473b_42 {e with outcome := f} = ((review check_2e4d9cf7473b_42 e).1, f check_2e4d9cf7473b_42.subject) :=
  ⟨recorded_iff check_2e4d9cf7473b_42 e, outcome_independent check_2e4d9cf7473b_42 e f⟩
example : tests check_2e4d9cf7473b_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第二十一条（节选）　建立常委会组成人员履行职务档案制度，记录常委会组成人员出席常委会会议，会议审议发言，参加视察、执法检查和调研，以及与人大代表和人民群众联系等履行职务情况，并以适当的方式公布。
地方行动与政策成效分开记录
-/
def check_f9c75906eda6_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "常委会组成人员履行职务档案制度，记录常委会组成人员出席常委会会议，会议审议发言，参加视察、执法检查和调研，以及与人大代表和人民群众联系等履行职务情况，并以适当的方式公布"⟩
theorem rule_f9c75906eda6_21 (e : Evidence) (f : String → Fact) :
    ((review check_f9c75906eda6_21 e).1 = .recorded ↔
      check_f9c75906eda6_21.verbs ≠ [] ∧ e.scope check_f9c75906eda6_21.context = .yes ∧
      e.sameSubject check_f9c75906eda6_21.subject = .yes ∧
      ∀ v ∈ check_f9c75906eda6_21.verbs, e.measure v check_f9c75906eda6_21.subject = .yes) ∧
    review check_f9c75906eda6_21 {e with outcome := f} = ((review check_f9c75906eda6_21 e).1, f check_f9c75906eda6_21.subject) :=
  ⟨recorded_iff check_f9c75906eda6_21 e, outcome_independent check_f9c75906eda6_21 e f⟩
example : tests check_f9c75906eda6_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三十四条（节选）　鼓励和支持省外教育机构、科研机构、企业等到本省依法设立教学、科研、实训机构或者项目，提升人才培养能力。
同一事项的两项地方行动记录
-/
def check_50c38a60dc92_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "省外教育机构、科研机构、企业等到本省依法设立教学、科研、实训机构或者项目，提升人才培养能力"⟩
theorem rule_50c38a60dc92_34 (e : Evidence) (f : String → Fact) :
    ((review check_50c38a60dc92_34 e).1 = .recorded ↔
      check_50c38a60dc92_34.verbs ≠ [] ∧ e.scope check_50c38a60dc92_34.context = .yes ∧
      e.sameSubject check_50c38a60dc92_34.subject = .yes ∧
      ∀ v ∈ check_50c38a60dc92_34.verbs, e.measure v check_50c38a60dc92_34.subject = .yes) ∧
    review check_50c38a60dc92_34 {e with outcome := f} = ((review check_50c38a60dc92_34 e).1, f check_50c38a60dc92_34.subject) :=
  ⟨recorded_iff check_50c38a60dc92_34 e, outcome_independent check_50c38a60dc92_34 e f⟩
example : tests check_50c38a60dc92_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第四十五条（节选）　推进人才管理机制改革，强化人才宏观管理、政策制定、服务保障等职能，建立人才服务权责清单，实行人才发展工作目标责任制。
地方行动与政策成效分开记录
-/
def check_50c38a60dc92_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "人才管理机制改革，强化人才宏观管理、政策制定、服务保障等职能，建立人才服务权责清单，实行人才发展工作目标责任制"⟩
theorem rule_50c38a60dc92_45 (e : Evidence) (f : String → Fact) :
    ((review check_50c38a60dc92_45 e).1 = .recorded ↔
      check_50c38a60dc92_45.verbs ≠ [] ∧ e.scope check_50c38a60dc92_45.context = .yes ∧
      e.sameSubject check_50c38a60dc92_45.subject = .yes ∧
      ∀ v ∈ check_50c38a60dc92_45.verbs, e.measure v check_50c38a60dc92_45.subject = .yes) ∧
    review check_50c38a60dc92_45 {e with outcome := f} = ((review check_50c38a60dc92_45 e).1, f check_50c38a60dc92_45.subject) :=
  ⟨recorded_iff check_50c38a60dc92_45 e, outcome_independent check_50c38a60dc92_45 e f⟩
example : tests check_50c38a60dc92_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二条（节选）　省人民代表大会常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_f38deb8c9401_2 : Rule :=
  ⟨"省人民代表大会常务委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_f38deb8c9401_2 (e : Evidence) (f : String → Fact) :
    ((review check_f38deb8c9401_2 e).1 = .recorded ↔
      check_f38deb8c9401_2.verbs ≠ [] ∧ e.scope check_f38deb8c9401_2.context = .yes ∧
      e.sameSubject check_f38deb8c9401_2.subject = .yes ∧
      ∀ v ∈ check_f38deb8c9401_2.verbs, e.measure v check_f38deb8c9401_2.subject = .yes) ∧
    review check_f38deb8c9401_2 {e with outcome := f} = ((review check_f38deb8c9401_2 e).1, f check_f38deb8c9401_2.subject) :=
  ⟨recorded_iff check_f38deb8c9401_2 e, outcome_independent check_f38deb8c9401_2 e f⟩
example : tests check_f38deb8c9401_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_d63fdf5fb53d_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_d63fdf5fb53d_3 (e : Evidence) (f : String → Fact) :
    ((review check_d63fdf5fb53d_3 e).1 = .recorded ↔
      check_d63fdf5fb53d_3.verbs ≠ [] ∧ e.scope check_d63fdf5fb53d_3.context = .yes ∧
      e.sameSubject check_d63fdf5fb53d_3.subject = .yes ∧
      ∀ v ∈ check_d63fdf5fb53d_3.verbs, e.measure v check_d63fdf5fb53d_3.subject = .yes) ∧
    review check_d63fdf5fb53d_3 {e with outcome := f} = ((review check_d63fdf5fb53d_3 e).1, f check_d63fdf5fb53d_3.subject) :=
  ⟨recorded_iff check_d63fdf5fb53d_3 e, outcome_independent check_d63fdf5fb53d_3 e f⟩
example : tests check_d63fdf5fb53d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第四十三条（节选）　加快建立全省资源共享、协同服务、互联互通的中小企业公共服务平台网络，引导和带动社会各类服务资源，为中小企业提供融资、信息、技术、创业、培训、管理、法律、市场、代理等多功能公共服务。
地方行动与政策成效分开记录
-/
def check_29f2b5dcb97a_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "建立全省资源共享、协同服务、互联互通的中小企业公共服务平台网络，引导和带动社会各类服务资源，为中小企业提供融资、信息、技术、创业、培训、管理、法律、市场、代理等多功能公共服务"⟩
theorem rule_29f2b5dcb97a_43 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_43 e).1 = .recorded ↔
      check_29f2b5dcb97a_43.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_43.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_43.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_43.verbs, e.measure v check_29f2b5dcb97a_43.subject = .yes) ∧
    review check_29f2b5dcb97a_43 {e with outcome := f} = ((review check_29f2b5dcb97a_43 e).1, f check_29f2b5dcb97a_43.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_43 e, outcome_independent check_29f2b5dcb97a_43 e f⟩
example : tests check_29f2b5dcb97a_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十三条（节选）　县级以上人民政府科学技术主管部门支持研究开发机构和高等院校开展科技成果转化；
地方行动与政策成效分开记录
-/
def check_4624ad00a18e_23 : Rule :=
  ⟨"县级以上人民政府科学技术主管部门", ["支持"], "研究开发机构和高等院校开展科技成果转化"⟩
theorem rule_4624ad00a18e_23 (e : Evidence) (f : String → Fact) :
    ((review check_4624ad00a18e_23 e).1 = .recorded ↔
      check_4624ad00a18e_23.verbs ≠ [] ∧ e.scope check_4624ad00a18e_23.context = .yes ∧
      e.sameSubject check_4624ad00a18e_23.subject = .yes ∧
      ∀ v ∈ check_4624ad00a18e_23.verbs, e.measure v check_4624ad00a18e_23.subject = .yes) ∧
    review check_4624ad00a18e_23 {e with outcome := f} = ((review check_4624ad00a18e_23 e).1, f check_4624ad00a18e_23.subject) :=
  ⟨recorded_iff check_4624ad00a18e_23 e, outcome_independent check_4624ad00a18e_23 e f⟩
example : tests check_4624ad00a18e_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十二条（节选）　推动医疗卫生服务设施与养老服务设施统筹规划、毗邻建设，方便老年人就近获取医疗服务。
地方行动与政策成效分开记录
-/
def check_7b8e5a0b6768_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "医疗卫生服务设施与养老服务设施统筹规划、毗邻建设，方便老年人就近获取医疗服务"⟩
theorem rule_7b8e5a0b6768_42 (e : Evidence) (f : String → Fact) :
    ((review check_7b8e5a0b6768_42 e).1 = .recorded ↔
      check_7b8e5a0b6768_42.verbs ≠ [] ∧ e.scope check_7b8e5a0b6768_42.context = .yes ∧
      e.sameSubject check_7b8e5a0b6768_42.subject = .yes ∧
      ∀ v ∈ check_7b8e5a0b6768_42.verbs, e.measure v check_7b8e5a0b6768_42.subject = .yes) ∧
    review check_7b8e5a0b6768_42 {e with outcome := f} = ((review check_7b8e5a0b6768_42 e).1, f check_7b8e5a0b6768_42.subject) :=
  ⟨recorded_iff check_7b8e5a0b6768_42 e, outcome_independent check_7b8e5a0b6768_42 e f⟩
example : tests check_7b8e5a0b6768_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十条（节选）　实行占用耕地补偿制度。
地方行动与政策成效分开记录
-/
def check_818527fe48c0_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "占用耕地补偿制度"⟩
theorem rule_818527fe48c0_20 (e : Evidence) (f : String → Fact) :
    ((review check_818527fe48c0_20 e).1 = .recorded ↔
      check_818527fe48c0_20.verbs ≠ [] ∧ e.scope check_818527fe48c0_20.context = .yes ∧
      e.sameSubject check_818527fe48c0_20.subject = .yes ∧
      ∀ v ∈ check_818527fe48c0_20.verbs, e.measure v check_818527fe48c0_20.subject = .yes) ∧
    review check_818527fe48c0_20 {e with outcome := f} = ((review check_818527fe48c0_20 e).1, f check_818527fe48c0_20.subject) :=
  ⟨recorded_iff check_818527fe48c0_20 e, outcome_independent check_818527fe48c0_20 e f⟩
example : tests check_818527fe48c0_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第十二条（节选）　建立城镇饮用水水源保护区制度。
地方行动与政策成效分开记录
-/
def check_38d11e89674b_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "城镇饮用水水源保护区制度"⟩
theorem rule_38d11e89674b_12 (e : Evidence) (f : String → Fact) :
    ((review check_38d11e89674b_12 e).1 = .recorded ↔
      check_38d11e89674b_12.verbs ≠ [] ∧ e.scope check_38d11e89674b_12.context = .yes ∧
      e.sameSubject check_38d11e89674b_12.subject = .yes ∧
      ∀ v ∈ check_38d11e89674b_12.verbs, e.measure v check_38d11e89674b_12.subject = .yes) ∧
    review check_38d11e89674b_12 {e with outcome := f} = ((review check_38d11e89674b_12 e).1, f check_38d11e89674b_12.subject) :=
  ⟨recorded_iff check_38d11e89674b_12 e, outcome_independent check_38d11e89674b_12 e f⟩
example : tests check_38d11e89674b_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四条（节选）　建立党委领导、政府主导、社会协同、公众参与、法治保障的工作格局，优化社会资源配置，有效化解纠纷。
地方行动与政策成效分开记录
-/
def check_7e9aa5386f95_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "党委领导、政府主导、社会协同、公众参与、法治保障的工作格局，优化社会资源配置，有效化解纠纷"⟩
theorem rule_7e9aa5386f95_4 (e : Evidence) (f : String → Fact) :
    ((review check_7e9aa5386f95_4 e).1 = .recorded ↔
      check_7e9aa5386f95_4.verbs ≠ [] ∧ e.scope check_7e9aa5386f95_4.context = .yes ∧
      e.sameSubject check_7e9aa5386f95_4.subject = .yes ∧
      ∀ v ∈ check_7e9aa5386f95_4.verbs, e.measure v check_7e9aa5386f95_4.subject = .yes) ∧
    review check_7e9aa5386f95_4 {e with outcome := f} = ((review check_7e9aa5386f95_4 e).1, f check_7e9aa5386f95_4.subject) :=
  ⟨recorded_iff check_7e9aa5386f95_4 e, outcome_independent check_7e9aa5386f95_4 e f⟩
example : tests check_7e9aa5386f95_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第六十四条（节选）　推动建立数据要素收益体制机制，建立健全市场评价机制，依法依规维护数据资源资产权益，探索数据要素分享收益的可行方式。
地方行动与政策成效分开记录
-/
def check_d64efb7df639_64 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立数据要素收益体制机制，建立健全市场评价机制，依法依规维护数据资源资产权益，探索数据要素分享收益的可行方式"⟩
theorem rule_d64efb7df639_64 (e : Evidence) (f : String → Fact) :
    ((review check_d64efb7df639_64 e).1 = .recorded ↔
      check_d64efb7df639_64.verbs ≠ [] ∧ e.scope check_d64efb7df639_64.context = .yes ∧
      e.sameSubject check_d64efb7df639_64.subject = .yes ∧
      ∀ v ∈ check_d64efb7df639_64.verbs, e.measure v check_d64efb7df639_64.subject = .yes) ∧
    review check_d64efb7df639_64 {e with outcome := f} = ((review check_d64efb7df639_64 e).1, f check_d64efb7df639_64.subject) :=
  ⟨recorded_iff check_d64efb7df639_64 e, outcome_independent check_d64efb7df639_64 e f⟩
example : tests check_d64efb7df639_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第二十七条（节选）　旅游宾馆饭店用水、用电和用气与一般工业企业实行同等价格。
地方行动与政策成效分开记录
-/
def check_919056f00d1e_27 : Rule :=
  ⟨"旅游宾馆饭店用水、用电和用气与一般工业企业", ["实行"], "同等价格"⟩
theorem rule_919056f00d1e_27 (e : Evidence) (f : String → Fact) :
    ((review check_919056f00d1e_27 e).1 = .recorded ↔
      check_919056f00d1e_27.verbs ≠ [] ∧ e.scope check_919056f00d1e_27.context = .yes ∧
      e.sameSubject check_919056f00d1e_27.subject = .yes ∧
      ∀ v ∈ check_919056f00d1e_27.verbs, e.measure v check_919056f00d1e_27.subject = .yes) ∧
    review check_919056f00d1e_27 {e with outcome := f} = ((review check_919056f00d1e_27 e).1, f check_919056f00d1e_27.subject) :=
  ⟨recorded_iff check_919056f00d1e_27 e, outcome_independent check_919056f00d1e_27 e f⟩
example : tests check_919056f00d1e_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二十三条（节选）　健全铸牢中华民族共同体意识宣传教育常态化机制，将铸牢中华民族共同体意识教育纳入国民教育、干部教育、社会教育体系。
地方行动与政策成效分开记录
-/
def check_a981f432ac65_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "铸牢中华民族共同体意识宣传教育常态化机制，将铸牢中华民族共同体意识教育纳入国民教育、干部教育、社会教育体系"⟩
theorem rule_a981f432ac65_23 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_23 e).1 = .recorded ↔
      check_a981f432ac65_23.verbs ≠ [] ∧ e.scope check_a981f432ac65_23.context = .yes ∧
      e.sameSubject check_a981f432ac65_23.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_23.verbs, e.measure v check_a981f432ac65_23.subject = .yes) ∧
    review check_a981f432ac65_23 {e with outcome := f} = ((review check_a981f432ac65_23 e).1, f check_a981f432ac65_23.subject) :=
  ⟨recorded_iff check_a981f432ac65_23 e, outcome_independent check_a981f432ac65_23 e f⟩
example : tests check_a981f432ac65_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第四十四条（节选）　加强时代新风新貌的培育，推进公民道德建设，开展群众性法治宣传教育和科普教育，推动各族群众移风易俗，摒弃陈规陋习，倡导文明进步的新风尚，引导各族群众在生活交往、婚丧嫁娶等活动中自觉遵守法律、遵循公序良俗。
地方行动与政策成效分开记录
-/
def check_a981f432ac65_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "时代新风新貌的培育，推进公民道德建设，开展群众性法治宣传教育和科普教育，推动各族群众移风易俗，摒弃陈规陋习，倡导文明进步的新风尚，引导各族群众在生活交往、婚丧嫁娶等活动中自觉遵守法律、遵循公序良俗"⟩
theorem rule_a981f432ac65_44 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_44 e).1 = .recorded ↔
      check_a981f432ac65_44.verbs ≠ [] ∧ e.scope check_a981f432ac65_44.context = .yes ∧
      e.sameSubject check_a981f432ac65_44.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_44.verbs, e.measure v check_a981f432ac65_44.subject = .yes) ∧
    review check_a981f432ac65_44 {e with outcome := f} = ((review check_a981f432ac65_44 e).1, f check_a981f432ac65_44.subject) :=
  ⟨recorded_iff check_a981f432ac65_44 e, outcome_independent check_a981f432ac65_44 e f⟩
example : tests check_a981f432ac65_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十九条（节选）　支持民营经济组织研制推广首台（套）技术装备、首批次材料、首版次软件等创新产品，推动科技成果产业化。
地方行动与政策成效分开记录
-/
def check_18a634f3a76b_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "民营经济组织研制推广首台（套）技术装备、首批次材料、首版次软件等创新产品，推动科技成果产业化"⟩
theorem rule_18a634f3a76b_29 (e : Evidence) (f : String → Fact) :
    ((review check_18a634f3a76b_29 e).1 = .recorded ↔
      check_18a634f3a76b_29.verbs ≠ [] ∧ e.scope check_18a634f3a76b_29.context = .yes ∧
      e.sameSubject check_18a634f3a76b_29.subject = .yes ∧
      ∀ v ∈ check_18a634f3a76b_29.verbs, e.measure v check_18a634f3a76b_29.subject = .yes) ∧
    review check_18a634f3a76b_29 {e with outcome := f} = ((review check_18a634f3a76b_29 e).1, f check_18a634f3a76b_29.subject) :=
  ⟨recorded_iff check_18a634f3a76b_29 e, outcome_independent check_18a634f3a76b_29 e f⟩
example : tests check_18a634f3a76b_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第三十七条（节选）　建立知识产权快速协同工作机制，加强跨区域、跨部门知识产权执法协作，为民营经济组织提供知识产权快速协同保护、多元纠纷解决、维权援助以及海外知识产权纠纷应对指导和风险预警等服务。
地方行动与政策成效分开记录
-/
def check_18a634f3a76b_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "知识产权快速协同工作机制，加强跨区域、跨部门知识产权执法协作，为民营经济组织提供知识产权快速协同保护、多元纠纷解决、维权援助以及海外知识产权纠纷应对指导和风险预警等服务"⟩
theorem rule_18a634f3a76b_37 (e : Evidence) (f : String → Fact) :
    ((review check_18a634f3a76b_37 e).1 = .recorded ↔
      check_18a634f3a76b_37.verbs ≠ [] ∧ e.scope check_18a634f3a76b_37.context = .yes ∧
      e.sameSubject check_18a634f3a76b_37.subject = .yes ∧
      ∀ v ∈ check_18a634f3a76b_37.verbs, e.measure v check_18a634f3a76b_37.subject = .yes) ∧
    review check_18a634f3a76b_37 {e with outcome := f} = ((review check_18a634f3a76b_37 e).1, f check_18a634f3a76b_37.subject) :=
  ⟨recorded_iff check_18a634f3a76b_37 e, outcome_independent check_18a634f3a76b_37 e f⟩
example : tests check_18a634f3a76b_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四十一条（节选）　推动民营经济组织源头防范和治理腐败机制落实，支持引导民营经济组织建立健全内部审计制度，加强廉洁风险防控，推动民营经济组织提升依法合规经营管理水平，及时预防、发现、治理经营中违法违规等问题。
地方行动与政策成效分开记录
-/
def check_18a634f3a76b_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "民营经济组织源头防范和治理腐败机制落实，支持引导民营经济组织建立健全内部审计制度，加强廉洁风险防控，推动民营经济组织提升依法合规经营管理水平，及时预防、发现、治理经营中违法违规等问题"⟩
theorem rule_18a634f3a76b_41 (e : Evidence) (f : String → Fact) :
    ((review check_18a634f3a76b_41 e).1 = .recorded ↔
      check_18a634f3a76b_41.verbs ≠ [] ∧ e.scope check_18a634f3a76b_41.context = .yes ∧
      e.sameSubject check_18a634f3a76b_41.subject = .yes ∧
      ∀ v ∈ check_18a634f3a76b_41.verbs, e.measure v check_18a634f3a76b_41.subject = .yes) ∧
    review check_18a634f3a76b_41 {e with outcome := f} = ((review check_18a634f3a76b_41 e).1, f check_18a634f3a76b_41.subject) :=
  ⟨recorded_iff check_18a634f3a76b_41 e, outcome_independent check_18a634f3a76b_41 e f⟩
example : tests check_18a634f3a76b_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失，鼓励保险机构提供巨灾保险等产品和服务。
地方行动与政策成效分开记录
-/
def check_fa80754e2ce7_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失，鼓励保险机构提供巨灾保险等产品和服务"⟩
theorem rule_fa80754e2ce7_35 (e : Evidence) (f : String → Fact) :
    ((review check_fa80754e2ce7_35 e).1 = .recorded ↔
      check_fa80754e2ce7_35.verbs ≠ [] ∧ e.scope check_fa80754e2ce7_35.context = .yes ∧
      e.sameSubject check_fa80754e2ce7_35.subject = .yes ∧
      ∀ v ∈ check_fa80754e2ce7_35.verbs, e.measure v check_fa80754e2ce7_35.subject = .yes) ∧
    review check_fa80754e2ce7_35 {e with outcome := f} = ((review check_fa80754e2ce7_35 e).1, f check_fa80754e2ce7_35.subject) :=
  ⟨recorded_iff check_fa80754e2ce7_35 e, outcome_independent check_fa80754e2ce7_35 e f⟩
example : tests check_fa80754e2ce7_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第五条（节选）　建立河湖管理保护的部门、区域协调联动机制，及时发现、制止和处理涉河湖违法违规行为，完善行政执法与刑事司法衔接机制。
地方行动与政策成效分开记录
-/
def check_9a0e18412545_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "河湖管理保护的部门、区域协调联动机制，及时发现、制止和处理涉河湖违法违规行为，完善行政执法与刑事司法衔接机制"⟩
theorem rule_9a0e18412545_5 (e : Evidence) (f : String → Fact) :
    ((review check_9a0e18412545_5 e).1 = .recorded ↔
      check_9a0e18412545_5.verbs ≠ [] ∧ e.scope check_9a0e18412545_5.context = .yes ∧
      e.sameSubject check_9a0e18412545_5.subject = .yes ∧
      ∀ v ∈ check_9a0e18412545_5.verbs, e.measure v check_9a0e18412545_5.subject = .yes) ∧
    review check_9a0e18412545_5 {e with outcome := f} = ((review check_9a0e18412545_5 e).1, f check_9a0e18412545_5.subject) :=
  ⟨recorded_iff check_9a0e18412545_5 e, outcome_independent check_9a0e18412545_5 e f⟩
example : tests check_9a0e18412545_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十四条（节选）　实行河湖长制会议制度，研究推进实施河湖长制的各项工作，协调解决河湖管理保护工作中的重点难点问题。
地方行动与政策成效分开记录
-/
def check_9a0e18412545_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "河湖长制会议制度，研究推进实施河湖长制的各项工作，协调解决河湖管理保护工作中的重点难点问题"⟩
theorem rule_9a0e18412545_24 (e : Evidence) (f : String → Fact) :
    ((review check_9a0e18412545_24 e).1 = .recorded ↔
      check_9a0e18412545_24.verbs ≠ [] ∧ e.scope check_9a0e18412545_24.context = .yes ∧
      e.sameSubject check_9a0e18412545_24.subject = .yes ∧
      ∀ v ∈ check_9a0e18412545_24.verbs, e.measure v check_9a0e18412545_24.subject = .yes) ∧
    review check_9a0e18412545_24 {e with outcome := f} = ((review check_9a0e18412545_24 e).1, f check_9a0e18412545_24.subject) :=
  ⟨recorded_iff check_9a0e18412545_24 e, outcome_independent check_9a0e18412545_24 e f⟩
example : tests check_9a0e18412545_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第八条（节选）　提倡十八周岁至五十五周岁的健康公民自愿献血；
地方行动与政策成效分开记录
-/
def check_470db5baf8b0_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "十八周岁至五十五周岁的健康公民自愿献血"⟩
theorem rule_470db5baf8b0_8 (e : Evidence) (f : String → Fact) :
    ((review check_470db5baf8b0_8 e).1 = .recorded ↔
      check_470db5baf8b0_8.verbs ≠ [] ∧ e.scope check_470db5baf8b0_8.context = .yes ∧
      e.sameSubject check_470db5baf8b0_8.subject = .yes ∧
      ∀ v ∈ check_470db5baf8b0_8.verbs, e.measure v check_470db5baf8b0_8.subject = .yes) ∧
    review check_470db5baf8b0_8 {e with outcome := f} = ((review check_470db5baf8b0_8 e).1, f check_470db5baf8b0_8.subject) :=
  ⟨recorded_iff check_470db5baf8b0_8 e, outcome_independent check_470db5baf8b0_8 e f⟩
example : tests check_470db5baf8b0_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十二条（节选）　鼓励经营者建立健全商业秘密保护制度，通过明确管理规则、采取技术措施、签订保密协议、开展风险排查和教育培训等方式保护商业秘密。
地方行动与政策成效分开记录
-/
def check_ac3a896e93af_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "经营者建立健全商业秘密保护制度，通过明确管理规则、采取技术措施、签订保密协议、开展风险排查和教育培训等方式保护商业秘密"⟩
theorem rule_ac3a896e93af_42 (e : Evidence) (f : String → Fact) :
    ((review check_ac3a896e93af_42 e).1 = .recorded ↔
      check_ac3a896e93af_42.verbs ≠ [] ∧ e.scope check_ac3a896e93af_42.context = .yes ∧
      e.sameSubject check_ac3a896e93af_42.subject = .yes ∧
      ∀ v ∈ check_ac3a896e93af_42.verbs, e.measure v check_ac3a896e93af_42.subject = .yes) ∧
    review check_ac3a896e93af_42 {e with outcome := f} = ((review check_ac3a896e93af_42 e).1, f check_ac3a896e93af_42.subject) :=
  ⟨recorded_iff check_ac3a896e93af_42 e, outcome_independent check_ac3a896e93af_42 e f⟩
example : tests check_ac3a896e93af_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十六条（节选）　建立健全知识产权纠纷多元化解决机制，推动调解、行政裁决、仲裁、诉讼等纠纷解决途径有效衔接，依法及时化解知识产权纠纷。
地方行动与政策成效分开记录
-/
def check_ac3a896e93af_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "知识产权纠纷多元化解决机制，推动调解、行政裁决、仲裁、诉讼等纠纷解决途径有效衔接，依法及时化解知识产权纠纷"⟩
theorem rule_ac3a896e93af_46 (e : Evidence) (f : String → Fact) :
    ((review check_ac3a896e93af_46 e).1 = .recorded ↔
      check_ac3a896e93af_46.verbs ≠ [] ∧ e.scope check_ac3a896e93af_46.context = .yes ∧
      e.sameSubject check_ac3a896e93af_46.subject = .yes ∧
      ∀ v ∈ check_ac3a896e93af_46.verbs, e.measure v check_ac3a896e93af_46.subject = .yes) ∧
    review check_ac3a896e93af_46 {e with outcome := f} = ((review check_ac3a896e93af_46 e).1, f check_ac3a896e93af_46.subject) :=
  ⟨recorded_iff check_ac3a896e93af_46 e, outcome_independent check_ac3a896e93af_46 e f⟩
example : tests check_ac3a896e93af_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十三条（节选）　加强基础研究能力建设，完善竞争性支持和稳定支持相结合的基础研究投入机制，遵循科学发展规律和人才成长规律，强化项目、人才、基地系统布局，为基础研究提供良好的物质条件和有力的制度保障。
地方行动与政策成效分开记录
-/
def check_513a1b55672b_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "基础研究能力建设，完善竞争性支持和稳定支持相结合的基础研究投入机制，遵循科学发展规律和人才成长规律，强化项目、人才、基地系统布局，为基础研究提供良好的物质条件和有力的制度保障"⟩
theorem rule_513a1b55672b_13 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_13 e).1 = .recorded ↔
      check_513a1b55672b_13.verbs ≠ [] ∧ e.scope check_513a1b55672b_13.context = .yes ∧
      e.sameSubject check_513a1b55672b_13.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_13.verbs, e.measure v check_513a1b55672b_13.subject = .yes) ∧
    review check_513a1b55672b_13 {e with outcome := f} = ((review check_513a1b55672b_13 e).1, f check_513a1b55672b_13.subject) :=
  ⟨recorded_iff check_513a1b55672b_13 e, outcome_independent check_513a1b55672b_13 e f⟩
example : tests check_513a1b55672b_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十六条（节选）　完善学科布局和知识体系建设，推进学科交叉融合，促进基础研究与应用研究协调发展。
地方行动与政策成效分开记录
-/
def check_513a1b55672b_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "学科布局和知识体系建设，推进学科交叉融合，促进基础研究与应用研究协调发展"⟩
theorem rule_513a1b55672b_16 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_16 e).1 = .recorded ↔
      check_513a1b55672b_16.verbs ≠ [] ∧ e.scope check_513a1b55672b_16.context = .yes ∧
      e.sameSubject check_513a1b55672b_16.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_16.verbs, e.measure v check_513a1b55672b_16.subject = .yes) ∧
    review check_513a1b55672b_16 {e with outcome := f} = ((review check_513a1b55672b_16 e).1, f check_513a1b55672b_16.subject) :=
  ⟨recorded_iff check_513a1b55672b_16 e, outcome_independent check_513a1b55672b_16 e f⟩
example : tests check_513a1b55672b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十七条（节选）　强化对基础研究人才的支持，提高基础研究人才队伍质量和水平。
地方行动与政策成效分开记录
-/
def check_513a1b55672b_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "对基础研究人才的支持，提高基础研究人才队伍质量和水平"⟩
theorem rule_513a1b55672b_17 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_17 e).1 = .recorded ↔
      check_513a1b55672b_17.verbs ≠ [] ∧ e.scope check_513a1b55672b_17.context = .yes ∧
      e.sameSubject check_513a1b55672b_17.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_17.verbs, e.measure v check_513a1b55672b_17.subject = .yes) ∧
    review check_513a1b55672b_17 {e with outcome := f} = ((review check_513a1b55672b_17 e).1, f check_513a1b55672b_17.subject) :=
  ⟨recorded_iff check_513a1b55672b_17 e, outcome_independent check_513a1b55672b_17 e f⟩
example : tests check_513a1b55672b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十八条（节选）　支持高等学校加强基础学科建设和基础研究人才培养，推动高等学校基础研究高质量发展。
地方行动与政策成效分开记录
-/
def check_513a1b55672b_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等学校加强基础学科建设和基础研究人才培养，推动高等学校基础研究高质量发展"⟩
theorem rule_513a1b55672b_18 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_18 e).1 = .recorded ↔
      check_513a1b55672b_18.verbs ≠ [] ∧ e.scope check_513a1b55672b_18.context = .yes ∧
      e.sameSubject check_513a1b55672b_18.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_18.verbs, e.measure v check_513a1b55672b_18.subject = .yes) ∧
    review check_513a1b55672b_18 {e with outcome := f} = ((review check_513a1b55672b_18 e).1, f check_513a1b55672b_18.subject) :=
  ⟨recorded_iff check_513a1b55672b_18 e, outcome_independent check_513a1b55672b_18 e f⟩
example : tests check_513a1b55672b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十九条（节选）　实行科学技术人员分类评价制度，改进和完善专业技术职务或者职称评聘办法，突出创新价值、能力、贡献导向，合理确定薪酬待遇、配置学术资源、设置评价周期，形成有利于科学技术人员潜心研究和创新的人才评价体系，激发科学技术人员创新活力。
地方行动与政策成效分开记录
-/
def check_513a1b55672b_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "科学技术人员分类评价制度，改进和完善专业技术职务或者职称评聘办法，突出创新价值、能力、贡献导向，合理确定薪酬待遇、配置学术资源、设置评价周期，形成有利于科学技术人员潜心研究和创新的人才评价体系，激发科学技术人员创新活力"⟩
theorem rule_513a1b55672b_49 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_49 e).1 = .recorded ↔
      check_513a1b55672b_49.verbs ≠ [] ∧ e.scope check_513a1b55672b_49.context = .yes ∧
      e.sameSubject check_513a1b55672b_49.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_49.verbs, e.measure v check_513a1b55672b_49.subject = .yes) ∧
    review check_513a1b55672b_49 {e with outcome := f} = ((review check_513a1b55672b_49 e).1, f check_513a1b55672b_49.subject) :=
  ⟨recorded_iff check_513a1b55672b_49 e, outcome_independent check_513a1b55672b_49 e f⟩
example : tests check_513a1b55672b_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第四十七条（节选）　建立公众参与和社会监督制度。
地方行动与政策成效分开记录
-/
def check_79cf5b887d7a_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "公众参与和社会监督制度"⟩
theorem rule_79cf5b887d7a_47 (e : Evidence) (f : String → Fact) :
    ((review check_79cf5b887d7a_47 e).1 = .recorded ↔
      check_79cf5b887d7a_47.verbs ≠ [] ∧ e.scope check_79cf5b887d7a_47.context = .yes ∧
      e.sameSubject check_79cf5b887d7a_47.subject = .yes ∧
      ∀ v ∈ check_79cf5b887d7a_47.verbs, e.measure v check_79cf5b887d7a_47.subject = .yes) ∧
    review check_79cf5b887d7a_47 {e with outcome := f} = ((review check_79cf5b887d7a_47 e).1, f check_79cf5b887d7a_47.subject) :=
  ⟨recorded_iff check_79cf5b887d7a_47 e, outcome_independent check_79cf5b887d7a_47 e f⟩
example : tests check_79cf5b887d7a_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第七条（节选）　建立全省统一的行政执法监督网络平台，推进执法公开和执法信息共享，提高行政执法监督的信息化和规范化水平。
地方行动与政策成效分开记录
-/
def check_bf93147cfd79_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "全省统一的行政执法监督网络平台，推进执法公开和执法信息共享，提高行政执法监督的信息化和规范化水平"⟩
theorem rule_bf93147cfd79_7 (e : Evidence) (f : String → Fact) :
    ((review check_bf93147cfd79_7 e).1 = .recorded ↔
      check_bf93147cfd79_7.verbs ≠ [] ∧ e.scope check_bf93147cfd79_7.context = .yes ∧
      e.sameSubject check_bf93147cfd79_7.subject = .yes ∧
      ∀ v ∈ check_bf93147cfd79_7.verbs, e.measure v check_bf93147cfd79_7.subject = .yes) ∧
    review check_bf93147cfd79_7 {e with outcome := f} = ((review check_bf93147cfd79_7 e).1, f check_bf93147cfd79_7.subject) :=
  ⟨recorded_iff check_bf93147cfd79_7 e, outcome_independent check_bf93147cfd79_7 e f⟩
example : tests check_bf93147cfd79_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第八条（节选）　加强野生动物保护的宣传教育和科学知识普及工作。
地方行动与政策成效分开记录
-/
def check_47e0ed5558c2_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "野生动物保护的宣传教育和科学知识普及工作"⟩
theorem rule_47e0ed5558c2_8 (e : Evidence) (f : String → Fact) :
    ((review check_47e0ed5558c2_8 e).1 = .recorded ↔
      check_47e0ed5558c2_8.verbs ≠ [] ∧ e.scope check_47e0ed5558c2_8.context = .yes ∧
      e.sameSubject check_47e0ed5558c2_8.subject = .yes ∧
      ∀ v ∈ check_47e0ed5558c2_8.verbs, e.measure v check_47e0ed5558c2_8.subject = .yes) ∧
    review check_47e0ed5558c2_8 {e with outcome := f} = ((review check_47e0ed5558c2_8 e).1, f check_47e0ed5558c2_8.subject) :=
  ⟨recorded_iff check_47e0ed5558c2_8 e, outcome_independent check_47e0ed5558c2_8 e f⟩
example : tests check_47e0ed5558c2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十三条（节选）　提倡营造混交林，逐步改变森林生态环境，提高森林抗御自然灾害的能力。
地方行动与政策成效分开记录
-/
def check_97747815740f_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "营造混交林，逐步改变森林生态环境，提高森林抗御自然灾害的能力"⟩
theorem rule_97747815740f_23 (e : Evidence) (f : String → Fact) :
    ((review check_97747815740f_23 e).1 = .recorded ↔
      check_97747815740f_23.verbs ≠ [] ∧ e.scope check_97747815740f_23.context = .yes ∧
      e.sameSubject check_97747815740f_23.subject = .yes ∧
      ∀ v ∈ check_97747815740f_23.verbs, e.measure v check_97747815740f_23.subject = .yes) ∧
    review check_97747815740f_23 {e with outcome := f} = ((review check_97747815740f_23 e).1, f check_97747815740f_23.subject) :=
  ⟨recorded_iff check_97747815740f_23 e, outcome_independent check_97747815740f_23 e f⟩
example : tests check_97747815740f_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第六条（节选）　建立健全预防职务犯罪工作领导体制和工作机制。
地方行动与政策成效分开记录
-/
def check_8459f33416d3_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "预防职务犯罪工作领导体制和工作机制"⟩
theorem rule_8459f33416d3_6 (e : Evidence) (f : String → Fact) :
    ((review check_8459f33416d3_6 e).1 = .recorded ↔
      check_8459f33416d3_6.verbs ≠ [] ∧ e.scope check_8459f33416d3_6.context = .yes ∧
      e.sameSubject check_8459f33416d3_6.subject = .yes ∧
      ∀ v ∈ check_8459f33416d3_6.verbs, e.measure v check_8459f33416d3_6.subject = .yes) ∧
    review check_8459f33416d3_6 {e with outcome := f} = ((review check_8459f33416d3_6 e).1, f check_8459f33416d3_6.subject) :=
  ⟨recorded_iff check_8459f33416d3_6 e, outcome_independent check_8459f33416d3_6 e f⟩
example : tests check_8459f33416d3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二十二条（节选）　省、市（州）、县（市、区）预防职务犯罪工作领导机构及其办事机构开展职务犯罪预防工作，所需经费由同级财政给予保障，实行专款专用和专项管理。
地方行动与政策成效分开记录
-/
def check_8459f33416d3_22 : Rule :=
  ⟨"省、市（州）、县（市、区）预防职务犯罪工作领导机构及其办事机构", ["开展"], "职务犯罪预防工作，所需经费由同级财政给予保障，实行专款专用和专项管理"⟩
theorem rule_8459f33416d3_22 (e : Evidence) (f : String → Fact) :
    ((review check_8459f33416d3_22 e).1 = .recorded ↔
      check_8459f33416d3_22.verbs ≠ [] ∧ e.scope check_8459f33416d3_22.context = .yes ∧
      e.sameSubject check_8459f33416d3_22.subject = .yes ∧
      ∀ v ∈ check_8459f33416d3_22.verbs, e.measure v check_8459f33416d3_22.subject = .yes) ∧
    review check_8459f33416d3_22 {e with outcome := f} = ((review check_8459f33416d3_22 e).1, f check_8459f33416d3_22.subject) :=
  ⟨recorded_iff check_8459f33416d3_22 e, outcome_independent check_8459f33416d3_22 e f⟩
example : tests check_8459f33416d3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
