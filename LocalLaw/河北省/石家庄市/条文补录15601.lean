import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二十二条（节选）　完善产学研用相结合的人才培养机制，鼓励企业、科研院所与高等院校联合培养重点行业、重点领域、战略性新兴产业急需人才。
地方行动与政策成效分开记录
-/
def check_39923fbda589_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "产学研用相结合的人才培养机制，鼓励企业、科研院所与高等院校联合培养重点行业、重点领域、战略性新兴产业急需人才"⟩
theorem rule_39923fbda589_22 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_22 e).1 = .recorded ↔
      check_39923fbda589_22.verbs ≠ [] ∧ e.scope check_39923fbda589_22.context = .yes ∧
      e.sameSubject check_39923fbda589_22.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_22.verbs, e.measure v check_39923fbda589_22.subject = .yes) ∧
    review check_39923fbda589_22 {e with outcome := f} = ((review check_39923fbda589_22 e).1, f check_39923fbda589_22.subject) :=
  ⟨recorded_iff check_39923fbda589_22 e, outcome_independent check_39923fbda589_22 e f⟩
example : tests check_39923fbda589_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二十五条（节选）　健全农村实用人才教育培训网络，推进农村实用人才带头人素质提升和新农村实用人才培训工程，实施现代农业人才支撑计划，增强农村实用人才服务发展的能力。
地方行动与政策成效分开记录
-/
def check_39923fbda589_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "农村实用人才教育培训网络，推进农村实用人才带头人素质提升和新农村实用人才培训工程，实施现代农业人才支撑计划，增强农村实用人才服务发展的能力"⟩
theorem rule_39923fbda589_25 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_25 e).1 = .recorded ↔
      check_39923fbda589_25.verbs ≠ [] ∧ e.scope check_39923fbda589_25.context = .yes ∧
      e.sameSubject check_39923fbda589_25.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_25.verbs, e.measure v check_39923fbda589_25.subject = .yes) ∧
    review check_39923fbda589_25 {e with outcome := f} = ((review check_39923fbda589_25 e).1, f check_39923fbda589_25.subject) :=
  ⟨recorded_iff check_39923fbda589_25 e, outcome_independent check_39923fbda589_25 e f⟩
example : tests check_39923fbda589_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二十六条（节选）　建立社会工作人才培养体系，培养职业化、专业化的社会工作人才。
地方行动与政策成效分开记录
-/
def check_39923fbda589_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "社会工作人才培养体系，培养职业化、专业化的社会工作人才"⟩
theorem rule_39923fbda589_26 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_26 e).1 = .recorded ↔
      check_39923fbda589_26.verbs ≠ [] ∧ e.scope check_39923fbda589_26.context = .yes ∧
      e.sameSubject check_39923fbda589_26.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_26.verbs, e.measure v check_39923fbda589_26.subject = .yes) ∧
    review check_39923fbda589_26 {e with outcome := f} = ((review check_39923fbda589_26 e).1, f check_39923fbda589_26.subject) :=
  ⟨recorded_iff check_39923fbda589_26 e, outcome_independent check_39923fbda589_26 e f⟩
example : tests check_39923fbda589_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十条（节选）　加强政治引领和政治吸纳，注重从各类人才中推荐人大代表、政协委员候选人，扩大人才的参政议政渠道。
地方行动与政策成效分开记录
-/
def check_39923fbda589_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "政治引领和政治吸纳，注重从各类人才中推荐人大代表、政协委员候选人，扩大人才的参政议政渠道"⟩
theorem rule_39923fbda589_30 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_30 e).1 = .recorded ↔
      check_39923fbda589_30.verbs ≠ [] ∧ e.scope check_39923fbda589_30.context = .yes ∧
      e.sameSubject check_39923fbda589_30.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_30.verbs, e.measure v check_39923fbda589_30.subject = .yes) ∧
    review check_39923fbda589_30 {e with outcome := f} = ((review check_39923fbda589_30 e).1, f check_39923fbda589_30.subject) :=
  ⟨recorded_iff check_39923fbda589_30 e, outcome_independent check_39923fbda589_30 e f⟩
