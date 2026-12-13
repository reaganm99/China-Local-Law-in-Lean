import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第六条（节选）　世界地质公园规划应当合理布局相关基础设施、服务设施及配套设施建设，统筹做好生态保护修复、旅游活动和资源利用，纳入州及有关县（市）国土空间规划“一张图”监督信息系统。
适用语境与履行义务
-/
def check_da424802ed23_6 : Rule :=
  ⟨"世界地质公园规划", "世界地质公园规划", "", "合理布局相关基础设施、服务设施及配套设施建设，统筹做好生态保护修复、旅游活动和资源利用，纳入州及有关县（市）国土空间规划“一张图”监督信息系统", .duty⟩
theorem rule_da424802ed23_6 (e : Evidence) :
    review check_da424802ed23_6 e = outcome check_da424802ed23_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_da424802ed23_6.context = .yes ∧ e.party check_da424802ed23_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da424802ed23_6.action = .yes ∧ qualification check_da424802ed23_6 e = .yes :=
  review_iff check_da424802ed23_6 e
example : tests check_da424802ed23_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十六条（节选）　州人民政府应当推动湘西世界地质公园与张家界世界地质公园、恩施大峡谷—腾龙洞世界地质公园等协同发展，建立地质遗迹保护与合理利用的协作机制，加强地质科研、科普教育、监测管理与品牌推广等合作交流，联合开发跨区域地学旅游线路，共同打造武陵山片区地学旅游品牌。
适用语境与履行义务
-/
def check_da424802ed23_16 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "推动湘西世界地质公园与张家界世界地质公园、恩施大峡谷—腾龙洞世界地质公园等协同发展，建立地质遗迹保护与合理利用的协作机制，加强地质科研、科普教育、监测管理与品牌推广等合作交流，联合开发跨区域地学旅游线路，共同打造武陵山片区地学旅游品牌", .duty⟩
theorem rule_da424802ed23_16 (e : Evidence) :
    review check_da424802ed23_16 e = outcome check_da424802ed23_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_da424802ed23_16.context = .yes ∧ e.party check_da424802ed23_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da424802ed23_16.action = .yes ∧ qualification check_da424802ed23_16 e = .yes :=
  review_iff check_da424802ed23_16 e
example : tests check_da424802ed23_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十七条（节选）　任何单位和个人都有保护世界地质公园地质遗迹及其他自然和文化遗产的义务，有权对违反本条例的行为进行劝阻、举报。
适用语境与行使权利
-/
def check_da424802ed23_17 : Rule :=
  ⟨"任何单位和个人都有保护世界地质公园地质遗迹及其他自然和文化遗产的义务", "任何单位和个人都有保护世界地质公园地质遗迹及其他自然和文化遗产的义务", "", "对违反本条例的行为进行劝阻、举报", .right⟩
theorem rule_da424802ed23_17 (e : Evidence) :
    review check_da424802ed23_17 e = outcome check_da424802ed23_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_da424802ed23_17.context = .yes ∧ e.party check_da424802ed23_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da424802ed23_17.action = .yes ∧ qualification check_da424802ed23_17 e = .yes :=
  review_iff check_da424802ed23_17 e
example : tests check_da424802ed23_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第三条（节选）　农村村民住房建设应当合理利用土地，切实保护耕地。
适用语境与履行义务
-/
def check_26d9d4c6c0ea_3 : Rule :=
  ⟨"农村村民住房建设", "农村村民住房建设", "", "合理利用土地，切实保护耕地", .duty⟩
theorem rule_26d9d4c6c0ea_3 (e : Evidence) :
    review check_26d9d4c6c0ea_3 e = outcome check_26d9d4c6c0ea_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_26d9d4c6c0ea_3.context = .yes ∧ e.party check_26d9d4c6c0ea_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26d9d4c6c0ea_3.action = .yes ∧ qualification check_26d9d4c6c0ea_3 e = .yes :=
  review_iff check_26d9d4c6c0ea_3 e
example : tests check_26d9d4c6c0ea_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府主导、社会共建、全民参与的原则。
适用语境与履行义务
-/
def check_41ac4967feaa_3 : Rule :=
  ⟨"文明行为促进工作", "文明行为促进工作", "", "坚持党委领导、政府主导、社会共建、全民参与的原则", .duty⟩
