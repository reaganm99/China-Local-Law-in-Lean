import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四条（节选）　合肥片区、芜湖片区和蚌埠片区应当根据国家规定的功能划分，结合区位特点和产业特色，加强联动合作，实现优势互补，协同发展。
适用语境与履行义务
-/
def check_9698b9dfea35_4 : Rule :=
  ⟨"合肥片区、芜湖片区和蚌埠片区", "合肥片区、芜湖片区和蚌埠片区", "", "根据国家规定的功能划分，结合区位特点和产业特色，加强联动合作，实现优势互补，协同发展", .duty⟩
theorem rule_9698b9dfea35_4 (e : Evidence) :
    review check_9698b9dfea35_4 e = outcome check_9698b9dfea35_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9698b9dfea35_4.context = .yes ∧ e.party check_9698b9dfea35_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9698b9dfea35_4.action = .yes ∧ qualification check_9698b9dfea35_4 e = .yes :=
  review_iff check_9698b9dfea35_4 e
example : tests check_9698b9dfea35_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第三条（节选）　创新型省份建设应当坚持党的全面领导，把握新发展阶段，贯彻新发展理念，构建新发展格局，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，深入实施创新驱动发展战略，推动以科技创新为核心的全面创新，加强前沿探索和前瞻布局，加大关键核心技术攻坚力度，增强自主创新能力，着力建设科技创新攻坚力量体系，打造具有重要影响力的科技创新策源地，实现经济社会高质量发展。
适用语境与履行义务
-/
def check_409956503a72_3 : Rule :=
  ⟨"创新型省份建设", "创新型省份建设", "", "坚持党的全面领导，把握新发展阶段，贯彻新发展理念，构建新发展格局，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，深入实施创新驱动发展战略，推动以科技创新为核心的全面创新，加强前沿探索和前瞻布局，加大关键核心技术攻坚力度，增强自主创新能力，着力建设科技创新攻坚力量体系，打造具有重要影响力的科技创新策源地，实现经济社会高质量发展", .duty⟩
theorem rule_409956503a72_3 (e : Evidence) :
    review check_409956503a72_3 e = outcome check_409956503a72_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_409956503a72_3.context = .yes ∧ e.party check_409956503a72_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_409956503a72_3.action = .yes ∧ qualification check_409956503a72_3 e = .yes :=
  review_iff check_409956503a72_3 e
example : tests check_409956503a72_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十四条（节选）　经营者不得违反法律、法规的规定，牟取暴利。
适用语境与禁止行为
-/
def check_a3d6ad48f021_14 : Rule :=
  ⟨"经营者", "经营者", "", "违反法律、法规的规定，牟取暴利", .ban⟩
theorem rule_a3d6ad48f021_14 (e : Evidence) :
    review check_a3d6ad48f021_14 e = outcome check_a3d6ad48f021_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d6ad48f021_14.context = .yes ∧ e.party check_a3d6ad48f021_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d6ad48f021_14.action = .yes ∧ qualification check_a3d6ad48f021_14 e = .yes :=
  review_iff check_a3d6ad48f021_14 e
example : tests check_a3d6ad48f021_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第三十七条（节选）　新闻媒体有权进行价格舆论监督，披露价格违法行为，并正确引导价格预期。
适用语境与行使权利
-/
def check_a3d6ad48f021_37 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "进行价格舆论监督，披露价格违法行为，并正确引导价格预期", .right⟩
theorem rule_a3d6ad48f021_37 (e : Evidence) :
    review check_a3d6ad48f021_37 e = outcome check_a3d6ad48f021_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d6ad48f021_37.context = .yes ∧ e.party check_a3d6ad48f021_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d6ad48f021_37.action = .yes ∧ qualification check_a3d6ad48f021_37 e = .yes :=
  review_iff check_a3d6ad48f021_37 e
example : tests check_a3d6ad48f021_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第三十三条（节选）　新闻单位、网络媒体等有权对价格违法行为进行舆论监督，正确引导价格预期。
适用语境与行使权利
-/
def check_5ab207dc2548_33 : Rule :=
  ⟨"新闻单位、网络媒体等", "新闻单位、网络媒体等", "", "对价格违法行为进行舆论监督，正确引导价格预期", .right⟩
theorem rule_5ab207dc2548_33 (e : Evidence) :
    review check_5ab207dc2548_33 e = outcome check_5ab207dc2548_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ab207dc2548_33.context = .yes ∧ e.party check_5ab207dc2548_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ab207dc2548_33.action = .yes ∧ qualification check_5ab207dc2548_33 e = .yes :=
  review_iff check_5ab207dc2548_33 e
