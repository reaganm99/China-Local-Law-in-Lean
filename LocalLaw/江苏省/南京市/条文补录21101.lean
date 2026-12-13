import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十四条（节选）　中医药工作联席会议由卫生健康、发展和改革、教育、科学技术、工业和信息化、民政、财政、人力资源和社会保障、规划和自然资源、绿化园林、农业农村、商务、文化和旅游、市场监督管理、大数据管理、体育、医疗保障等行政主管部门组成，负责研究拟订促进中医药事业发展的政策，协调解决中医药发展中的重大问题，督促本级人民政府有关部门履行中医药管理职责。
地方治理明确措施的记录
-/
def check_afaf7c9fd468_34 : Rule :=
  ⟨"中医药工作联席会议由卫生健康、发展和改革、教育、科学技术、工业和信息化、民政、财政、人力资源和社会保障、规划和自然资源、绿化园林、农业农村、商务、文化和旅游、市场监督管理、大数据管理、体育、医疗保障等行政主管部门组成，负责研究拟订促进中医药事业发展的政策，", ["协调"], "解决中医药发展中的重大问题"⟩
theorem rule_afaf7c9fd468_34 (e : Evidence) (f : String → Fact) :
    ((review check_afaf7c9fd468_34 e).1 = .recorded ↔
      check_afaf7c9fd468_34.verbs ≠ [] ∧ e.scope check_afaf7c9fd468_34.context = .yes ∧
      e.sameSubject check_afaf7c9fd468_34.subject = .yes ∧
      ∀ v ∈ check_afaf7c9fd468_34.verbs, e.measure v check_afaf7c9fd468_34.subject = .yes) ∧
    review check_afaf7c9fd468_34 {e with outcome := f} = ((review check_afaf7c9fd468_34 e).1, f check_afaf7c9fd468_34.subject) :=
  ⟨recorded_iff check_afaf7c9fd468_34 e, outcome_independent check_afaf7c9fd468_34 e f⟩
example : tests check_afaf7c9fd468_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第九条（节选）　市人民代表大会及其常务委员会主导立法工作，统筹各方力量有序参与立法活动。
地方治理明确措施的记录
-/
def check_6e31a4b6b7a9_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会主导立法工作，", ["统筹"], "各方力量有序参与立法活动"⟩
theorem rule_6e31a4b6b7a9_9 (e : Evidence) (f : String → Fact) :
    ((review check_6e31a4b6b7a9_9 e).1 = .recorded ↔
      check_6e31a4b6b7a9_9.verbs ≠ [] ∧ e.scope check_6e31a4b6b7a9_9.context = .yes ∧
      e.sameSubject check_6e31a4b6b7a9_9.subject = .yes ∧
      ∀ v ∈ check_6e31a4b6b7a9_9.verbs, e.measure v check_6e31a4b6b7a9_9.subject = .yes) ∧
    review check_6e31a4b6b7a9_9 {e with outcome := f} = ((review check_6e31a4b6b7a9_9 e).1, f check_6e31a4b6b7a9_9.subject) :=
  ⟨recorded_iff check_6e31a4b6b7a9_9 e, outcome_independent check_6e31a4b6b7a9_9 e f⟩
example : tests check_6e31a4b6b7a9_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第十八条（节选）　新闻媒体参与城市治理，履行社会责任，宣传城市治理工作，并对城市治理中的违法行为进行舆论监督。
地方治理明确措施的记录
-/
def check_d8a6dd6de064_18 : Rule :=
  ⟨"新闻媒体参与城市治理，履行社会责任，", ["宣传"], "城市治理工作"⟩
theorem rule_d8a6dd6de064_18 (e : Evidence) (f : String → Fact) :
    ((review check_d8a6dd6de064_18 e).1 = .recorded ↔
      check_d8a6dd6de064_18.verbs ≠ [] ∧ e.scope check_d8a6dd6de064_18.context = .yes ∧
      e.sameSubject check_d8a6dd6de064_18.subject = .yes ∧
      ∀ v ∈ check_d8a6dd6de064_18.verbs, e.measure v check_d8a6dd6de064_18.subject = .yes) ∧
    review check_d8a6dd6de064_18 {e with outcome := f} = ((review check_d8a6dd6de064_18 e).1, f check_d8a6dd6de064_18.subject) :=
  ⟨recorded_iff check_d8a6dd6de064_18 e, outcome_independent check_d8a6dd6de064_18 e f⟩
example : tests check_d8a6dd6de064_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第二十三条（节选）　其他排放行为应当严格执行法律、法规的有关规定，保证达标排放。
地方治理明确措施的记录
-/
def check_1e05d82c6c55_23 : Rule :=
  ⟨"其他排放行为应当严格", ["执行"], "法律、法规的有关规定"⟩
theorem rule_1e05d82c6c55_23 (e : Evidence) (f : String → Fact) :
    ((review check_1e05d82c6c55_23 e).1 = .recorded ↔
      check_1e05d82c6c55_23.verbs ≠ [] ∧ e.scope check_1e05d82c6c55_23.context = .yes ∧
      e.sameSubject check_1e05d82c6c55_23.subject = .yes ∧
      ∀ v ∈ check_1e05d82c6c55_23.verbs, e.measure v check_1e05d82c6c55_23.subject = .yes) ∧
    review check_1e05d82c6c55_23 {e with outcome := f} = ((review check_1e05d82c6c55_23 e).1, f check_1e05d82c6c55_23.subject) :=
  ⟨recorded_iff check_1e05d82c6c55_23 e, outcome_independent check_1e05d82c6c55_23 e f⟩