example : tests check_39923fbda589_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十六条（节选）　建立健全科学化、社会化、市场化的人才评价机制。
地方行动与政策成效分开记录
-/
def check_39923fbda589_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "科学化、社会化、市场化的人才评价机制"⟩
theorem rule_39923fbda589_36 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_36 e).1 = .recorded ↔
      check_39923fbda589_36.verbs ≠ [] ∧ e.scope check_39923fbda589_36.context = .yes ∧
      e.sameSubject check_39923fbda589_36.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_36.verbs, e.measure v check_39923fbda589_36.subject = .yes) ∧
    review check_39923fbda589_36 {e with outcome := f} = ((review check_39923fbda589_36 e).1, f check_39923fbda589_36.subject) :=
  ⟨recorded_iff check_39923fbda589_36 e, outcome_independent check_39923fbda589_36 e f⟩
example : tests check_39923fbda589_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十七条（节选）　建立以政府为主导、相关部门分工负责、社会各界广泛参与的服务保障机制，发挥用人单位的主体作用，为人才发展提供服务，创造宜业宜居环境。
地方行动与政策成效分开记录
-/
def check_39923fbda589_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以政府为主导、相关部门分工负责、社会各界广泛参与的服务保障机制，发挥用人单位的主体作用，为人才发展提供服务，创造宜业宜居环境"⟩
theorem rule_39923fbda589_37 (e : Evidence) (f : String → Fact) :
    ((review check_39923fbda589_37 e).1 = .recorded ↔
      check_39923fbda589_37.verbs ≠ [] ∧ e.scope check_39923fbda589_37.context = .yes ∧
      e.sameSubject check_39923fbda589_37.subject = .yes ∧
      ∀ v ∈ check_39923fbda589_37.verbs, e.measure v check_39923fbda589_37.subject = .yes) ∧
    review check_39923fbda589_37 {e with outcome := f} = ((review check_39923fbda589_37 e).1, f check_39923fbda589_37.subject) :=
  ⟨recorded_iff check_39923fbda589_37 e, outcome_independent check_39923fbda589_37 e f⟩
example : tests check_39923fbda589_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第五十四条（节选）　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，强化诉源治理，为市场主体提供高效、便捷的纠纷解决途径。
地方行动与政策成效分开记录
-/
def check_cc0a9c3d7703_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，强化诉源治理，为市场主体提供高效、便捷的纠纷解决途径"⟩
theorem rule_cc0a9c3d7703_54 (e : Evidence) (f : String → Fact) :
    ((review check_cc0a9c3d7703_54 e).1 = .recorded ↔
      check_cc0a9c3d7703_54.verbs ≠ [] ∧ e.scope check_cc0a9c3d7703_54.context = .yes ∧
      e.sameSubject check_cc0a9c3d7703_54.subject = .yes ∧
      ∀ v ∈ check_cc0a9c3d7703_54.verbs, e.measure v check_cc0a9c3d7703_54.subject = .yes) ∧
    review check_cc0a9c3d7703_54 {e with outcome := f} = ((review check_cc0a9c3d7703_54 e).1, f check_cc0a9c3d7703_54.subject) :=
  ⟨recorded_iff check_cc0a9c3d7703_54 e, outcome_independent check_cc0a9c3d7703_54 e f⟩
example : tests check_cc0a9c3d7703_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十一条（节选）　加强体育文化建设，鼓励开展体育文学、体育音乐、体育雕塑、体育摄影、体育影视、体育动漫、体育标识等创作，打造体育文化品牌。
地方行动与政策成效分开记录
-/
def check_538ab0144956_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "体育文化建设，鼓励开展体育文学、体育音乐、体育雕塑、体育摄影、体育影视、体育动漫、体育标识等创作，打造体育文化品牌"⟩
theorem rule_538ab0144956_31 (e : Evidence) (f : String → Fact) :
    ((review check_538ab0144956_31 e).1 = .recorded ↔
      check_538ab0144956_31.verbs ≠ [] ∧ e.scope check_538ab0144956_31.context = .yes ∧
      e.sameSubject check_538ab0144956_31.subject = .yes ∧
      ∀ v ∈ check_538ab0144956_31.verbs, e.measure v check_538ab0144956_31.subject = .yes) ∧
    review check_538ab0144956_31 {e with outcome := f} = ((review check_538ab0144956_31 e).1, f check_538ab0144956_31.subject) :=
  ⟨recorded_iff check_538ab0144956_31 e, outcome_independent check_538ab0144956_31 e f⟩