example : tests check_5ab207dc2548_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十一条（节选）　各级人民政府及其有关部门不得非法限制外地产品或者服务进入本地市场，妨碍公平竞争。
适用语境与禁止行为
-/
def check_7a3bfb0c86f2_11 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "", "非法限制外地产品或者服务进入本地市场，妨碍公平竞争", .ban⟩
theorem rule_7a3bfb0c86f2_11 (e : Evidence) :
    review check_7a3bfb0c86f2_11 e = outcome check_7a3bfb0c86f2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a3bfb0c86f2_11.context = .yes ∧ e.party check_7a3bfb0c86f2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a3bfb0c86f2_11.action = .yes ∧ qualification check_7a3bfb0c86f2_11 e = .yes :=
  review_iff check_7a3bfb0c86f2_11 e
example : tests check_7a3bfb0c86f2_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第五条（节选）　新闻媒体应当对违法增加企业负担的行为进行舆论监督。
适用语境与履行义务
-/
def check_638c84fa5d80_5 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "对违法增加企业负担的行为进行舆论监督", .duty⟩
theorem rule_638c84fa5d80_5 (e : Evidence) :
    review check_638c84fa5d80_5 e = outcome check_638c84fa5d80_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_638c84fa5d80_5.context = .yes ∧ e.party check_638c84fa5d80_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638c84fa5d80_5.action = .yes ∧ qualification check_638c84fa5d80_5 e = .yes :=
  review_iff check_638c84fa5d80_5 e
example : tests check_638c84fa5d80_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十三条（节选）　经检察机关或监察机关查实，举报人确因受打击报复而造成名誉、人身损害或经济损失的，举报人有权向实施打击报复者要求损害赔偿，或向人民法院起诉，请求损害赔偿。
适用语境与行使权利
-/
def check_16e73e429b23_13 : Rule :=
  ⟨"经检察机关或监察机关查实，举报人确因受打击报复而造成名誉、人身损害或经济损失的", "举报人", "", "向实施打击报复者要求损害赔偿，或向人民法院起诉，请求损害赔偿", .right⟩
theorem rule_16e73e429b23_13 (e : Evidence) :
    review check_16e73e429b23_13 e = outcome check_16e73e429b23_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e73e429b23_13.context = .yes ∧ e.party check_16e73e429b23_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e73e429b23_13.action = .yes ∧ qualification check_16e73e429b23_13 e = .yes :=
  review_iff check_16e73e429b23_13 e
example : tests check_16e73e429b23_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三条（节选）　劳动人事争议处理工作应当坚持中国共产党的领导，遵循合法、公正、及时、着重调解的原则，坚持和发展新时代“枫桥经验”，用好“六尺巷工作法”，依法保护当事人的合法权益。
适用语境与履行义务
-/
def check_5546a2343297_3 : Rule :=
  ⟨"劳动人事争议处理工作", "劳动人事争议处理工作", "", "坚持中国共产党的领导，遵循合法、公正、及时、着重调解的原则，坚持和发展新时代“枫桥经验”，用好“六尺巷工作法”，依法保护当事人的合法权益", .duty⟩
theorem rule_5546a2343297_3 (e : Evidence) :
    review check_5546a2343297_3 e = outcome check_5546a2343297_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5546a2343297_3.context = .yes ∧ e.party check_5546a2343297_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5546a2343297_3.action = .yes ∧ qualification check_5546a2343297_3 e = .yes :=
  review_iff check_5546a2343297_3 e
example : tests check_5546a2343297_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第十四条（节选）　各级行业（企业）主管部门在各自的职责范围内管理所属行业（企业）劳动保护和安全生产工作，坚持管生产必须管安全的原则。
适用语境与履行义务
-/
def check_4c8391f57392_14 : Rule :=
  ⟨"各级行业（企业）主管部门在各自的职责范围内管理所属行业（企业）劳动保护和安全生产工作", "坚持管生产", "", "管安全的原则", .duty⟩
theorem rule_4c8391f57392_14 (e : Evidence) :
    review check_4c8391f57392_14 e = outcome check_4c8391f57392_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c8391f57392_14.context = .yes ∧ e.party check_4c8391f57392_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c8391f57392_14.action = .yes ∧ qualification check_4c8391f57392_14 e = .yes :=
  review_iff check_4c8391f57392_14 e
example : tests check_4c8391f57392_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第五条（节选）　任何组织和个人都有权向监督检查部门举报不正当竞争行为。
适用语境与行使权利
-/
def check_9dac0ab1fb2e_5 : Rule :=
  ⟨"任何组织和个人都", "任何组织和个人都", "", "向监督检查部门举报不正当竞争行为", .right⟩
theorem rule_9dac0ab1fb2e_5 (e : Evidence) :
    review check_9dac0ab1fb2e_5 e = outcome check_9dac0ab1fb2e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dac0ab1fb2e_5.context = .yes ∧ e.party check_9dac0ab1fb2e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dac0ab1fb2e_5.action = .yes ∧ qualification check_9dac0ab1fb2e_5 e = .yes :=
  review_iff check_9dac0ab1fb2e_5 e