theorem rule_41ac4967feaa_3 (e : Evidence) :
    review check_41ac4967feaa_3 e = outcome check_41ac4967feaa_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_3.context = .yes ∧ e.party check_41ac4967feaa_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_3.action = .yes ∧ qualification check_41ac4967feaa_3 e = .yes :=
  review_iff check_41ac4967feaa_3 e
example : tests check_41ac4967feaa_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第六条（节选）　公民应当积极参与文明行为促进工作，集中开展文明行为宣传、实践活动。
适用语境与履行义务
-/
def check_41ac4967feaa_6 : Rule :=
  ⟨"公民", "公民", "", "积极参与文明行为促进工作，集中开展文明行为宣传、实践活动", .duty⟩
theorem rule_41ac4967feaa_6 (e : Evidence) :
    review check_41ac4967feaa_6 e = outcome check_41ac4967feaa_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_6.context = .yes ∧ e.party check_41ac4967feaa_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_6.action = .yes ∧ qualification check_41ac4967feaa_6 e = .yes :=
  review_iff check_41ac4967feaa_6 e
example : tests check_41ac4967feaa_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第八条（节选）　公民应当自觉践行社会主义核心价值观，铸牢中华民族共同体意识，维护国家统一，遵守法律法规，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，积极参与文明创建。
适用语境与履行义务
-/
def check_41ac4967feaa_8 : Rule :=
  ⟨"公民", "公民", "", "自觉践行社会主义核心价值观，铸牢中华民族共同体意识，维护国家统一，遵守法律法规，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，积极参与文明创建", .duty⟩
theorem rule_41ac4967feaa_8 (e : Evidence) :
    review check_41ac4967feaa_8 e = outcome check_41ac4967feaa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_8.context = .yes ∧ e.party check_41ac4967feaa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_8.action = .yes ∧ qualification check_41ac4967feaa_8 e = .yes :=
  review_iff check_41ac4967feaa_8 e
example : tests check_41ac4967feaa_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十四条（节选）　尊重和保护见义勇为人员，州、县（市）人民政府应当对见义勇为人员及时依法确认和褒奖。
适用语境与履行义务
-/
def check_41ac4967feaa_24 : Rule :=
  ⟨"尊重和保护见义勇为人员", "州、县（市）人民政府", "", "对见义勇为人员及时依法确认和褒奖", .duty⟩
theorem rule_41ac4967feaa_24 (e : Evidence) :
    review check_41ac4967feaa_24 e = outcome check_41ac4967feaa_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_24.context = .yes ∧ e.party check_41ac4967feaa_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_24.action = .yes ∧ qualification check_41ac4967feaa_24 e = .yes :=
  review_iff check_41ac4967feaa_24 e
example : tests check_41ac4967feaa_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十四条（节选）　报纸、广播、电视、网络媒体和户外广告设施经营管理单位等应当按照规定刊播公益广告，褒扬和宣传文明行为。
适用语境与履行义务
-/
def check_41ac4967feaa_34 : Rule :=
  ⟨"报纸、广播、电视、网络媒体和户外广告设施经营管理单位等", "报纸、广播、电视、网络媒体和户外广告设施经营管理单位等", "", "按照规定刊播公益广告，褒扬和宣传文明行为", .duty⟩
theorem rule_41ac4967feaa_34 (e : Evidence) :
    review check_41ac4967feaa_34 e = outcome check_41ac4967feaa_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_34.context = .yes ∧ e.party check_41ac4967feaa_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_34.action = .yes ∧ qualification check_41ac4967feaa_34 e = .yes :=
  review_iff check_41ac4967feaa_34 e
example : tests check_41ac4967feaa_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十七条（节选）　行政主管部门在查处、纠正不文明行为时，应当坚持惩处与教育相结合，教育公民、法人、其他组织自觉遵守文明行为规范。
适用语境与履行义务
-/
def check_41ac4967feaa_37 : Rule :=
  ⟨"行政主管部门在查处、纠正不文明行为时", "行政主管部门在查处、纠正不文明行为时", "", "坚持惩处与教育相结合，教育公民、法人、其他组织自觉遵守文明行为规范", .duty⟩
