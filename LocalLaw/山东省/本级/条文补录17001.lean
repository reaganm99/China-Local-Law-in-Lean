import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第四十五条（节选）　情节严重的，本级人民代表大会常务委员会主任会议可以要求其作出说明，或者建议有关机关对责任人员依法给予处分。
同一主体整组行为的选择办理
-/
def check_3e603cd6703c_45 : Rule :=
  ⟨"情节严重的", "本级人民代表大会常务委员会主任会议", "", "要求其作出说明，或者建议有关机关对责任人员依法给予处分", .choice⟩
theorem rule_3e603cd6703c_45 (e : Evidence) :
    review check_3e603cd6703c_45 e = outcome check_3e603cd6703c_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e603cd6703c_45.context = .yes ∧ e.party check_3e603cd6703c_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e603cd6703c_45.action = .yes ∧ qualification check_3e603cd6703c_45 e = .yes :=
  review_iff check_3e603cd6703c_45 e
example : tests check_3e603cd6703c_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第九条（节选）　本条例第七条所列建设项目，建设单位应当先向国家安全机关申请国家安全事项审查；
同一主体整组行为的履行义务
-/
def check_68e7e3060abe_9 : Rule :=
  ⟨"本条例第七条所列建设项目", "建设单位", "", "先向国家安全机关申请国家安全事项审查", .duty⟩
theorem rule_68e7e3060abe_9 (e : Evidence) :
    review check_68e7e3060abe_9 e = outcome check_68e7e3060abe_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_68e7e3060abe_9.context = .yes ∧ e.party check_68e7e3060abe_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68e7e3060abe_9.action = .yes ∧ qualification check_68e7e3060abe_9 e = .yes :=
  review_iff check_68e7e3060abe_9 e
example : tests check_68e7e3060abe_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十二条（节选）　监狱、看守所、强制隔离戒毒所、拘留所、社区矫正机构应当按照职责，对服刑、被拘留、被强制隔离戒毒等人员开展法治宣传教育。
同一主体整组行为的履行义务
-/
def check_4a81bc7ce7e2_22 : Rule :=
  ⟨"本条适用范围与共同条件", "监狱、看守所、强制隔离戒毒所、拘留所、社区矫正机构", "", "按照职责，对服刑、被拘留、被强制隔离戒毒等人员开展法治宣传教育", .duty⟩
theorem rule_4a81bc7ce7e2_22 (e : Evidence) :
    review check_4a81bc7ce7e2_22 e = outcome check_4a81bc7ce7e2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a81bc7ce7e2_22.context = .yes ∧ e.party check_4a81bc7ce7e2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a81bc7ce7e2_22.action = .yes ∧ qualification check_4a81bc7ce7e2_22 e = .yes :=
  review_iff check_4a81bc7ce7e2_22 e
example : tests check_4a81bc7ce7e2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十三条（节选）　船舶、设施、民用航空器以及从事海上活动的其他单位，应当建立健全安全管理制度，定期对从业人员进行专业培训，做好参与海上活动人员的安全教育，落实安全防范措施，提高自救、互救和获得他救的能力。
同一主体整组行为的履行义务
-/
def check_b778c354ebb3_43 : Rule :=
  ⟨"本条适用范围与共同条件", "船舶、设施、民用航空器以及从事海上活动的其他单位", "", "建立健全安全管理制度，定期对从业人员进行专业培训，做好参与海上活动人员的安全教育，落实安全防范措施，提高自救、互救和获得他救的能力", .duty⟩
theorem rule_b778c354ebb3_43 (e : Evidence) :
    review check_b778c354ebb3_43 e = outcome check_b778c354ebb3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b778c354ebb3_43.context = .yes ∧ e.party check_b778c354ebb3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b778c354ebb3_43.action = .yes ∧ qualification check_b778c354ebb3_43 e = .yes :=
  review_iff check_b778c354ebb3_43 e
example : tests check_b778c354ebb3_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第二十二条（节选）　设区的市人民政府农业农村、自然资源、卫生健康、海洋、林业等部门可以根据需要建立种质资源库。
同一主体整组行为的选择办理
-/
def check_94236d90bf1d_22 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市人民政府农业农村、自然资源、卫生健康、海洋、林业等部门", "", "根据需要建立种质资源库", .choice⟩
theorem rule_94236d90bf1d_22 (e : Evidence) :
    review check_94236d90bf1d_22 e = outcome check_94236d90bf1d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_94236d90bf1d_22.context = .yes ∧ e.party check_94236d90bf1d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94236d90bf1d_22.action = .yes ∧ qualification check_94236d90bf1d_22 e = .yes :=
  review_iff check_94236d90bf1d_22 e
example : tests check_94236d90bf1d_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第七条（节选）　其他有关部门和单位应当配合做好禁毒相关工作。
同一主体整组行为的履行义务
-/
def check_6858842852fa_7 : Rule :=
  ⟨"本条适用范围与共同条件", "其他有关部门和单位", "", "配合做好禁毒相关工作", .duty⟩