example : tests check_9dac0ab1fb2e_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第十条（节选）　在本级人民代表大会闭会期间，县级以上地方各级人民代表大会常务委员会决定本级人民政府副职领导人员的个别任免，在本级人民代表大会任期内决定任职的总数一般不得超过本级人民政府副职领导人员的半数。
适用语境与禁止行为
-/
def check_9f16616b1ed6_10 : Rule :=
  ⟨"在本级人民代表大会闭会期间，县级以上地方各级人民代表大会常务委员会决定本级人民政府副职领导人员的个别任免", "在本级人民代表大会任期内决定任职的总数一般", "", "超过本级人民政府副职领导人员的半数", .ban⟩
theorem rule_9f16616b1ed6_10 (e : Evidence) :
    review check_9f16616b1ed6_10 e = outcome check_9f16616b1ed6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f16616b1ed6_10.context = .yes ∧ e.party check_9f16616b1ed6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f16616b1ed6_10.action = .yes ∧ qualification check_9f16616b1ed6_10 e = .yes :=
  review_iff check_9f16616b1ed6_10 e
example : tests check_9f16616b1ed6_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第十条（节选）　对突出的问题，经监察和司法委员会或者监察和司法工作机构集体研究后，可以向有关司法机关提出建议。
适用语境与选择办理
-/
def check_2610cae826b7_10 : Rule :=
  ⟨"对突出的问题，经监察和司法委员会或者监察和司法工作机构集体研究后", "对突出的问题，经监察和司法委员会或者监察和司法工作机构集体研究后", "", "向有关司法机关提出建议", .choice⟩
theorem rule_2610cae826b7_10 (e : Evidence) :
    review check_2610cae826b7_10 e = outcome check_2610cae826b7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2610cae826b7_10.context = .yes ∧ e.party check_2610cae826b7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2610cae826b7_10.action = .yes ∧ qualification check_2610cae826b7_10 e = .yes :=
  review_iff check_2610cae826b7_10 e
example : tests check_2610cae826b7_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十六条（节选）　县级以上人民政府自然资源主管部门对土地违法案件进行调查取证，被调查的单位或者个人应当予以配合。
适用语境与履行义务
-/
def check_6cdff15f2dab_16 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门对土地违法案件进行调查取证", "被调查的单位或者个人", "", "予以配合", .duty⟩
theorem rule_6cdff15f2dab_16 (e : Evidence) :
    review check_6cdff15f2dab_16 e = outcome check_6cdff15f2dab_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cdff15f2dab_16.context = .yes ∧ e.party check_6cdff15f2dab_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cdff15f2dab_16.action = .yes ∧ qualification check_6cdff15f2dab_16 e = .yes :=
  review_iff check_6cdff15f2dab_16 e
example : tests check_6cdff15f2dab_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十九条（节选）　建设监察主管部门以及建设监察组织查处建设违法行为，应当使用省人民政府住房和城乡建设行政主管部门统一印制的建设行政执法文书。
适用语境与履行义务
-/
def check_3ba6a20c9171_19 : Rule :=
  ⟨"建设监察主管部门以及建设监察组织查处建设违法行为", "建设监察主管部门以及建设监察组织查处建设违法行为", "", "使用省人民政府住房和城乡建设行政主管部门统一印制的建设行政执法文书", .duty⟩
theorem rule_3ba6a20c9171_19 (e : Evidence) :
    review check_3ba6a20c9171_19 e = outcome check_3ba6a20c9171_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ba6a20c9171_19.context = .yes ∧ e.party check_3ba6a20c9171_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ba6a20c9171_19.action = .yes ∧ qualification check_3ba6a20c9171_19 e = .yes :=
  review_iff check_3ba6a20c9171_19 e
example : tests check_3ba6a20c9171_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第二十三条（节选）　学校应当在学校门口设置硬质防冲撞设施。
适用语境与履行义务
-/
def check_1e50f183f091_23 : Rule :=
  ⟨"学校", "学校", "", "在学校门口设置硬质防冲撞设施", .duty⟩
theorem rule_1e50f183f091_23 (e : Evidence) :
    review check_1e50f183f091_23 e = outcome check_1e50f183f091_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e50f183f091_23.context = .yes ∧ e.party check_1e50f183f091_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e50f183f091_23.action = .yes ∧ qualification check_1e50f183f091_23 e = .yes :=
  review_iff check_1e50f183f091_23 e
example : tests check_1e50f183f091_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_685a58746ce8_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险", .duty⟩
theorem rule_685a58746ce8_3 (e : Evidence) :
    review check_685a58746ce8_3 e = outcome check_685a58746ce8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_685a58746ce8_3.context = .yes ∧ e.party check_685a58746ce8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685a58746ce8_3.action = .yes ∧ qualification check_685a58746ce8_3 e = .yes :=
  review_iff check_685a58746ce8_3 e
