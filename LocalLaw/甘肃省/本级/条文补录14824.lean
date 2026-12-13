import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第十一条（节选）　编制村庄规划应当深入开展调查研究，广泛征求村民意见，尊重村民意愿，统筹村庄基础设施和公共服务设施建设、产业发展空间、耕地和永久基本农田保护、生态环境保护与修复、村庄房屋和人居环境整治、历史文化传承与保护、防灾减灾措施等要素，突出地方特点、文化特色和时代特征。
适用语境与履行义务
-/
def check_27fb002d2d23_11 : Rule :=
  ⟨"编制村庄规划", "编制村庄规划", "", "深入开展调查研究，广泛征求村民意见，尊重村民意愿，统筹村庄基础设施和公共服务设施建设、产业发展空间、耕地和永久基本农田保护、生态环境保护与修复、村庄房屋和人居环境整治、历史文化传承与保护、防灾减灾措施等要素，突出地方特点、文化特色和时代特征", .duty⟩
theorem rule_27fb002d2d23_11 (e : Evidence) :
    review check_27fb002d2d23_11 e = outcome check_27fb002d2d23_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fb002d2d23_11.context = .yes ∧ e.party check_27fb002d2d23_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fb002d2d23_11.action = .yes ∧ qualification check_27fb002d2d23_11 e = .yes :=
  review_iff check_27fb002d2d23_11 e
example : tests check_27fb002d2d23_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第四十五条（节选）　新闻媒体应当积极开展对优秀公共文化产品、公共文化活动、文化人才的宣传报道，并加强对公共文化服务的舆论引导和监督，营造良好文化氛围。
适用语境与履行义务
-/
def check_099eb5788a1e_45 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "积极开展对优秀公共文化产品、公共文化活动、文化人才的宣传报道，并加强对公共文化服务的舆论引导和监督，营造良好文化氛围", .duty⟩
theorem rule_099eb5788a1e_45 (e : Evidence) :
    review check_099eb5788a1e_45 e = outcome check_099eb5788a1e_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_099eb5788a1e_45.context = .yes ∧ e.party check_099eb5788a1e_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_099eb5788a1e_45.action = .yes ∧ qualification check_099eb5788a1e_45 e = .yes :=
  review_iff check_099eb5788a1e_45 e
example : tests check_099eb5788a1e_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五十三条（节选）　对有特殊才能、有发明创造或者突出成就的未成年人，各级人民政府以及学校、家庭应当予以鼓励，为其发展创造有利条件。
适用语境与履行义务
-/
def check_48f5db816f89_53 : Rule :=
  ⟨"对有特殊才能、有发明创造或者突出成就的未成年人", "各级人民政府以及学校、家庭", "", "予以鼓励，为其发展创造有利条件", .duty⟩
theorem rule_48f5db816f89_53 (e : Evidence) :
    review check_48f5db816f89_53 e = outcome check_48f5db816f89_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f5db816f89_53.context = .yes ∧ e.party check_48f5db816f89_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f5db816f89_53.action = .yes ∧ qualification check_48f5db816f89_53 e = .yes :=
  review_iff check_48f5db816f89_53 e
example : tests check_48f5db816f89_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第六十三条（节选）　约谈整改情况应当向社会公开。
适用语境与履行义务
-/
def check_f705b04fed9c_63 : Rule :=
  ⟨"约谈整改情况", "约谈整改情况", "", "向社会公开", .duty⟩
theorem rule_f705b04fed9c_63 (e : Evidence) :
    review check_f705b04fed9c_63 e = outcome check_f705b04fed9c_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_f705b04fed9c_63.context = .yes ∧ e.party check_f705b04fed9c_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f705b04fed9c_63.action = .yes ∧ qualification check_f705b04fed9c_63 e = .yes :=
  review_iff check_f705b04fed9c_63 e
example : tests check_f705b04fed9c_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第五十三条（节选）　旅游者接受相关组织或者机构的救助后，应当支付应由个人承担的费用。
适用语境与履行义务
-/
def check_00a1e21648f1_53 : Rule :=
  ⟨"旅游者接受相关组织或者机构的救助后", "旅游者接受相关组织或者机构的救助后", "", "支付应由个人承担的费用", .duty⟩
theorem rule_00a1e21648f1_53 (e : Evidence) :
    review check_00a1e21648f1_53 e = outcome check_00a1e21648f1_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_00a1e21648f1_53.context = .yes ∧ e.party check_00a1e21648f1_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00a1e21648f1_53.action = .yes ∧ qualification check_00a1e21648f1_53 e = .yes :=
  review_iff check_00a1e21648f1_53 e