theorem rule_41ac4967feaa_37 (e : Evidence) :
    review check_41ac4967feaa_37 e = outcome check_41ac4967feaa_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_37.context = .yes ∧ e.party check_41ac4967feaa_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_37.action = .yes ∧ qualification check_41ac4967feaa_37 e = .yes :=
  review_iff check_41ac4967feaa_37 e
example : tests check_41ac4967feaa_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第四条（节选）　【州县政府职责】州、县（市）人民政府应当加强对气象灾害防御工作的组织、领导和协调，完善气象灾害综合防御体系。
适用语境与履行义务
-/
def check_3245bf218c37_4 : Rule :=
  ⟨"【州县政府职责】州、县（市）人民政府", "【州县政府职责】州、县（市）人民政府", "", "加强对气象灾害防御工作的组织、领导和协调，完善气象灾害综合防御体系", .duty⟩
theorem rule_3245bf218c37_4 (e : Evidence) :
    review check_3245bf218c37_4 e = outcome check_3245bf218c37_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_4.context = .yes ∧ e.party check_3245bf218c37_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_4.action = .yes ∧ qualification check_3245bf218c37_4 e = .yes :=
  review_iff check_3245bf218c37_4 e
example : tests check_3245bf218c37_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第五条（节选）　【乡镇职责】乡、镇人民政府、街道办事处应当做好气象灾害防御工作。
适用语境与履行义务
-/
def check_3245bf218c37_5 : Rule :=
  ⟨"【乡镇职责】乡、镇人民政府、街道办事处", "【乡镇职责】乡、镇人民政府、街道办事处", "", "做好气象灾害防御工作", .duty⟩
theorem rule_3245bf218c37_5 (e : Evidence) :
    review check_3245bf218c37_5 e = outcome check_3245bf218c37_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_5.context = .yes ∧ e.party check_3245bf218c37_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_5.action = .yes ∧ qualification check_3245bf218c37_5 e = .yes :=
  review_iff check_3245bf218c37_5 e
example : tests check_3245bf218c37_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第七条（节选）　【防御规划】州、县（市）人民政府应当组织气象等有关部门对本行政区域内发生的气象灾害情况开展气象灾害普查，建立气象灾害数据库，进行气象灾害风险评估，划定气象灾害风险区域，并根据上级人民政府气象灾害防御规划，结合本地气象灾害特点和风险评估结果，编制本行政区域气象灾害防御规划。
适用语境与履行义务
-/
def check_3245bf218c37_7 : Rule :=
  ⟨"【防御规划】州、县（市）人民政府", "【防御规划】州、县（市）人民政府", "", "组织气象等有关部门对本行政区域内发生的气象灾害情况开展气象灾害普查，建立气象灾害数据库，进行气象灾害风险评估，划定气象灾害风险区域，并根据上级人民政府气象灾害防御规划，结合本地气象灾害特点和风险评估结果，编制本行政区域气象灾害防御规划", .duty⟩
theorem rule_3245bf218c37_7 (e : Evidence) :
    review check_3245bf218c37_7 e = outcome check_3245bf218c37_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_7.context = .yes ∧ e.party check_3245bf218c37_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_7.action = .yes ∧ qualification check_3245bf218c37_7 e = .yes :=
  review_iff check_3245bf218c37_7 e
example : tests check_3245bf218c37_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第八条（节选）　【规划应用】编制城乡规划、土地利用总体规划应当体现气象灾害防御的要求。
适用语境与履行义务
-/
def check_3245bf218c37_8 : Rule :=
  ⟨"【规划应用】编制城乡规划、土地利用总体规划", "【规划应用】编制城乡规划、土地利用总体规划", "", "体现气象灾害防御的要求", .duty⟩
theorem rule_3245bf218c37_8 (e : Evidence) :
    review check_3245bf218c37_8 e = outcome check_3245bf218c37_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_8.context = .yes ∧ e.party check_3245bf218c37_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_8.action = .yes ∧ qualification check_3245bf218c37_8 e = .yes :=
  review_iff check_3245bf218c37_8 e