example : tests check_685a58746ce8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第三十一条（节选）　两个以上生产经营单位在同一建筑物内进行生产经营活动的，应当明确对建筑物公共区域各自的安全管理责任，并配合产权单位或者其委托的物业服务单位对建筑物公共区域和相关共用设施、设备进行安全管理。
适用语境与履行义务
-/
def check_685a58746ce8_31 : Rule :=
  ⟨"两个以上生产经营单位在同一建筑物内进行生产经营活动的", "两个以上生产经营单位在同一建筑物内进行生产经营活动的", "", "明确对建筑物公共区域各自的安全管理责任，并配合产权单位或者其委托的物业服务单位对建筑物公共区域和相关共用设施、设备进行安全管理", .duty⟩
theorem rule_685a58746ce8_31 (e : Evidence) :
    review check_685a58746ce8_31 e = outcome check_685a58746ce8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_685a58746ce8_31.context = .yes ∧ e.party check_685a58746ce8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685a58746ce8_31.action = .yes ∧ qualification check_685a58746ce8_31 e = .yes :=
  review_iff check_685a58746ce8_31 e
example : tests check_685a58746ce8_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十三条（节选）　承包期内，发包方不得收回承包地。
适用语境与禁止行为
-/
def check_f13257741bc5_23 : Rule :=
  ⟨"承包期内", "发包方", "", "收回承包地", .ban⟩
theorem rule_f13257741bc5_23 (e : Evidence) :
    review check_f13257741bc5_23 e = outcome check_f13257741bc5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13257741bc5_23.context = .yes ∧ e.party check_f13257741bc5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13257741bc5_23.action = .yes ∧ qualification check_f13257741bc5_23 e = .yes :=
  review_iff check_f13257741bc5_23 e
example : tests check_f13257741bc5_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十四条（节选）　承包地集中连片流转，涉及多个承包方的，受让方应当与每个承包方签订土地承包经营权流转合同。
适用语境与履行义务
-/
def check_f13257741bc5_34 : Rule :=
  ⟨"承包地集中连片流转，涉及多个承包方的", "受让方", "", "与每个承包方签订土地承包经营权流转合同", .duty⟩
theorem rule_f13257741bc5_34 (e : Evidence) :
    review check_f13257741bc5_34 e = outcome check_f13257741bc5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13257741bc5_34.context = .yes ∧ e.party check_f13257741bc5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13257741bc5_34.action = .yes ∧ qualification check_f13257741bc5_34 e = .yes :=
  review_iff check_f13257741bc5_34 e
example : tests check_f13257741bc5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十条（节选）　产生、运输、贮存、处理污泥的单位和个人应当按照国家和省相关处理标准及技术规范对污泥进行资源化利用和无害化处置。
适用语境与履行义务
-/
def check_f81f171ae96c_20 : Rule :=
  ⟨"产生、运输、贮存、处理污泥的单位和个人", "产生、运输、贮存、处理污泥的单位和个人", "", "按照国家和省相关处理标准及技术规范对污泥进行资源化利用和无害化处置", .duty⟩
theorem rule_f81f171ae96c_20 (e : Evidence) :
    review check_f81f171ae96c_20 e = outcome check_f81f171ae96c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f81f171ae96c_20.context = .yes ∧ e.party check_f81f171ae96c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f81f171ae96c_20.action = .yes ∧ qualification check_f81f171ae96c_20 e = .yes :=
  review_iff check_f81f171ae96c_20 e
example : tests check_f81f171ae96c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第七条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_207c37535c43_7 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_207c37535c43_7 (e : Evidence) :
    review check_207c37535c43_7 e = outcome check_207c37535c43_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_207c37535c43_7.context = .yes ∧ e.party check_207c37535c43_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_207c37535c43_7.action = .yes ∧ qualification check_207c37535c43_7 e = .yes :=
  review_iff check_207c37535c43_7 e
example : tests check_207c37535c43_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十六条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_207c37535c43_16 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_207c37535c43_16 (e : Evidence) :
    review check_207c37535c43_16 e = outcome check_207c37535c43_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_207c37535c43_16.context = .yes ∧ e.party check_207c37535c43_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_207c37535c43_16.action = .yes ∧ qualification check_207c37535c43_16 e = .yes :=
  review_iff check_207c37535c43_16 e
example : tests check_207c37535c43_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十四条（节选）　归侨、侨眷的侨汇收入，银行应按规定及时解付，任何单位或个人不得强行借贷或者非法冻结、扣划、没收。
适用语境与禁止行为
-/
def check_e5efa481b26e_24 : Rule :=
  ⟨"归侨、侨眷的侨汇收入，银行应按规定及时解付", "任何单位或个人", "", "强行借贷或者非法冻结、扣划、没收", .ban⟩
theorem rule_e5efa481b26e_24 (e : Evidence) :
    review check_e5efa481b26e_24 e = outcome check_e5efa481b26e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5efa481b26e_24.context = .yes ∧ e.party check_e5efa481b26e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5efa481b26e_24.action = .yes ∧ qualification check_e5efa481b26e_24 e = .yes :=
  review_iff check_e5efa481b26e_24 e