example : tests check_538ab0144956_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第九条（节选）　培育积极健康、向上向善的网络文化，营造健康的网络空间。
地方行动与政策成效分开记录
-/
def check_c660a187536d_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "积极健康、向上向善的网络文化，营造健康的网络空间"⟩
theorem rule_c660a187536d_9 (e : Evidence) (f : String → Fact) :
    ((review check_c660a187536d_9 e).1 = .recorded ↔
      check_c660a187536d_9.verbs ≠ [] ∧ e.scope check_c660a187536d_9.context = .yes ∧
      e.sameSubject check_c660a187536d_9.subject = .yes ∧
      ∀ v ∈ check_c660a187536d_9.verbs, e.measure v check_c660a187536d_9.subject = .yes) ∧
    review check_c660a187536d_9 {e with outcome := f} = ((review check_c660a187536d_9 e).1, f check_c660a187536d_9.subject) :=
  ⟨recorded_iff check_c660a187536d_9 e, outcome_independent check_c660a187536d_9 e f⟩
example : tests check_c660a187536d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十八条（节选）　建立常务委员会基层立法联系点和立法基地制度。
地方行动与政策成效分开记录
-/
def check_9c707c404940_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "常务委员会基层立法联系点和立法基地制度"⟩
theorem rule_9c707c404940_48 (e : Evidence) (f : String → Fact) :
    ((review check_9c707c404940_48 e).1 = .recorded ↔
      check_9c707c404940_48.verbs ≠ [] ∧ e.scope check_9c707c404940_48.context = .yes ∧
      e.sameSubject check_9c707c404940_48.subject = .yes ∧
      ∀ v ∈ check_9c707c404940_48.verbs, e.measure v check_9c707c404940_48.subject = .yes) ∧
    review check_9c707c404940_48 {e with outcome := f} = ((review check_9c707c404940_48 e).1, f check_9c707c404940_48.subject) :=
  ⟨recorded_iff check_9c707c404940_48 e, outcome_independent check_9c707c404940_48 e f⟩
example : tests check_9c707c404940_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第九条（节选）　建立健全城市更新公众参与机制，畅通利益相关人以及公众的意见表达渠道，依法保障其在城市更新政策制定、规划编制等工作中的知情权、参与权、表达权和监督权。
地方行动与政策成效分开记录
-/
def check_f15c3b689913_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "城市更新公众参与机制，畅通利益相关人以及公众的意见表达渠道，依法保障其在城市更新政策制定、规划编制等工作中的知情权、参与权、表达权和监督权"⟩
theorem rule_f15c3b689913_9 (e : Evidence) (f : String → Fact) :
    ((review check_f15c3b689913_9 e).1 = .recorded ↔
      check_f15c3b689913_9.verbs ≠ [] ∧ e.scope check_f15c3b689913_9.context = .yes ∧
      e.sameSubject check_f15c3b689913_9.subject = .yes ∧
      ∀ v ∈ check_f15c3b689913_9.verbs, e.measure v check_f15c3b689913_9.subject = .yes) ∧
    review check_f15c3b689913_9 {e with outcome := f} = ((review check_f15c3b689913_9 e).1, f check_f15c3b689913_9.subject) :=
  ⟨recorded_iff check_f15c3b689913_9 e, outcome_independent check_f15c3b689913_9 e f⟩
example : tests check_f15c3b689913_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第六条（节选）　工会推动产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，主动适应以新一代电子信息产业、生物医药产业等为引领的石家庄市产业发展需要和发展新质生产力要求，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍。
地方行动与政策成效分开记录
-/
def check_43637c5b48e4_6 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，主动适应以新一代电子信息产业、生物医药产业等为引领的石家庄市产业发展需要和发展新质生产力要求，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍"⟩
theorem rule_43637c5b48e4_6 (e : Evidence) (f : String → Fact) :
    ((review check_43637c5b48e4_6 e).1 = .recorded ↔
      check_43637c5b48e4_6.verbs ≠ [] ∧ e.scope check_43637c5b48e4_6.context = .yes ∧
      e.sameSubject check_43637c5b48e4_6.subject = .yes ∧
      ∀ v ∈ check_43637c5b48e4_6.verbs, e.measure v check_43637c5b48e4_6.subject = .yes) ∧
    review check_43637c5b48e4_6 {e with outcome := f} = ((review check_43637c5b48e4_6 e).1, f check_43637c5b48e4_6.subject) :=
  ⟨recorded_iff check_43637c5b48e4_6 e, outcome_independent check_43637c5b48e4_6 e f⟩