example : tests check_3245bf218c37_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十六条（节选）　【联合监测及信息共享】按照合理布局、有效利用、资源共享的原则，州人民政府应当组织建立跨地区、跨部门的气象灾害联合监测网络和气象灾害监测信息共享平台，完善气象灾害监测体系和信息共享机制。
适用语境与履行义务
-/
def check_3245bf218c37_16 : Rule :=
  ⟨"【联合监测及信息共享】按照合理布局、有效利用、资源共享的原则", "州人民政府", "", "组织建立跨地区、跨部门的气象灾害联合监测网络和气象灾害监测信息共享平台，完善气象灾害监测体系和信息共享机制", .duty⟩
theorem rule_3245bf218c37_16 (e : Evidence) :
    review check_3245bf218c37_16 e = outcome check_3245bf218c37_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_16.context = .yes ∧ e.party check_3245bf218c37_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_16.action = .yes ∧ qualification check_3245bf218c37_16 e = .yes :=
  review_iff check_3245bf218c37_16 e
example : tests check_3245bf218c37_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三条（节选）　在浦市历史文化名镇保护范围内活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_e88c8f675ce4_3 : Rule :=
  ⟨"在浦市历史文化名镇保护范围内活动的单位和个人", "在浦市历史文化名镇保护范围内活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_e88c8f675ce4_3 (e : Evidence) :
    review check_e88c8f675ce4_3 e = outcome check_e88c8f675ce4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e88c8f675ce4_3.context = .yes ∧ e.party check_e88c8f675ce4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e88c8f675ce4_3.action = .yes ∧ qualification check_e88c8f675ce4_3 e = .yes :=
  review_iff check_e88c8f675ce4_3 e
example : tests check_e88c8f675ce4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第四条（节选）　浦市历史文化名镇的保护应当遵循科学规划、严格保护的原则。
适用语境与履行义务
-/
def check_e88c8f675ce4_4 : Rule :=
  ⟨"浦市历史文化名镇的保护", "浦市历史文化名镇的保护", "", "遵循科学规划、严格保护的原则", .duty⟩
theorem rule_e88c8f675ce4_4 (e : Evidence) :
    review check_e88c8f675ce4_4 e = outcome check_e88c8f675ce4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e88c8f675ce4_4.context = .yes ∧ e.party check_e88c8f675ce4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e88c8f675ce4_4.action = .yes ∧ qualification check_e88c8f675ce4_4 e = .yes :=
  review_iff check_e88c8f675ce4_4 e
example : tests check_e88c8f675ce4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第八条（节选）　物业服务企业应当按照有关法律、法规和合同约定，妥善维修、养护、清洁、绿化和经营管理物业服务区域内的业主共有部分，维护物业服务区域内的基本秩序，采取合理措施保护业主的人身、财产安全。
适用语境与履行义务
-/
def check_e38925bb941b_8 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "按照有关法律、法规和合同约定，妥善维修、养护、清洁、绿化和经营管理物业服务区域内的业主共有部分，维护物业服务区域内的基本秩序，采取合理措施保护业主的人身、财产安全", .duty⟩
theorem rule_e38925bb941b_8 (e : Evidence) :
    review check_e38925bb941b_8 e = outcome check_e38925bb941b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e38925bb941b_8.context = .yes ∧ e.party check_e38925bb941b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e38925bb941b_8.action = .yes ∧ qualification check_e38925bb941b_8 e = .yes :=
  review_iff check_e38925bb941b_8 e
example : tests check_e38925bb941b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第三条（节选）　凡在白云山保护区内活动的单位和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_2b25ea31b048_3 : Rule :=
  ⟨"凡在白云山保护区内活动的单位和个人", "凡在白云山保护区内活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_2b25ea31b048_3 (e : Evidence) :
    review check_2b25ea31b048_3 e = outcome check_2b25ea31b048_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_3.context = .yes ∧ e.party check_2b25ea31b048_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_3.action = .yes ∧ qualification check_2b25ea31b048_3 e = .yes :=
  review_iff check_2b25ea31b048_3 e
example : tests check_2b25ea31b048_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第四条（节选）　白云山保护区的保护管理应当坚持保护优先、科学规划、严格管理、规范利用的原则。
适用语境与履行义务
-/
def check_2b25ea31b048_4 : Rule :=
  ⟨"白云山保护区的保护管理", "白云山保护区的保护管理", "", "坚持保护优先、科学规划、严格管理、规范利用的原则", .duty⟩