example : tests check_e5efa481b26e_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十四条（节选）　水土保持设施的所有权人、使用权人或者有关管理单位应当加强对水土保持设施的管理与维护，落实管护责任，保障其功能正常发挥。
适用语境与履行义务
-/
def check_7613982e552a_14 : Rule :=
  ⟨"水土保持设施的所有权人、使用权人或者有关管理单位", "水土保持设施的所有权人、使用权人或者有关管理单位", "", "加强对水土保持设施的管理与维护，落实管护责任，保障其功能正常发挥", .duty⟩
theorem rule_7613982e552a_14 (e : Evidence) :
    review check_7613982e552a_14 e = outcome check_7613982e552a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7613982e552a_14.context = .yes ∧ e.party check_7613982e552a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7613982e552a_14.action = .yes ∧ qualification check_7613982e552a_14 e = .yes :=
  review_iff check_7613982e552a_14 e
example : tests check_7613982e552a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十四条（节选）　设区的市、县级人民政府可以根据本地实际，制定本行政区域内无偿献血的鼓励措施。
适用语境与选择办理
-/
def check_b50419df9aef_14 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "", "根据本地实际，制定本行政区域内无偿献血的鼓励措施", .choice⟩
theorem rule_b50419df9aef_14 (e : Evidence) :
    review check_b50419df9aef_14 e = outcome check_b50419df9aef_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b50419df9aef_14.context = .yes ∧ e.party check_b50419df9aef_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b50419df9aef_14.action = .yes ∧ qualification check_b50419df9aef_14 e = .yes :=
  review_iff check_b50419df9aef_14 e
example : tests check_b50419df9aef_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第三条（节选）　环境影响评价应当客观、公开、公正，综合考虑规划或者建设项目实施后对各种环境因素及其所构成的生态系统可能造成的影响，为决策提供科学依据，促进经济、社会和生态环境全面协调可持续发展。
适用语境与履行义务
-/
def check_ae52862f7280_3 : Rule :=
  ⟨"环境影响评价", "环境影响评价", "", "客观、公开、公正，综合考虑规划或者建设项目实施后对各种环境因素及其所构成的生态系统可能造成的影响，为决策提供科学依据，促进经济、社会和生态环境全面协调可持续发展", .duty⟩
theorem rule_ae52862f7280_3 (e : Evidence) :
    review check_ae52862f7280_3 e = outcome check_ae52862f7280_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae52862f7280_3.context = .yes ∧ e.party check_ae52862f7280_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae52862f7280_3.action = .yes ∧ qualification check_ae52862f7280_3 e = .yes :=
  review_iff check_ae52862f7280_3 e
example : tests check_ae52862f7280_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第十八条（节选）　地方各级政府粮食储备不得低于上一级人民政府确定的数量，并及时足额落实到位。
适用语境与禁止行为
-/
def check_6af9ac4b316a_18 : Rule :=
  ⟨"地方各级政府粮食储备", "地方各级政府粮食储备", "", "低于上一级人民政府确定的数量，并及时足额落实到位", .ban⟩
theorem rule_6af9ac4b316a_18 (e : Evidence) :
    review check_6af9ac4b316a_18 e = outcome check_6af9ac4b316a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6af9ac4b316a_18.context = .yes ∧ e.party check_6af9ac4b316a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6af9ac4b316a_18.action = .yes ∧ qualification check_6af9ac4b316a_18 e = .yes :=
  review_iff check_6af9ac4b316a_18 e
example : tests check_6af9ac4b316a_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十七条（节选）　已建的工程设施，经水行政主管部门进行技术鉴定，不符合防洪安全要求的，建设单位或者使用单位应当限期改建或者采取其他补救措施。
适用语境与履行义务
-/
def check_e15fc4cfeab0_17 : Rule :=
  ⟨"已建的工程设施，经水行政主管部门进行技术鉴定，不符合防洪安全要求的", "建设单位或者使用单位", "", "限期改建或者采取其他补救措施", .duty⟩
theorem rule_e15fc4cfeab0_17 (e : Evidence) :
    review check_e15fc4cfeab0_17 e = outcome check_e15fc4cfeab0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e15fc4cfeab0_17.context = .yes ∧ e.party check_e15fc4cfeab0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e15fc4cfeab0_17.action = .yes ∧ qualification check_e15fc4cfeab0_17 e = .yes :=
  review_iff check_e15fc4cfeab0_17 e
example : tests check_e15fc4cfeab0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第七条（节选）　专门机构或者专门人员中，应当有女性工作人员。
适用语境与履行义务
-/
def check_fc1e13203ac4_7 : Rule :=
  ⟨"专门机构或者专门人员中", "专门机构或者专门人员中", "", "有女性工作人员", .duty⟩
theorem rule_fc1e13203ac4_7 (e : Evidence) :
    review check_fc1e13203ac4_7 e = outcome check_fc1e13203ac4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1e13203ac4_7.context = .yes ∧ e.party check_fc1e13203ac4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1e13203ac4_7.action = .yes ∧ qualification check_fc1e13203ac4_7 e = .yes :=
  review_iff check_fc1e13203ac4_7 e