theorem rule_6858842852fa_7 (e : Evidence) :
    review check_6858842852fa_7 e = outcome check_6858842852fa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_7.context = .yes ∧ e.party check_6858842852fa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_7.action = .yes ∧ qualification check_6858842852fa_7 e = .yes :=
  review_iff check_6858842852fa_7 e
example : tests check_6858842852fa_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第八条（节选）　县（市、区）禁毒委员会应当对乡镇人民政府、街道办事处开展禁毒工作情况进行指导、检查。
同一主体整组行为的履行义务
-/
def check_6858842852fa_8 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市、区）禁毒委员会", "", "对乡镇人民政府、街道办事处开展禁毒工作情况进行指导、检查", .duty⟩
theorem rule_6858842852fa_8 (e : Evidence) :
    review check_6858842852fa_8 e = outcome check_6858842852fa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_8.context = .yes ∧ e.party check_6858842852fa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_8.action = .yes ∧ qualification check_6858842852fa_8 e = .yes :=
  review_iff check_6858842852fa_8 e
example : tests check_6858842852fa_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十五条（节选）　教育行政部门、中小学校应当将禁毒知识纳入教育教学内容，开展禁毒宣传教育活动，对学生进行禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_6858842852fa_15 : Rule :=
  ⟨"本条适用范围与共同条件", "教育行政部门、中小学校", "", "将禁毒知识纳入教育教学内容，开展禁毒宣传教育活动，对学生进行禁毒宣传教育", .duty⟩
theorem rule_6858842852fa_15 (e : Evidence) :
    review check_6858842852fa_15 e = outcome check_6858842852fa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_15.context = .yes ∧ e.party check_6858842852fa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_15.action = .yes ∧ qualification check_6858842852fa_15 e = .yes :=
  review_iff check_6858842852fa_15 e
example : tests check_6858842852fa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十九条（节选）　共产主义青年团、妇女联合会等团体应当会同村民委员会、居民委员会开展家庭禁毒宣传教育，增强家庭和青少年的禁毒意识。
同一主体整组行为的履行义务
-/
def check_6858842852fa_19 : Rule :=
  ⟨"本条适用范围与共同条件", "共产主义青年团、妇女联合会等团体", "", "会同村民委员会、居民委员会开展家庭禁毒宣传教育，增强家庭和青少年的禁毒意识", .duty⟩
theorem rule_6858842852fa_19 (e : Evidence) :
    review check_6858842852fa_19 e = outcome check_6858842852fa_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6858842852fa_19.context = .yes ∧ e.party check_6858842852fa_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6858842852fa_19.action = .yes ∧ qualification check_6858842852fa_19 e = .yes :=
  review_iff check_6858842852fa_19 e
example : tests check_6858842852fa_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第五十三条（节选）　公路水路客运、城市公交、轨道交通、铁路、民航等运营单位应当落实安全防范制度，在运营场所、站点、线路、公共交通工具等场所配备必要的安全防护设备、设施。
同一主体整组行为的履行义务
-/
def check_b3e14f148fa0_53 : Rule :=
  ⟨"本条适用范围与共同条件", "公路水路客运、城市公交、轨道交通、铁路、民航等运营单位", "", "落实安全防范制度，在运营场所、站点、线路、公共交通工具等场所配备必要的安全防护设备、设施", .duty⟩
theorem rule_b3e14f148fa0_53 (e : Evidence) :
    review check_b3e14f148fa0_53 e = outcome check_b3e14f148fa0_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_53.context = .yes ∧ e.party check_b3e14f148fa0_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_53.action = .yes ∧ qualification check_b3e14f148fa0_53 e = .yes :=
  review_iff check_b3e14f148fa0_53 e
example : tests check_b3e14f148fa0_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第七十三条（节选）　突发事件应急期间，公安、交通运输等部门应当依法优化改进交通管控措施，优先保障运送应急物资、设备、工具、应急救援人员和受到危害的人员，并及时向社会发布路况和交通管制信息。
同一主体整组行为的履行义务
-/
def check_b3e14f148fa0_73 : Rule :=
  ⟨"突发事件应急期间", "公安、交通运输等部门", "", "依法优化改进交通管控措施，优先保障运送应急物资、设备、工具、应急救援人员和受到危害的人员，并及时向社会发布路况和交通管制信息", .duty⟩
theorem rule_b3e14f148fa0_73 (e : Evidence) :
    review check_b3e14f148fa0_73 e = outcome check_b3e14f148fa0_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e14f148fa0_73.context = .yes ∧ e.party check_b3e14f148fa0_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e14f148fa0_73.action = .yes ∧ qualification check_b3e14f148fa0_73 e = .yes :=
  review_iff check_b3e14f148fa0_73 e
example : tests check_b3e14f148fa0_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