example : tests check_1e05d82c6c55_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第四条（节选）　科协团结和动员科学技术工作者参与实施科教兴市战略和可持续发展战略，促进科学技术的繁荣与发展，促进科学技术的普及与推广，促进科学技术人才的成长与提高，促进科学技术与经济建设的有效结合，为社会主义物质文明和精神文明建设服务。
地方治理明确措施的记录
-/
def check_eadd4a8c392f_4 : Rule :=
  ⟨"科协团结和动员科学技术工作者参与实施科教兴市战略和可持续发展战略，", ["促进"], "科学技术的繁荣与发展"⟩
theorem rule_eadd4a8c392f_4 (e : Evidence) (f : String → Fact) :
    ((review check_eadd4a8c392f_4 e).1 = .recorded ↔
      check_eadd4a8c392f_4.verbs ≠ [] ∧ e.scope check_eadd4a8c392f_4.context = .yes ∧
      e.sameSubject check_eadd4a8c392f_4.subject = .yes ∧
      ∀ v ∈ check_eadd4a8c392f_4.verbs, e.measure v check_eadd4a8c392f_4.subject = .yes) ∧
    review check_eadd4a8c392f_4 {e with outcome := f} = ((review check_eadd4a8c392f_4 e).1, f check_eadd4a8c392f_4.subject) :=
  ⟨recorded_iff check_eadd4a8c392f_4 e, outcome_independent check_eadd4a8c392f_4 e f⟩
example : tests check_eadd4a8c392f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第九条（节选）　充分发挥科学技术研究开发机构、高等学校、医疗卫生机构、企业、社会组织和科技人员等各类创新主体的作用，依法保障各类主体平等获取创新资源、自主开展创新活动、公平参与市场竞争，促进协同创新。
地方治理明确措施的记录
-/
def check_3287e27298cb_9 : Rule :=
  ⟨"充分发挥科学技术研究开发机构、高等学校、医疗卫生机构、企业、社会组织和科技人员等各类创新主体的作用，依法", ["保障"], "各类主体平等获取创新资源、自主开展创新活动、公平参与市场竞争"⟩
theorem rule_3287e27298cb_9 (e : Evidence) (f : String → Fact) :
    ((review check_3287e27298cb_9 e).1 = .recorded ↔
      check_3287e27298cb_9.verbs ≠ [] ∧ e.scope check_3287e27298cb_9.context = .yes ∧
      e.sameSubject check_3287e27298cb_9.subject = .yes ∧
      ∀ v ∈ check_3287e27298cb_9.verbs, e.measure v check_3287e27298cb_9.subject = .yes) ∧
    review check_3287e27298cb_9 {e with outcome := f} = ((review check_3287e27298cb_9 e).1, f check_3287e27298cb_9.subject) :=
  ⟨recorded_iff check_3287e27298cb_9 e, outcome_independent check_3287e27298cb_9 e f⟩
example : tests check_3287e27298cb_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五条（节选）　市人民政府成立道路交通管理委员会，协调道路交通管理方面的重大事项。
地方治理明确措施的记录
-/
def check_e3b6f3942ad4_5 : Rule :=
  ⟨"市人民政府成立道路交通管理委员会，", ["协调"], "道路交通管理方面的重大事项"⟩
theorem rule_e3b6f3942ad4_5 (e : Evidence) (f : String → Fact) :
    ((review check_e3b6f3942ad4_5 e).1 = .recorded ↔
      check_e3b6f3942ad4_5.verbs ≠ [] ∧ e.scope check_e3b6f3942ad4_5.context = .yes ∧
      e.sameSubject check_e3b6f3942ad4_5.subject = .yes ∧
      ∀ v ∈ check_e3b6f3942ad4_5.verbs, e.measure v check_e3b6f3942ad4_5.subject = .yes) ∧
    review check_e3b6f3942ad4_5 {e with outcome := f} = ((review check_e3b6f3942ad4_5 e).1, f check_e3b6f3942ad4_5.subject) :=
  ⟨recorded_iff check_e3b6f3942ad4_5 e, outcome_independent check_e3b6f3942ad4_5 e f⟩
example : tests check_e3b6f3942ad4_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十三条（节选）　对因清理水产养殖、畜禽养殖，实施退渔还江等导致转产转业的农（渔）民，沿江各区人民政府、江北新区管理机构按照规定给予补贴和扶持，并通过劳动技能培训、纳入社会保障体系等方式，保障其基本生活。
地方治理明确措施的记录
-/
def check_44474dc3f795_33 : Rule :=
  ⟨"对因清理水产养殖、畜禽养殖，", ["实施"], "退渔还江等导致转产转业的农（渔）民"⟩
theorem rule_44474dc3f795_33 (e : Evidence) (f : String → Fact) :
    ((review check_44474dc3f795_33 e).1 = .recorded ↔
      check_44474dc3f795_33.verbs ≠ [] ∧ e.scope check_44474dc3f795_33.context = .yes ∧
      e.sameSubject check_44474dc3f795_33.subject = .yes ∧
      ∀ v ∈ check_44474dc3f795_33.verbs, e.measure v check_44474dc3f795_33.subject = .yes) ∧
    review check_44474dc3f795_33 {e with outcome := f} = ((review check_44474dc3f795_33 e).1, f check_44474dc3f795_33.subject) :=
  ⟨recorded_iff check_44474dc3f795_33 e, outcome_independent check_44474dc3f795_33 e f⟩
example : tests check_44474dc3f795_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