example : tests check_fc1e13203ac4_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第九条（节选）　新闻媒体应当宣传与工会劳动法律监督相关的法律法规及其实施情况，加强对违反劳动法律法规、侵犯职工合法权益行为的舆论监督。
适用语境与履行义务
-/
def check_eb2a0b9854ef_9 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "宣传与工会劳动法律监督相关的法律法规及其实施情况，加强对违反劳动法律法规、侵犯职工合法权益行为的舆论监督", .duty⟩
theorem rule_eb2a0b9854ef_9 (e : Evidence) :
    review check_eb2a0b9854ef_9 e = outcome check_eb2a0b9854ef_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2a0b9854ef_9.context = .yes ∧ e.party check_eb2a0b9854ef_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2a0b9854ef_9.action = .yes ∧ qualification check_eb2a0b9854ef_9 e = .yes :=
  review_iff check_eb2a0b9854ef_9 e
example : tests check_eb2a0b9854ef_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十八条（节选）　工会应当建立健全劳动法律监督投诉和举报制度。
适用语境与履行义务
-/
def check_eb2a0b9854ef_18 : Rule :=
  ⟨"工会", "工会", "", "建立健全劳动法律监督投诉和举报制度", .duty⟩
theorem rule_eb2a0b9854ef_18 (e : Evidence) :
    review check_eb2a0b9854ef_18 e = outcome check_eb2a0b9854ef_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2a0b9854ef_18.context = .yes ∧ e.party check_eb2a0b9854ef_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2a0b9854ef_18.action = .yes ∧ qualification check_eb2a0b9854ef_18 e = .yes :=
  review_iff check_eb2a0b9854ef_18 e
example : tests check_eb2a0b9854ef_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十二条（节选）　广播、电视、报刊、网络等媒体和通信运营商应当开展公益性征兵宣传。
适用语境与履行义务
-/
def check_57076d6f3e8a_12 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体和通信运营商", "广播、电视、报刊、网络等媒体和通信运营商", "", "开展公益性征兵宣传", .duty⟩
theorem rule_57076d6f3e8a_12 (e : Evidence) :
    review check_57076d6f3e8a_12 e = outcome check_57076d6f3e8a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_12.context = .yes ∧ e.party check_57076d6f3e8a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_12.action = .yes ∧ qualification check_57076d6f3e8a_12 e = .yes :=
  review_iff check_57076d6f3e8a_12 e
example : tests check_57076d6f3e8a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十九条（节选）　具备条件的地方可以依法设立志愿服务基金会，为志愿服务事业发展提供支持与保障。
适用语境与选择办理
-/
def check_66b8747fe55b_29 : Rule :=
  ⟨"具备条件的地方", "具备条件的地方", "", "依法设立志愿服务基金会，为志愿服务事业发展提供支持与保障", .choice⟩
theorem rule_66b8747fe55b_29 (e : Evidence) :
    review check_66b8747fe55b_29 e = outcome check_66b8747fe55b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_66b8747fe55b_29.context = .yes ∧ e.party check_66b8747fe55b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66b8747fe55b_29.action = .yes ∧ qualification check_66b8747fe55b_29 e = .yes :=
  review_iff check_66b8747fe55b_29 e
example : tests check_66b8747fe55b_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三十一条（节选）　文化经营单位的法定代表人、主要负责人、经营管理人员、专业技术人员应当具备相关的法律、专业技术和安全知识。
适用语境与履行义务
-/
def check_fe34fe33036a_31 : Rule :=
  ⟨"文化经营单位的法定代表人、主要负责人、经营管理人员、专业技术人员", "文化经营单位的法定代表人、主要负责人、经营管理人员、专业技术人员", "", "具备相关的法律、专业技术和安全知识", .duty⟩
theorem rule_fe34fe33036a_31 (e : Evidence) :
    review check_fe34fe33036a_31 e = outcome check_fe34fe33036a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe34fe33036a_31.context = .yes ∧ e.party check_fe34fe33036a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe34fe33036a_31.action = .yes ∧ qualification check_fe34fe33036a_31 e = .yes :=
  review_iff check_fe34fe33036a_31 e
example : tests check_fe34fe33036a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十三条（节选）　学校、幼儿园应当建立家校联系机制，利用家访、家长课堂、家长会等方式与未成年人的父母或者其他监护人密切联系。
适用语境与履行义务
-/
def check_c64f875be52e_23 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "建立家校联系机制，利用家访、家长课堂、家长会等方式与未成年人的父母或者其他监护人密切联系", .duty⟩
theorem rule_c64f875be52e_23 (e : Evidence) :
    review check_c64f875be52e_23 e = outcome check_c64f875be52e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_23.context = .yes ∧ e.party check_c64f875be52e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_23.action = .yes ∧ qualification check_c64f875be52e_23 e = .yes :=
  review_iff check_c64f875be52e_23 e
