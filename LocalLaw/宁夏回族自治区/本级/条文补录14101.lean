import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十一条（节选）　自治区人民政府建立和完善科学技术奖励制度，对在科学技术进步活动中做出重要贡献的组织和个人，给予表彰奖励。
两项措施逐项核对
-/
def check_898d4aa30c8c_11 : Rule :=
  ⟨"自治区人民政府", ["建立", "完善"], "科学技术奖励制度，对在科学技术进步活动中做出重要贡献的组织和个人，给予表彰奖励"⟩
theorem rule_898d4aa30c8c_11 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_11 e).1 = .recorded ↔
      check_898d4aa30c8c_11.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_11.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_11.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_11.verbs, e.measure v check_898d4aa30c8c_11.subject = .yes) ∧
    review check_898d4aa30c8c_11 {e with outcome := f} = ((review check_898d4aa30c8c_11 e).1, f check_898d4aa30c8c_11.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_11 e, outcome_independent check_898d4aa30c8c_11 e f⟩
example : tests check_898d4aa30c8c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十二条（节选）　自治区加强基础研究能力建设，鼓励科学技术研究开发机构、高等学校、企业等加强基础研究，推动原始创新，提升科学技术源头供给能力。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_12 : Rule :=
  ⟨"自治区", ["加强"], "基础研究能力建设，鼓励科学技术研究开发机构、高等学校、企业等加强基础研究，推动原始创新，提升科学技术源头供给能力"⟩
theorem rule_898d4aa30c8c_12 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_12 e).1 = .recorded ↔
      check_898d4aa30c8c_12.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_12.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_12.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_12.verbs, e.measure v check_898d4aa30c8c_12.subject = .yes) ∧
    review check_898d4aa30c8c_12 {e with outcome := f} = ((review check_898d4aa30c8c_12 e).1, f check_898d4aa30c8c_12.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_12 e, outcome_independent check_898d4aa30c8c_12 e f⟩
example : tests check_898d4aa30c8c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十七条（节选）　自治区建立和完善科研攻关协调机制，围绕产业发展、生态保护和民生保障等重大需求，加强重点领域项目、人才、平台、资金一体化配置，推动产学研紧密合作。
两项措施逐项核对
-/
def check_898d4aa30c8c_17 : Rule :=
  ⟨"自治区", ["建立", "完善"], "科研攻关协调机制，围绕产业发展、生态保护和民生保障等重大需求，加强重点领域项目、人才、平台、资金一体化配置，推动产学研紧密合作"⟩
theorem rule_898d4aa30c8c_17 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_17 e).1 = .recorded ↔
      check_898d4aa30c8c_17.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_17.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_17.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_17.verbs, e.measure v check_898d4aa30c8c_17.subject = .yes) ∧
    review check_898d4aa30c8c_17 {e with outcome := f} = ((review check_898d4aa30c8c_17 e).1, f check_898d4aa30c8c_17.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_17 e, outcome_independent check_898d4aa30c8c_17 e f⟩
example : tests check_898d4aa30c8c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十一条（节选）　县级以上人民政府建立科技金融服务体系，完善风险补偿机制，支持商业银行、担保机构、保险机构等创新金融产品，开展股权投资、债权融资、科技保险、知识产权质押等科技金融服务。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_31 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "科技金融服务体系，完善风险补偿机制，支持商业银行、担保机构、保险机构等创新金融产品，开展股权投资、债权融资、科技保险、知识产权质押等科技金融服务"⟩
theorem rule_898d4aa30c8c_31 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_31 e).1 = .recorded ↔
      check_898d4aa30c8c_31.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_31.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_31.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_31.verbs, e.measure v check_898d4aa30c8c_31.subject = .yes) ∧
    review check_898d4aa30c8c_31 {e with outcome := f} = ((review check_898d4aa30c8c_31 e).1, f check_898d4aa30c8c_31.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_31 e, outcome_independent check_898d4aa30c8c_31 e f⟩
example : tests check_898d4aa30c8c_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十四条（节选）　鼓励社会力量创办的科学技术研究开发机构，在合理范围内实行科学技术资源开放共享。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_34 : Rule :=
  ⟨"", ["鼓励"], "社会力量创办的科学技术研究开发机构，在合理范围内实行科学技术资源开放共享"⟩
theorem rule_898d4aa30c8c_34 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_34 e).1 = .recorded ↔
      check_898d4aa30c8c_34.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_34.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_34.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_34.verbs, e.measure v check_898d4aa30c8c_34.subject = .yes) ∧
    review check_898d4aa30c8c_34 {e with outcome := f} = ((review check_898d4aa30c8c_34 e).1, f check_898d4aa30c8c_34.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_34 e, outcome_independent check_898d4aa30c8c_34 e f⟩
example : tests check_898d4aa30c8c_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十五条（节选）　县级以上人民政府完善利用财政性资金设立的科学技术研究开发机构的评估制度，将产业关键技术突破、创新产品研发、成果转化应用、支撑经济社会发展和履行社会责任效果等方面纳入评估范围，评估结果作为机构设立、支持、调整、终止的依据。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_35 : Rule :=
  ⟨"县级以上人民政府", ["完善"], "利用财政性资金设立的科学技术研究开发机构的评估制度，将产业关键技术突破、创新产品研发、成果转化应用、支撑经济社会发展和履行社会责任效果等方面纳入评估范围，评估结果作为机构设立、支持、调整、终止的依据"⟩
theorem rule_898d4aa30c8c_35 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_35 e).1 = .recorded ↔
      check_898d4aa30c8c_35.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_35.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_35.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_35.verbs, e.measure v check_898d4aa30c8c_35.subject = .yes) ∧
    review check_898d4aa30c8c_35 {e with outcome := f} = ((review check_898d4aa30c8c_35 e).1, f check_898d4aa30c8c_35.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_35 e, outcome_independent check_898d4aa30c8c_35 e f⟩
example : tests check_898d4aa30c8c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十八条（节选）　鼓励和支持科学技术研究开发机构、高等学校和企业事业单位等，通过顾问指导、挂职兼职、项目合作、技术咨询、特聘返聘等方式，柔性引进创新创业人才及团队。
两项措施逐项核对
-/
def check_898d4aa30c8c_38 : Rule :=
  ⟨"", ["鼓励", "支持"], "科学技术研究开发机构、高等学校和企业事业单位等，通过顾问指导、挂职兼职、项目合作、技术咨询、特聘返聘等方式，柔性引进创新创业人才及团队"⟩
theorem rule_898d4aa30c8c_38 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_38 e).1 = .recorded ↔
      check_898d4aa30c8c_38.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_38.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_38.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_38.verbs, e.measure v check_898d4aa30c8c_38.subject = .yes) ∧
    review check_898d4aa30c8c_38 {e with outcome := f} = ((review check_898d4aa30c8c_38 e).1, f check_898d4aa30c8c_38.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_38 e, outcome_independent check_898d4aa30c8c_38 e f⟩
example : tests check_898d4aa30c8c_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十条（节选）　鼓励科学技术研究开发机构、高等学校、企业等采取股权、期权、分红等方式激励科学技术人员。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_40 : Rule :=
  ⟨"", ["鼓励"], "科学技术研究开发机构、高等学校、企业等采取股权、期权、分红等方式激励科学技术人员"⟩
theorem rule_898d4aa30c8c_40 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_40 e).1 = .recorded ↔
      check_898d4aa30c8c_40.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_40.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_40.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_40.verbs, e.measure v check_898d4aa30c8c_40.subject = .yes) ∧
    review check_898d4aa30c8c_40 {e with outcome := f} = ((review check_898d4aa30c8c_40 e).1, f check_898d4aa30c8c_40.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_40 e, outcome_independent check_898d4aa30c8c_40 e f⟩
example : tests check_898d4aa30c8c_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十六条（节选）　自治区鼓励国内外科学技术人员承担和参与自治区科学技术计划项目。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_46 : Rule :=
  ⟨"自治区", ["鼓励"], "国内外科学技术人员承担和参与自治区科学技术计划项目"⟩
theorem rule_898d4aa30c8c_46 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_46 e).1 = .recorded ↔
      check_898d4aa30c8c_46.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_46.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_46.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_46.verbs, e.measure v check_898d4aa30c8c_46.subject = .yes) ∧
    review check_898d4aa30c8c_46 {e with outcome := f} = ((review check_898d4aa30c8c_46 e).1, f check_898d4aa30c8c_46.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_46 e, outcome_independent check_898d4aa30c8c_46 e f⟩
example : tests check_898d4aa30c8c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十七条（节选）　自治区鼓励国内外人才带项目、带成果、带资金来自治区创新创业，支持国内外科学技术研究开发机构、高等学校在自治区设立研究开发平台和科技成果转化基地。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_47 : Rule :=
  ⟨"自治区", ["鼓励"], "国内外人才带项目、带成果、带资金来自治区创新创业，支持国内外科学技术研究开发机构、高等学校在自治区设立研究开发平台和科技成果转化基地"⟩
theorem rule_898d4aa30c8c_47 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_47 e).1 = .recorded ↔
      check_898d4aa30c8c_47.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_47.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_47.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_47.verbs, e.measure v check_898d4aa30c8c_47.subject = .yes) ∧
    review check_898d4aa30c8c_47 {e with outcome := f} = ((review check_898d4aa30c8c_47 e).1, f check_898d4aa30c8c_47.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_47 e, outcome_independent check_898d4aa30c8c_47 e f⟩
example : tests check_898d4aa30c8c_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十九条（节选）　自治区加强对各类科技园区规划建设、产业发展和创新资源配置的统筹，鼓励科教创新资源富集、产业优势明显的地方建立高新技术产业开发区、科技园区等区域创新承载区，发挥集聚和示范带动作用。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_49 : Rule :=
  ⟨"自治区", ["加强"], "对各类科技园区规划建设、产业发展和创新资源配置的统筹，鼓励科教创新资源富集、产业优势明显的地方建立高新技术产业开发区、科技园区等区域创新承载区，发挥集聚和示范带动作用"⟩
theorem rule_898d4aa30c8c_49 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_49 e).1 = .recorded ↔
      check_898d4aa30c8c_49.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_49.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_49.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_49.verbs, e.measure v check_898d4aa30c8c_49.subject = .yes) ∧
    review check_898d4aa30c8c_49 {e with outcome := f} = ((review check_898d4aa30c8c_49 e).1, f check_898d4aa30c8c_49.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_49 e, outcome_independent check_898d4aa30c8c_49 e f⟩
example : tests check_898d4aa30c8c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二十三条（节选）　鼓励社会公众参与商业保险和互助保险，建立风险分担机制。
工作措施与目标分列核对
-/
def check_92ca26063da8_23 : Rule :=
  ⟨"", ["鼓励"], "社会公众参与商业保险和互助保险，建立风险分担机制"⟩
theorem rule_92ca26063da8_23 (e : Evidence) (f : String → Fact) :
    ((review check_92ca26063da8_23 e).1 = .recorded ↔
      check_92ca26063da8_23.verbs ≠ [] ∧ e.scope check_92ca26063da8_23.context = .yes ∧
      e.sameSubject check_92ca26063da8_23.subject = .yes ∧
      ∀ v ∈ check_92ca26063da8_23.verbs, e.measure v check_92ca26063da8_23.subject = .yes) ∧
    review check_92ca26063da8_23 {e with outcome := f} = ((review check_92ca26063da8_23 e).1, f check_92ca26063da8_23.subject) :=
  ⟨recorded_iff check_92ca26063da8_23 e, outcome_independent check_92ca26063da8_23 e f⟩
example : tests check_92ca26063da8_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十六条（节选）　鼓励新建居住建筑实施全装修。
工作措施与目标分列核对
-/
def check_91cf92da8b5d_36 : Rule :=
  ⟨"", ["鼓励"], "新建居住建筑实施全装修"⟩
theorem rule_91cf92da8b5d_36 (e : Evidence) (f : String → Fact) :
    ((review check_91cf92da8b5d_36 e).1 = .recorded ↔
      check_91cf92da8b5d_36.verbs ≠ [] ∧ e.scope check_91cf92da8b5d_36.context = .yes ∧
      e.sameSubject check_91cf92da8b5d_36.subject = .yes ∧
      ∀ v ∈ check_91cf92da8b5d_36.verbs, e.measure v check_91cf92da8b5d_36.subject = .yes) ∧
    review check_91cf92da8b5d_36 {e with outcome := f} = ((review check_91cf92da8b5d_36 e).1, f check_91cf92da8b5d_36.subject) :=
  ⟨recorded_iff check_91cf92da8b5d_36 e, outcome_independent check_91cf92da8b5d_36 e f⟩
example : tests check_91cf92da8b5d_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十七条（节选）　鼓励工业园区、旅游集中服务区、生态园区、大型商业设施等能源负荷中心建设区域分布式能源系统或者楼宇分布式能源系统。
工作措施与目标分列核对
-/
def check_91cf92da8b5d_37 : Rule :=
  ⟨"", ["鼓励"], "工业园区、旅游集中服务区、生态园区、大型商业设施等能源负荷中心建设区域分布式能源系统或者楼宇分布式能源系统"⟩
theorem rule_91cf92da8b5d_37 (e : Evidence) (f : String → Fact) :
    ((review check_91cf92da8b5d_37 e).1 = .recorded ↔
      check_91cf92da8b5d_37.verbs ≠ [] ∧ e.scope check_91cf92da8b5d_37.context = .yes ∧
      e.sameSubject check_91cf92da8b5d_37.subject = .yes ∧
      ∀ v ∈ check_91cf92da8b5d_37.verbs, e.measure v check_91cf92da8b5d_37.subject = .yes) ∧
    review check_91cf92da8b5d_37 {e with outcome := f} = ((review check_91cf92da8b5d_37 e).1, f check_91cf92da8b5d_37.subject) :=
  ⟨recorded_iff check_91cf92da8b5d_37 e, outcome_independent check_91cf92da8b5d_37 e f⟩
example : tests check_91cf92da8b5d_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十八条（节选）　鼓励企业和相关机构发展绿色建筑服务产业。
工作措施与目标分列核对
-/
def check_91cf92da8b5d_38 : Rule :=
  ⟨"", ["鼓励"], "企业和相关机构发展绿色建筑服务产业"⟩
theorem rule_91cf92da8b5d_38 (e : Evidence) (f : String → Fact) :
    ((review check_91cf92da8b5d_38 e).1 = .recorded ↔
      check_91cf92da8b5d_38.verbs ≠ [] ∧ e.scope check_91cf92da8b5d_38.context = .yes ∧
      e.sameSubject check_91cf92da8b5d_38.subject = .yes ∧
      ∀ v ∈ check_91cf92da8b5d_38.verbs, e.measure v check_91cf92da8b5d_38.subject = .yes) ∧
    review check_91cf92da8b5d_38 {e with outcome := f} = ((review check_91cf92da8b5d_38 e).1, f check_91cf92da8b5d_38.subject) :=
  ⟨recorded_iff check_91cf92da8b5d_38 e, outcome_independent check_91cf92da8b5d_38 e f⟩
example : tests check_91cf92da8b5d_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十一条（节选）　鼓励企业、农村集体经济组织、社会组织和个人为老年人购买商业保险。
工作措施与目标分列核对
-/
def check_3a8c87355fcf_21 : Rule :=
  ⟨"", ["鼓励"], "企业、农村集体经济组织、社会组织和个人为老年人购买商业保险"⟩
theorem rule_3a8c87355fcf_21 (e : Evidence) (f : String → Fact) :
    ((review check_3a8c87355fcf_21 e).1 = .recorded ↔
      check_3a8c87355fcf_21.verbs ≠ [] ∧ e.scope check_3a8c87355fcf_21.context = .yes ∧
      e.sameSubject check_3a8c87355fcf_21.subject = .yes ∧
      ∀ v ∈ check_3a8c87355fcf_21.verbs, e.measure v check_3a8c87355fcf_21.subject = .yes) ∧
    review check_3a8c87355fcf_21 {e with outcome := f} = ((review check_3a8c87355fcf_21 e).1, f check_3a8c87355fcf_21.subject) :=
  ⟨recorded_iff check_3a8c87355fcf_21 e, outcome_independent check_3a8c87355fcf_21 e f⟩
example : tests check_3a8c87355fcf_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十四条（节选）　鼓励社会力量投资兴办的文化体育场所对老年人提供优惠票价，为老年文艺体育团体演出、排练优惠提供场地。
工作措施与目标分列核对
-/
def check_3a8c87355fcf_34 : Rule :=
  ⟨"", ["鼓励"], "社会力量投资兴办的文化体育场所对老年人提供优惠票价，为老年文艺体育团体演出、排练优惠提供场地"⟩
theorem rule_3a8c87355fcf_34 (e : Evidence) (f : String → Fact) :
    ((review check_3a8c87355fcf_34 e).1 = .recorded ↔
      check_3a8c87355fcf_34.verbs ≠ [] ∧ e.scope check_3a8c87355fcf_34.context = .yes ∧
      e.sameSubject check_3a8c87355fcf_34.subject = .yes ∧
      ∀ v ∈ check_3a8c87355fcf_34.verbs, e.measure v check_3a8c87355fcf_34.subject = .yes) ∧
    review check_3a8c87355fcf_34 {e with outcome := f} = ((review check_3a8c87355fcf_34 e).1, f check_3a8c87355fcf_34.subject) :=
  ⟨recorded_iff check_3a8c87355fcf_34 e, outcome_independent check_3a8c87355fcf_34 e f⟩
example : tests check_3a8c87355fcf_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四条（节选）　自治区实行水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产，发展节水型产业，加快建设节水型社会。
工作措施与目标分列核对
-/
def check_fb7cbc8ec7c5_4 : Rule :=
  ⟨"自治区", ["实行"], "水资源刚性约束制度，坚持以水定城、以水定地、以水定人、以水定产，发展节水型产业，加快建设节水型社会"⟩
theorem rule_fb7cbc8ec7c5_4 (e : Evidence) (f : String → Fact) :
    ((review check_fb7cbc8ec7c5_4 e).1 = .recorded ↔
      check_fb7cbc8ec7c5_4.verbs ≠ [] ∧ e.scope check_fb7cbc8ec7c5_4.context = .yes ∧
      e.sameSubject check_fb7cbc8ec7c5_4.subject = .yes ∧
      ∀ v ∈ check_fb7cbc8ec7c5_4.verbs, e.measure v check_fb7cbc8ec7c5_4.subject = .yes) ∧
    review check_fb7cbc8ec7c5_4 {e with outcome := f} = ((review check_fb7cbc8ec7c5_4 e).1, f check_fb7cbc8ec7c5_4.subject) :=
  ⟨recorded_iff check_fb7cbc8ec7c5_4 e, outcome_independent check_fb7cbc8ec7c5_4 e f⟩
example : tests check_fb7cbc8ec7c5_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十条（节选）　自治区实行用水总量和用水强度控制制度，建立健全自治区、设区的市、县（市、区）行政区域用水总量和用水强度控制指标体系。
工作措施与目标分列核对
-/
def check_fb7cbc8ec7c5_10 : Rule :=
  ⟨"自治区", ["实行"], "用水总量和用水强度控制制度，建立健全自治区、设区的市、县（市、区）行政区域用水总量和用水强度控制指标体系"⟩
theorem rule_fb7cbc8ec7c5_10 (e : Evidence) (f : String → Fact) :
    ((review check_fb7cbc8ec7c5_10 e).1 = .recorded ↔
      check_fb7cbc8ec7c5_10.verbs ≠ [] ∧ e.scope check_fb7cbc8ec7c5_10.context = .yes ∧
      e.sameSubject check_fb7cbc8ec7c5_10.subject = .yes ∧
      ∀ v ∈ check_fb7cbc8ec7c5_10.verbs, e.measure v check_fb7cbc8ec7c5_10.subject = .yes) ∧
    review check_fb7cbc8ec7c5_10 {e with outcome := f} = ((review check_fb7cbc8ec7c5_10 e).1, f check_fb7cbc8ec7c5_10.subject) :=
  ⟨recorded_iff check_fb7cbc8ec7c5_10 e, outcome_independent check_fb7cbc8ec7c5_10 e f⟩
example : tests check_fb7cbc8ec7c5_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十九条（节选）　县级以上人民政府加强对城市建成区内生产、生活、生态用水的统筹，将节水要求落实到城市规划、建设、治理的各个环节，全面推进节水型城市建设。
工作措施与目标分列核对
-/
def check_fb7cbc8ec7c5_29 : Rule :=
  ⟨"县级以上人民政府", ["加强"], "对城市建成区内生产、生活、生态用水的统筹，将节水要求落实到城市规划、建设、治理的各个环节，全面推进节水型城市建设"⟩
theorem rule_fb7cbc8ec7c5_29 (e : Evidence) (f : String → Fact) :
    ((review check_fb7cbc8ec7c5_29 e).1 = .recorded ↔
      check_fb7cbc8ec7c5_29.verbs ≠ [] ∧ e.scope check_fb7cbc8ec7c5_29.context = .yes ∧
      e.sameSubject check_fb7cbc8ec7c5_29.subject = .yes ∧
      ∀ v ∈ check_fb7cbc8ec7c5_29.verbs, e.measure v check_fb7cbc8ec7c5_29.subject = .yes) ∧
    review check_fb7cbc8ec7c5_29 {e with outcome := f} = ((review check_fb7cbc8ec7c5_29 e).1, f check_fb7cbc8ec7c5_29.subject) :=
  ⟨recorded_iff check_fb7cbc8ec7c5_29 e, outcome_independent check_fb7cbc8ec7c5_29 e f⟩
example : tests check_fb7cbc8ec7c5_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十八条（节选）　鼓励依法取得用水权的用水户实行节余用水权交易。
工作措施与目标分列核对
-/
def check_fb7cbc8ec7c5_38 : Rule :=
  ⟨"", ["鼓励"], "依法取得用水权的用水户实行节余用水权交易"⟩
theorem rule_fb7cbc8ec7c5_38 (e : Evidence) (f : String → Fact) :
    ((review check_fb7cbc8ec7c5_38 e).1 = .recorded ↔
      check_fb7cbc8ec7c5_38.verbs ≠ [] ∧ e.scope check_fb7cbc8ec7c5_38.context = .yes ∧
      e.sameSubject check_fb7cbc8ec7c5_38.subject = .yes ∧
      ∀ v ∈ check_fb7cbc8ec7c5_38.verbs, e.measure v check_fb7cbc8ec7c5_38.subject = .yes) ∧
    review check_fb7cbc8ec7c5_38 {e with outcome := f} = ((review check_fb7cbc8ec7c5_38 e).1, f check_fb7cbc8ec7c5_38.subject) :=
  ⟨recorded_iff check_fb7cbc8ec7c5_38 e, outcome_independent check_fb7cbc8ec7c5_38 e f⟩
example : tests check_fb7cbc8ec7c5_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十三条（节选）　鼓励和支持产区内酿酒葡萄生产经营者通过承包、租赁、股份合作等方式，建设规模化、标准化的酿酒葡萄种植基地。
两项措施逐项核对
-/
def check_c53e3c463fea_13 : Rule :=
  ⟨"", ["鼓励", "支持"], "产区内酿酒葡萄生产经营者通过承包、租赁、股份合作等方式，建设规模化、标准化的酿酒葡萄种植基地"⟩
theorem rule_c53e3c463fea_13 (e : Evidence) (f : String → Fact) :
    ((review check_c53e3c463fea_13 e).1 = .recorded ↔
      check_c53e3c463fea_13.verbs ≠ [] ∧ e.scope check_c53e3c463fea_13.context = .yes ∧
      e.sameSubject check_c53e3c463fea_13.subject = .yes ∧
      ∀ v ∈ check_c53e3c463fea_13.verbs, e.measure v check_c53e3c463fea_13.subject = .yes) ∧
    review check_c53e3c463fea_13 {e with outcome := f} = ((review check_c53e3c463fea_13 e).1, f check_c53e3c463fea_13.subject) :=
  ⟨recorded_iff check_c53e3c463fea_13 e, outcome_independent check_c53e3c463fea_13 e f⟩
example : tests check_c53e3c463fea_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十条（节选）　自治区建立酿酒葡萄种植基地、葡萄酒庄分级分类制度，促进酿酒葡萄种植基地、葡萄酒庄规范化发展。
工作措施与目标分列核对
-/
def check_c53e3c463fea_20 : Rule :=
  ⟨"自治区", ["建立"], "酿酒葡萄种植基地、葡萄酒庄分级分类制度，促进酿酒葡萄种植基地、葡萄酒庄规范化发展"⟩
theorem rule_c53e3c463fea_20 (e : Evidence) (f : String → Fact) :
    ((review check_c53e3c463fea_20 e).1 = .recorded ↔
      check_c53e3c463fea_20.verbs ≠ [] ∧ e.scope check_c53e3c463fea_20.context = .yes ∧
      e.sameSubject check_c53e3c463fea_20.subject = .yes ∧
      ∀ v ∈ check_c53e3c463fea_20.verbs, e.measure v check_c53e3c463fea_20.subject = .yes) ∧
    review check_c53e3c463fea_20 {e with outcome := f} = ((review check_c53e3c463fea_20 e).1, f check_c53e3c463fea_20.subject) :=
  ⟨recorded_iff check_c53e3c463fea_20 e, outcome_independent check_c53e3c463fea_20 e f⟩
example : tests check_c53e3c463fea_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十条（节选）　鼓励葡萄酒生产经营者采用信息化手段依法采集、留存生产经营信息。
工作措施与目标分列核对
-/
def check_c53e3c463fea_30 : Rule :=
  ⟨"", ["鼓励"], "葡萄酒生产经营者采用信息化手段依法采集、留存生产经营信息"⟩
theorem rule_c53e3c463fea_30 (e : Evidence) (f : String → Fact) :
    ((review check_c53e3c463fea_30 e).1 = .recorded ↔
      check_c53e3c463fea_30.verbs ≠ [] ∧ e.scope check_c53e3c463fea_30.context = .yes ∧
      e.sameSubject check_c53e3c463fea_30.subject = .yes ∧
      ∀ v ∈ check_c53e3c463fea_30.verbs, e.measure v check_c53e3c463fea_30.subject = .yes) ∧
    review check_c53e3c463fea_30 {e with outcome := f} = ((review check_c53e3c463fea_30 e).1, f check_c53e3c463fea_30.subject) :=
  ⟨recorded_iff check_c53e3c463fea_30 e, outcome_independent check_c53e3c463fea_30 e f⟩
example : tests check_c53e3c463fea_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十四条（节选）　支持生产经营者研发、引进、推广清洁生产技术和设备，推广酿酒葡萄枝叶、皮渣等资源化综合利用，推动葡萄酒产业绿色低碳循环发展。
工作措施与目标分列核对
-/
def check_c53e3c463fea_44 : Rule :=
  ⟨"", ["支持"], "生产经营者研发、引进、推广清洁生产技术和设备，推广酿酒葡萄枝叶、皮渣等资源化综合利用，推动葡萄酒产业绿色低碳循环发展"⟩
theorem rule_c53e3c463fea_44 (e : Evidence) (f : String → Fact) :
    ((review check_c53e3c463fea_44 e).1 = .recorded ↔
      check_c53e3c463fea_44.verbs ≠ [] ∧ e.scope check_c53e3c463fea_44.context = .yes ∧
      e.sameSubject check_c53e3c463fea_44.subject = .yes ∧
      ∀ v ∈ check_c53e3c463fea_44.verbs, e.measure v check_c53e3c463fea_44.subject = .yes) ∧
    review check_c53e3c463fea_44 {e with outcome := f} = ((review check_c53e3c463fea_44 e).1, f check_c53e3c463fea_44.subject) :=
  ⟨recorded_iff check_c53e3c463fea_44 e, outcome_independent check_c53e3c463fea_44 e f⟩
example : tests check_c53e3c463fea_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十七条（节选）　鼓励和支持发展快递业务，满足社会各方面的需要。
两项措施逐项核对
-/
def check_4014c059d9c5_37 : Rule :=
  ⟨"", ["鼓励", "支持"], "发展快递业务，满足社会各方面的需要"⟩
theorem rule_4014c059d9c5_37 (e : Evidence) (f : String → Fact) :
    ((review check_4014c059d9c5_37 e).1 = .recorded ↔
      check_4014c059d9c5_37.verbs ≠ [] ∧ e.scope check_4014c059d9c5_37.context = .yes ∧
      e.sameSubject check_4014c059d9c5_37.subject = .yes ∧
      ∀ v ∈ check_4014c059d9c5_37.verbs, e.measure v check_4014c059d9c5_37.subject = .yes) ∧
    review check_4014c059d9c5_37 {e with outcome := f} = ((review check_4014c059d9c5_37 e).1, f check_4014c059d9c5_37.subject) :=
  ⟨recorded_iff check_4014c059d9c5_37 e, outcome_independent check_4014c059d9c5_37 e f⟩
example : tests check_4014c059d9c5_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十二条（节选）　长城所在地县级以上人民政府建立长城沿线非物质文化遗产保护协同发展机制，组织长城沿线非物质文化遗产资源调查，开发长城文化沿线非物质文化遗产主题旅游线路。
工作措施与目标分列核对
-/
def check_0653c7d0b8f3_32 : Rule :=
  ⟨"长城所在地县级以上人民政府", ["建立"], "长城沿线非物质文化遗产保护协同发展机制，组织长城沿线非物质文化遗产资源调查，开发长城文化沿线非物质文化遗产主题旅游线路"⟩
theorem rule_0653c7d0b8f3_32 (e : Evidence) (f : String → Fact) :
    ((review check_0653c7d0b8f3_32 e).1 = .recorded ↔
      check_0653c7d0b8f3_32.verbs ≠ [] ∧ e.scope check_0653c7d0b8f3_32.context = .yes ∧
      e.sameSubject check_0653c7d0b8f3_32.subject = .yes ∧
      ∀ v ∈ check_0653c7d0b8f3_32.verbs, e.measure v check_0653c7d0b8f3_32.subject = .yes) ∧
    review check_0653c7d0b8f3_32 {e with outcome := f} = ((review check_0653c7d0b8f3_32 e).1, f check_0653c7d0b8f3_32.subject) :=
  ⟨recorded_iff check_0653c7d0b8f3_32 e, outcome_independent check_0653c7d0b8f3_32 e f⟩
example : tests check_0653c7d0b8f3_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