example : tests check_43637c5b48e4_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四十四条（节选）　实行生态环境损害责任终身追究制。
地方行动与政策成效分开记录
-/
def check_63307f983d56_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "生态环境损害责任终身追究制"⟩
theorem rule_63307f983d56_44 (e : Evidence) (f : String → Fact) :
    ((review check_63307f983d56_44 e).1 = .recorded ↔
      check_63307f983d56_44.verbs ≠ [] ∧ e.scope check_63307f983d56_44.context = .yes ∧
      e.sameSubject check_63307f983d56_44.subject = .yes ∧
      ∀ v ∈ check_63307f983d56_44.verbs, e.measure v check_63307f983d56_44.subject = .yes) ∧
    review check_63307f983d56_44 {e with outcome := f} = ((review check_63307f983d56_44 e).1, f check_63307f983d56_44.subject) :=
  ⟨recorded_iff check_63307f983d56_44 e, outcome_independent check_63307f983d56_44 e f⟩
example : tests check_63307f983d56_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第八条（节选）　市、县(市、区)人民政府设立的爱国卫生运动委员会(以下简称爱卫会)是本级人民政府统筹爱国卫生工作的议事协调机构,负责组织协调本行政区域内的爱国卫生工作。
地方行动与政策成效分开记录
-/
def check_b79d3df4ead1_8 : Rule :=
  ⟨"市、县(市、区)人民政府设立的爱国卫生运动委员会(以下简称爱卫会)是本级人民政府", ["统筹"], "爱国卫生工作的议事协调机构,负责组织协调本行政区域内的爱国卫生工作"⟩
theorem rule_b79d3df4ead1_8 (e : Evidence) (f : String → Fact) :
    ((review check_b79d3df4ead1_8 e).1 = .recorded ↔
      check_b79d3df4ead1_8.verbs ≠ [] ∧ e.scope check_b79d3df4ead1_8.context = .yes ∧
      e.sameSubject check_b79d3df4ead1_8.subject = .yes ∧
      ∀ v ∈ check_b79d3df4ead1_8.verbs, e.measure v check_b79d3df4ead1_8.subject = .yes) ∧
    review check_b79d3df4ead1_8 {e with outcome := f} = ((review check_b79d3df4ead1_8 e).1, f check_b79d3df4ead1_8.subject) :=
  ⟨recorded_iff check_b79d3df4ead1_8 e, outcome_independent check_b79d3df4ead1_8 e f⟩
example : tests check_b79d3df4ead1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十九条（节选）　建立健全村民委员会、居民委员会（社区）、业主委员会、物业服务企业、业主等共同参与的工作机制，推进生活垃圾分类管理工作。
地方行动与政策成效分开记录
-/
def check_675c1008128c_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "村民委员会、居民委员会（社区）、业主委员会、物业服务企业、业主等共同参与的工作机制，推进生活垃圾分类管理工作"⟩
theorem rule_675c1008128c_39 (e : Evidence) (f : String → Fact) :
    ((review check_675c1008128c_39 e).1 = .recorded ↔
      check_675c1008128c_39.verbs ≠ [] ∧ e.scope check_675c1008128c_39.context = .yes ∧
      e.sameSubject check_675c1008128c_39.subject = .yes ∧
      ∀ v ∈ check_675c1008128c_39.verbs, e.measure v check_675c1008128c_39.subject = .yes) ∧
    review check_675c1008128c_39 {e with outcome := f} = ((review check_675c1008128c_39 e).1, f check_675c1008128c_39.subject) :=
  ⟨recorded_iff check_675c1008128c_39 e, outcome_independent check_675c1008128c_39 e f⟩
example : tests check_675c1008128c_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十三条（节选）　本市建立民用建筑能耗与碳排放监测平台，与供电、供水、供气、供热等企业进行数据共享，逐步实现民用建筑能耗与碳排放动态监测。
地方行动与政策成效分开记录
-/
def check_28825b784aff_23 : Rule :=
  ⟨"本市", ["建立"], "民用建筑能耗与碳排放监测平台，与供电、供水、供气、供热等企业进行数据共享，逐步实现民用建筑能耗与碳排放动态监测"⟩