example : tests check_c64f875be52e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第五十条（节选）　法律援助机构应当建立专门办理未成年人案件的法律援助律师库，指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务。
适用语境与履行义务
-/
def check_c64f875be52e_50 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "建立专门办理未成年人案件的法律援助律师库，指派熟悉未成年人身心特点的律师为未成年人提供法律援助服务", .duty⟩
theorem rule_c64f875be52e_50 (e : Evidence) :
    review check_c64f875be52e_50 e = outcome check_c64f875be52e_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_50.context = .yes ∧ e.party check_c64f875be52e_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_50.action = .yes ∧ qualification check_c64f875be52e_50 e = .yes :=
  review_iff check_c64f875be52e_50 e
example : tests check_c64f875be52e_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第十条（节选）　残疾人证应当免费发放。
限定方式与履行义务
-/
def check_37b92f9c4313_10 : Rule :=
  ⟨"残疾人证", "残疾人证", "免费", "发放", .duty⟩
theorem rule_37b92f9c4313_10 (e : Evidence) :
    review check_37b92f9c4313_10 e = outcome check_37b92f9c4313_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_37b92f9c4313_10.context = .yes ∧ e.party check_37b92f9c4313_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37b92f9c4313_10.action = .yes ∧ qualification check_37b92f9c4313_10 e = .yes :=
  review_iff check_37b92f9c4313_10 e
example : tests check_37b92f9c4313_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第三十一条（节选）　依照本条例第二十九条、第三十条规定，被吊销车辆营运证、道路运输从业人员从业资格证和道路运输经营许可证累计三次的，货运车辆驾驶人、货运经营者终身不得从事道路货物运输经营。
适用语境与禁止行为
-/
def check_63873c4e4175_31 : Rule :=
  ⟨"依照本条例第二十九条、第三十条规定，被吊销车辆营运证、道路运输从业人员从业资格证和道路运输经营许可证累计三次的", "货运车辆驾驶人、货运经营者终身", "", "从事道路货物运输经营", .ban⟩
theorem rule_63873c4e4175_31 (e : Evidence) :
    review check_63873c4e4175_31 e = outcome check_63873c4e4175_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_63873c4e4175_31.context = .yes ∧ e.party check_63873c4e4175_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63873c4e4175_31.action = .yes ∧ qualification check_63873c4e4175_31 e = .yes :=
  review_iff check_63873c4e4175_31 e
example : tests check_63873c4e4175_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第二十五条（节选）　血吸虫病防治区域的家畜应当圈养。
适用语境与履行义务
-/
def check_e5f7a5454c9e_25 : Rule :=
  ⟨"血吸虫病防治区域的家畜", "血吸虫病防治区域的家畜", "", "圈养", .duty⟩
theorem rule_e5f7a5454c9e_25 (e : Evidence) :
    review check_e5f7a5454c9e_25 e = outcome check_e5f7a5454c9e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f7a5454c9e_25.context = .yes ∧ e.party check_e5f7a5454c9e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f7a5454c9e_25.action = .yes ∧ qualification check_e5f7a5454c9e_25 e = .yes :=
  review_iff check_e5f7a5454c9e_25 e
example : tests check_e5f7a5454c9e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第十八条（节选）　各级人民政府和县级以上人民政府有关部门、专业监测机构和本条例第七条第一至三项所列单位，应当建立健全二十四小时值守制度，保证联系渠道畅通。
适用语境与履行义务
-/
def check_afac3910cb48_18 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门、专业监测机构和本条例第七条第一至三项所列单位", "各级人民政府和县级以上人民政府有关部门、专业监测机构和本条例第七条第一至三项所列单位", "", "建立健全二十四小时值守制度，保证联系渠道畅通", .duty⟩
theorem rule_afac3910cb48_18 (e : Evidence) :
    review check_afac3910cb48_18 e = outcome check_afac3910cb48_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_afac3910cb48_18.context = .yes ∧ e.party check_afac3910cb48_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afac3910cb48_18.action = .yes ∧ qualification check_afac3910cb48_18 e = .yes :=
  review_iff check_afac3910cb48_18 e
example : tests check_afac3910cb48_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第二十一条（节选）　绿色建筑所有权人、使用权人、物业服务人和专业服务单位不得损坏建筑围护结构和公用的设施设备。
适用语境与禁止行为
-/
def check_f0a440e9a47d_21 : Rule :=
  ⟨"绿色建筑所有权人、使用权人、物业服务人和专业服务单位", "绿色建筑所有权人、使用权人、物业服务人和专业服务单位", "", "损坏建筑围护结构和公用的设施设备", .ban⟩
theorem rule_f0a440e9a47d_21 (e : Evidence) :
    review check_f0a440e9a47d_21 e = outcome check_f0a440e9a47d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0a440e9a47d_21.context = .yes ∧ e.party check_f0a440e9a47d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0a440e9a47d_21.action = .yes ∧ qualification check_f0a440e9a47d_21 e = .yes :=
  review_iff check_f0a440e9a47d_21 e