theorem rule_2b25ea31b048_4 (e : Evidence) :
    review check_2b25ea31b048_4 e = outcome check_2b25ea31b048_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_4.context = .yes ∧ e.party check_2b25ea31b048_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_4.action = .yes ∧ qualification check_2b25ea31b048_4 e = .yes :=
  review_iff check_2b25ea31b048_4 e
example : tests check_2b25ea31b048_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第五条（节选）　白云山保护区所在地乡（镇）人民政府应当配合白云山保护区管理机构做好保护管理工作。
适用语境与履行义务
-/
def check_2b25ea31b048_5 : Rule :=
  ⟨"白云山保护区所在地乡（镇）人民政府", "白云山保护区所在地乡（镇）人民政府", "", "配合白云山保护区管理机构做好保护管理工作", .duty⟩
theorem rule_2b25ea31b048_5 (e : Evidence) :
    review check_2b25ea31b048_5 e = outcome check_2b25ea31b048_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_5.context = .yes ∧ e.party check_2b25ea31b048_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_5.action = .yes ∧ qualification check_2b25ea31b048_5 e = .yes :=
  review_iff check_2b25ea31b048_5 e
example : tests check_2b25ea31b048_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第十六条（节选）　白云山保护区核心区内未经批准任何单位和个人不得进入。
适用语境与禁止行为
-/
def check_2b25ea31b048_16 : Rule :=
  ⟨"白云山保护区核心区内未经批准任何单位和个人", "白云山保护区核心区内未经批准任何单位和个人", "", "进入", .ban⟩
theorem rule_2b25ea31b048_16 (e : Evidence) :
    review check_2b25ea31b048_16 e = outcome check_2b25ea31b048_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_16.context = .yes ∧ e.party check_2b25ea31b048_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_16.action = .yes ∧ qualification check_2b25ea31b048_16 e = .yes :=
  review_iff check_2b25ea31b048_16 e
example : tests check_2b25ea31b048_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第二条（节选）　在芙蓉镇历史文化名镇保护范围内活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_b671976286e9_2 : Rule :=
  ⟨"在芙蓉镇历史文化名镇保护范围内活动的单位和个人", "在芙蓉镇历史文化名镇保护范围内活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_b671976286e9_2 (e : Evidence) :
    review check_b671976286e9_2 e = outcome check_b671976286e9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b671976286e9_2.context = .yes ∧ e.party check_b671976286e9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b671976286e9_2.action = .yes ∧ qualification check_b671976286e9_2 e = .yes :=
  review_iff check_b671976286e9_2 e
example : tests check_b671976286e9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第三条（节选）　在边城历史文化名镇保护范围内活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_175780ba3bc3_3 : Rule :=
  ⟨"在边城历史文化名镇保护范围内活动的单位和个人", "在边城历史文化名镇保护范围内活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_175780ba3bc3_3 (e : Evidence) :
    review check_175780ba3bc3_3 e = outcome check_175780ba3bc3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_175780ba3bc3_3.context = .yes ∧ e.party check_175780ba3bc3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_175780ba3bc3_3.action = .yes ∧ qualification check_175780ba3bc3_3 e = .yes :=
  review_iff check_175780ba3bc3_3 e
example : tests check_175780ba3bc3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十条（节选）　保护范围内的村（居）民应当在划定的区域或者殡仪馆办理丧事，文明、节俭治丧。
适用语境与履行义务
-/
def check_175780ba3bc3_20 : Rule :=
  ⟨"保护范围内的村（居）民", "保护范围内的村（居）民", "", "在划定的区域或者殡仪馆办理丧事，文明、节俭治丧", .duty⟩
theorem rule_175780ba3bc3_20 (e : Evidence) :
    review check_175780ba3bc3_20 e = outcome check_175780ba3bc3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_175780ba3bc3_20.context = .yes ∧ e.party check_175780ba3bc3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_175780ba3bc3_20.action = .yes ∧ qualification check_175780ba3bc3_20 e = .yes :=
  review_iff check_175780ba3bc3_20 e
example : tests check_175780ba3bc3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