theorem rule_28825b784aff_23 (e : Evidence) (f : String → Fact) :
    ((review check_28825b784aff_23 e).1 = .recorded ↔
      check_28825b784aff_23.verbs ≠ [] ∧ e.scope check_28825b784aff_23.context = .yes ∧
      e.sameSubject check_28825b784aff_23.subject = .yes ∧
      ∀ v ∈ check_28825b784aff_23.verbs, e.measure v check_28825b784aff_23.subject = .yes) ∧
    review check_28825b784aff_23 {e with outcome := f} = ((review check_28825b784aff_23 e).1, f check_28825b784aff_23.subject) :=
  ⟨recorded_iff check_28825b784aff_23 e, outcome_independent check_28825b784aff_23 e f⟩
example : tests check_28825b784aff_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十六条（节选）　推动新建建筑项目在勘察、设计、施工和运行管理中应用建筑信息模型等数字化技术。
地方行动与政策成效分开记录
-/
def check_28825b784aff_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "新建建筑项目在勘察、设计、施工和运行管理中应用建筑信息模型等数字化技术"⟩
theorem rule_28825b784aff_26 (e : Evidence) (f : String → Fact) :
    ((review check_28825b784aff_26 e).1 = .recorded ↔
      check_28825b784aff_26.verbs ≠ [] ∧ e.scope check_28825b784aff_26.context = .yes ∧
      e.sameSubject check_28825b784aff_26.subject = .yes ∧
      ∀ v ∈ check_28825b784aff_26.verbs, e.measure v check_28825b784aff_26.subject = .yes) ∧
    review check_28825b784aff_26 {e with outcome := f} = ((review check_28825b784aff_26 e).1, f check_28825b784aff_26.subject) :=
  ⟨recorded_iff check_28825b784aff_26 e, outcome_independent check_28825b784aff_26 e f⟩
example : tests check_28825b784aff_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第六条（节选）　石家庄市人民政府设立高新区管理委员会（以下简称管委会），代表市人民政府对高新区实行统一管理。
地方行动与政策成效分开记录
-/
def check_cddf7c614ada_6 : Rule :=
  ⟨"石家庄市人民政府", ["设立"], "高新区管理委员会（以下简称管委会），代表市人民政府对高新区实行统一管理"⟩
theorem rule_cddf7c614ada_6 (e : Evidence) (f : String → Fact) :
    ((review check_cddf7c614ada_6 e).1 = .recorded ↔
      check_cddf7c614ada_6.verbs ≠ [] ∧ e.scope check_cddf7c614ada_6.context = .yes ∧
      e.sameSubject check_cddf7c614ada_6.subject = .yes ∧
      ∀ v ∈ check_cddf7c614ada_6.verbs, e.measure v check_cddf7c614ada_6.subject = .yes) ∧
    review check_cddf7c614ada_6 {e with outcome := f} = ((review check_cddf7c614ada_6 e).1, f check_cddf7c614ada_6.subject) :=
  ⟨recorded_iff check_cddf7c614ada_6 e, outcome_independent check_cddf7c614ada_6 e f⟩
example : tests check_cddf7c614ada_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十六条（节选）　高新区鼓励科研院所、高等学校科研人员和企业科技人员在区内创办科技型企业。
地方行动与政策成效分开记录
-/
def check_cddf7c614ada_16 : Rule :=
  ⟨"高新区", ["鼓励"], "科研院所、高等学校科研人员和企业科技人员在区内创办科技型企业"⟩
theorem rule_cddf7c614ada_16 (e : Evidence) (f : String → Fact) :
    ((review check_cddf7c614ada_16 e).1 = .recorded ↔
      check_cddf7c614ada_16.verbs ≠ [] ∧ e.scope check_cddf7c614ada_16.context = .yes ∧
      e.sameSubject check_cddf7c614ada_16.subject = .yes ∧
      ∀ v ∈ check_cddf7c614ada_16.verbs, e.measure v check_cddf7c614ada_16.subject = .yes) ∧
    review check_cddf7c614ada_16 {e with outcome := f} = ((review check_cddf7c614ada_16 e).1, f check_cddf7c614ada_16.subject) :=
  ⟨recorded_iff check_cddf7c614ada_16 e, outcome_independent check_cddf7c614ada_16 e f⟩
example : tests check_cddf7c614ada_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