example : tests check_f0a440e9a47d_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第十条（节选）　街道人大工委可以围绕涉及本辖区的城乡规划、工程项目、征地拆迁、民生实事等重点协商事项，组织代表、人民群众、街道有关单位以及社会有关方面，通过召开协商会等方式，加强沟通协商，推进民生实事落实，解决人民群众普遍关注的重要问题。
适用语境与选择办理
-/
def check_ec58fb61238f_10 : Rule :=
  ⟨"街道人大工委", "街道人大工委", "", "围绕涉及本辖区的城乡规划、工程项目、征地拆迁、民生实事等重点协商事项，组织代表、人民群众、街道有关单位以及社会有关方面，通过召开协商会等方式，加强沟通协商，推进民生实事落实，解决人民群众普遍关注的重要问题", .choice⟩
theorem rule_ec58fb61238f_10 (e : Evidence) :
    review check_ec58fb61238f_10 e = outcome check_ec58fb61238f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec58fb61238f_10.context = .yes ∧ e.party check_ec58fb61238f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec58fb61238f_10.action = .yes ∧ qualification check_ec58fb61238f_10 e = .yes :=
  review_iff check_ec58fb61238f_10 e
example : tests check_ec58fb61238f_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十条（节选）　接到报告或者举报的铁路运输企业、铁路监管部门、有关部门应当根据各自职责及时处理，并反馈相关处理情况。
适用语境与履行义务
-/
def check_312269b9ddcc_10 : Rule :=
  ⟨"接到报告或者举报的铁路运输企业、铁路监管部门、有关部门", "接到报告或者举报的铁路运输企业、铁路监管部门、有关部门", "", "根据各自职责及时处理，并反馈相关处理情况", .duty⟩
theorem rule_312269b9ddcc_10 (e : Evidence) :
    review check_312269b9ddcc_10 e = outcome check_312269b9ddcc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_312269b9ddcc_10.context = .yes ∧ e.party check_312269b9ddcc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_312269b9ddcc_10.action = .yes ∧ qualification check_312269b9ddcc_10 e = .yes :=
  review_iff check_312269b9ddcc_10 e
example : tests check_312269b9ddcc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十八条（节选）　海事管理机构和交通运输、生态环境、住房城乡建设、城市管理等部门，应当依法对船舶污染物送交、接收、转运和处置实施联合监管。
适用语境与履行义务
-/
def check_a0207cd7bf41_28 : Rule :=
  ⟨"海事管理机构和交通运输、生态环境、住房城乡建设、城市管理等部门", "海事管理机构和交通运输、生态环境、住房城乡建设、城市管理等部门", "", "依法对船舶污染物送交、接收、转运和处置实施联合监管", .duty⟩
theorem rule_a0207cd7bf41_28 (e : Evidence) :
    review check_a0207cd7bf41_28 e = outcome check_a0207cd7bf41_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0207cd7bf41_28.context = .yes ∧ e.party check_a0207cd7bf41_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0207cd7bf41_28.action = .yes ∧ qualification check_a0207cd7bf41_28 e = .yes :=
  review_iff check_a0207cd7bf41_28 e
example : tests check_a0207cd7bf41_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第三十七条（节选）　非煤矿山行业主管部门和有关部门的监督检查人员进行监督检查时，依法查阅有关资料，进入现场进行检查，非煤矿山企业应当予以配合。
适用语境与履行义务
-/
def check_9a6a6185dab3_37 : Rule :=
  ⟨"非煤矿山行业主管部门和有关部门的监督检查人员进行监督检查时，依法查阅有关资料，进入现场进行检查", "非煤矿山企业", "", "予以配合", .duty⟩
theorem rule_9a6a6185dab3_37 (e : Evidence) :
    review check_9a6a6185dab3_37 e = outcome check_9a6a6185dab3_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a6a6185dab3_37.context = .yes ∧ e.party check_9a6a6185dab3_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a6a6185dab3_37.action = .yes ∧ qualification check_9a6a6185dab3_37 e = .yes :=
  review_iff check_9a6a6185dab3_37 e
example : tests check_9a6a6185dab3_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第五条（节选）　风景名胜区内的所有单位应当服从管委会的统一管理。
适用语境与履行义务
-/
def check_f60178427837_5 : Rule :=
  ⟨"风景名胜区内的所有单位", "风景名胜区内的所有单位", "", "服从管委会的统一管理", .duty⟩
theorem rule_f60178427837_5 (e : Evidence) :
    review check_f60178427837_5 e = outcome check_f60178427837_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f60178427837_5.context = .yes ∧ e.party check_f60178427837_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f60178427837_5.action = .yes ∧ qualification check_f60178427837_5 e = .yes :=
  review_iff check_f60178427837_5 e
example : tests check_f60178427837_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