example : tests check_00a1e21648f1_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三十六条（节选）　气象灾害发生后，县级以上气象主管机构应当会同其他有关部门对本行政区域内的重、特大气象灾害做出调查和评估，及时报送本级人民政府和上级气象主管机构，为组织减灾救灾提供决策依据。
适用语境与履行义务
-/
def check_fbe069d32dbf_36 : Rule :=
  ⟨"气象灾害发生后", "县级以上气象主管机构", "", "会同其他有关部门对本行政区域内的重、特大气象灾害做出调查和评估，及时报送本级人民政府和上级气象主管机构，为组织减灾救灾提供决策依据", .duty⟩
theorem rule_fbe069d32dbf_36 (e : Evidence) :
    review check_fbe069d32dbf_36 e = outcome check_fbe069d32dbf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_36.context = .yes ∧ e.party check_fbe069d32dbf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_36.action = .yes ∧ qualification check_fbe069d32dbf_36 e = .yes :=
  review_iff check_fbe069d32dbf_36 e
example : tests check_fbe069d32dbf_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第八条（节选）　县级以上红十字会可以设名誉会长和名誉副会长。
适用语境与选择办理
-/
def check_1fd4b000f950_8 : Rule :=
  ⟨"县级以上红十字会", "县级以上红十字会", "", "设名誉会长和名誉副会长", .choice⟩
theorem rule_1fd4b000f950_8 (e : Evidence) :
    review check_1fd4b000f950_8 e = outcome check_1fd4b000f950_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fd4b000f950_8.context = .yes ∧ e.party check_1fd4b000f950_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fd4b000f950_8.action = .yes ∧ qualification check_1fd4b000f950_8 e = .yes :=
  review_iff check_1fd4b000f950_8 e
example : tests check_1fd4b000f950_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第二十一条（节选）　老年人去世后火葬的，符合国家和本省惠民殡葬规定条件，县级以上人民政府应当免费提供基本殡葬服务。
限定方式与履行义务
-/
def check_7f384622ee36_21 : Rule :=
  ⟨"老年人去世后火葬的，符合国家和本省惠民殡葬规定条件", "县级以上人民政府", "免费", "提供基本殡葬服务", .duty⟩
theorem rule_7f384622ee36_21 (e : Evidence) :
    review check_7f384622ee36_21 e = outcome check_7f384622ee36_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f384622ee36_21.context = .yes ∧ e.party check_7f384622ee36_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f384622ee36_21.action = .yes ∧ qualification check_7f384622ee36_21 e = .yes :=
  review_iff check_7f384622ee36_21 e
example : tests check_7f384622ee36_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十条（节选）　准予登记的机动车应当符合机动车国家安全技术标准。
适用语境与履行义务
-/
def check_00d78b626194_20 : Rule :=
  ⟨"准予登记的机动车", "准予登记的机动车", "", "符合机动车国家安全技术标准", .duty⟩
theorem rule_00d78b626194_20 (e : Evidence) :
    review check_00d78b626194_20 e = outcome check_00d78b626194_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_20.context = .yes ∧ e.party check_00d78b626194_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_20.action = .yes ∧ qualification check_00d78b626194_20 e = .yes :=
  review_iff check_00d78b626194_20 e
example : tests check_00d78b626194_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十六条（节选）　对遵守道路交通安全法律、法规，在一年内无累积记分的机动车驾驶人，可以延长机动车驾驶证的审验期。
适用语境与选择办理
-/
def check_00d78b626194_36 : Rule :=
  ⟨"对遵守道路交通安全法律、法规，在一年内无累积记分的机动车驾驶人", "对遵守道路交通安全法律、法规，在一年内无累积记分的机动车驾驶人", "", "延长机动车驾驶证的审验期", .choice⟩
theorem rule_00d78b626194_36 (e : Evidence) :
    review check_00d78b626194_36 e = outcome check_00d78b626194_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_36.context = .yes ∧ e.party check_00d78b626194_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_36.action = .yes ∧ qualification check_00d78b626194_36 e = .yes :=
  review_iff check_00d78b626194_36 e
example : tests check_00d78b626194_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第六条（节选）　依法成立的邮政行业组织应当维护邮政企业、快递企业合法权益，加强行业自律，促进企业守法、诚信、安全经营，督促企业落实安全生产主体责任，引导企业不断提高服务质量和水平。
适用语境与履行义务
-/
def check_8bdce6e75612_6 : Rule :=
  ⟨"依法成立的邮政行业组织", "依法成立的邮政行业组织", "", "维护邮政企业、快递企业合法权益，加强行业自律，促进企业守法、诚信、安全经营，督促企业落实安全生产主体责任，引导企业不断提高服务质量和水平", .duty⟩
theorem rule_8bdce6e75612_6 (e : Evidence) :
    review check_8bdce6e75612_6 e = outcome check_8bdce6e75612_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bdce6e75612_6.context = .yes ∧ e.party check_8bdce6e75612_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bdce6e75612_6.action = .yes ∧ qualification check_8bdce6e75612_6 e = .yes :=
  review_iff check_8bdce6e75612_6 e
example : tests check_8bdce6e75612_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
