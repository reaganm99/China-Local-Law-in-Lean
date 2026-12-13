import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十五条（节选）　历史建筑活化利用的，保护责任人应当向县人民政府住房和城乡建设主管部门备案。
适用语境与履行义务
-/
def check_5fc6dee5a2ec_15 : Rule :=
  ⟨"历史建筑活化利用的", "保护责任人", "", "向县人民政府住房和城乡建设主管部门备案", .duty⟩
theorem rule_5fc6dee5a2ec_15 (e : Evidence) :
    review check_5fc6dee5a2ec_15 e = outcome check_5fc6dee5a2ec_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fc6dee5a2ec_15.context = .yes ∧ e.party check_5fc6dee5a2ec_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fc6dee5a2ec_15.action = .yes ∧ qualification check_5fc6dee5a2ec_15 e = .yes :=
  review_iff check_5fc6dee5a2ec_15 e
example : tests check_5fc6dee5a2ec_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十条（节选）　县人民政府应当建立名城保护第三方评估机制，定期对保护规划实施情况进行监督检查和监测评估，对发现的问题及时纠正、处理。
适用语境与履行义务
-/
def check_5fc6dee5a2ec_20 : Rule :=
  ⟨"县人民政府", "县人民政府", "", "建立名城保护第三方评估机制，定期对保护规划实施情况进行监督检查和监测评估，对发现的问题及时纠正、处理", .duty⟩
theorem rule_5fc6dee5a2ec_20 (e : Evidence) :
    review check_5fc6dee5a2ec_20 e = outcome check_5fc6dee5a2ec_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fc6dee5a2ec_20.context = .yes ∧ e.party check_5fc6dee5a2ec_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fc6dee5a2ec_20.action = .yes ∧ qualification check_5fc6dee5a2ec_20 e = .yes :=
  review_iff check_5fc6dee5a2ec_20 e
example : tests check_5fc6dee5a2ec_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十三条（节选）　名城保护利用应当保障当地村（居）民的合法权益，调动其参与保护的积极性。
适用语境与履行义务
-/
def check_5fc6dee5a2ec_23 : Rule :=
  ⟨"名城保护利用", "名城保护利用", "", "保障当地村（居）民的合法权益，调动其参与保护的积极性", .duty⟩
theorem rule_5fc6dee5a2ec_23 (e : Evidence) :
    review check_5fc6dee5a2ec_23 e = outcome check_5fc6dee5a2ec_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fc6dee5a2ec_23.context = .yes ∧ e.party check_5fc6dee5a2ec_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fc6dee5a2ec_23.action = .yes ∧ qualification check_5fc6dee5a2ec_23 e = .yes :=
  review_iff check_5fc6dee5a2ec_23 e
example : tests check_5fc6dee5a2ec_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第五条（节选）　自治州、县（市）人民政府应当加强对民宿管理和促进工作的统筹，综合协调民宿产业发展，制定和实施促进民宿产业持续健康发展的政策措施，解决民宿产业发展的重大问题，推动民宿产业与相关产业的协调、融合发展。
适用语境与履行义务
-/
def check_49f3d306932f_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强对民宿管理和促进工作的统筹，综合协调民宿产业发展，制定和实施促进民宿产业持续健康发展的政策措施，解决民宿产业发展的重大问题，推动民宿产业与相关产业的协调、融合发展", .duty⟩
theorem rule_49f3d306932f_5 (e : Evidence) :
    review check_49f3d306932f_5 e = outcome check_49f3d306932f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_49f3d306932f_5.context = .yes ∧ e.party check_49f3d306932f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49f3d306932f_5.action = .yes ∧ qualification check_49f3d306932f_5 e = .yes :=
  review_iff check_49f3d306932f_5 e
example : tests check_49f3d306932f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十六条（节选）　民宿经营者应当将相关证照、投诉方式以及紧急避难逃生位置图等置于经营场所醒目位置，公示服务项目和收费标准，做到明码标价、公平竞争、诚信经营。
适用语境与履行义务
-/
def check_49f3d306932f_16 : Rule :=
  ⟨"民宿经营者", "民宿经营者", "", "将相关证照、投诉方式以及紧急避难逃生位置图等置于经营场所醒目位置，公示服务项目和收费标准，做到明码标价、公平竞争、诚信经营", .duty⟩
theorem rule_49f3d306932f_16 (e : Evidence) :
    review check_49f3d306932f_16 e = outcome check_49f3d306932f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_49f3d306932f_16.context = .yes ∧ e.party check_49f3d306932f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49f3d306932f_16.action = .yes ∧ qualification check_49f3d306932f_16 e = .yes :=
  review_iff check_49f3d306932f_16 e
example : tests check_49f3d306932f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第二十二条（节选）　自治州、县（市）人民政府应当将民宿产业发展纳入旅游发展规划，并与国民经济和社会发展规划、国土空间规划等相衔接，严守耕地和永久基本农田、生态保护红线，根据资源环境承载能力编制民宿产业发展规划，落实分区管控要求，明确发展布局，推动民宿产业高质量发展。
适用语境与履行义务
-/
def check_49f3d306932f_22 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将民宿产业发展纳入旅游发展规划，并与国民经济和社会发展规划、国土空间规划等相衔接，严守耕地和永久基本农田、生态保护红线，根据资源环境承载能力编制民宿产业发展规划，落实分区管控要求，明确发展布局，推动民宿产业高质量发展", .duty⟩
theorem rule_49f3d306932f_22 (e : Evidence) :
    review check_49f3d306932f_22 e = outcome check_49f3d306932f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_49f3d306932f_22.context = .yes ∧ e.party check_49f3d306932f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49f3d306932f_22.action = .yes ∧ qualification check_49f3d306932f_22 e = .yes :=
  review_iff check_49f3d306932f_22 e
example : tests check_49f3d306932f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十四条（节选）　自治州、县（市）人民政府应当统筹建设非物质文化遗产收藏、展示、研究和传承等公共文化设施。
适用语境与履行义务
-/
def check_c2540e3171f2_24 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "统筹建设非物质文化遗产收藏、展示、研究和传承等公共文化设施", .duty⟩
theorem rule_c2540e3171f2_24 (e : Evidence) :
    review check_c2540e3171f2_24 e = outcome check_c2540e3171f2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2540e3171f2_24.context = .yes ∧ e.party check_c2540e3171f2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2540e3171f2_24.action = .yes ∧ qualification check_c2540e3171f2_24 e = .yes :=
  review_iff check_c2540e3171f2_24 e
example : tests check_c2540e3171f2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十五条（节选）　自治州、县（市）人民政府应当对合理利用非物质文化遗产资源的单位和个人在规划用地、场所建设、设施配套、宣传推介、产品营销、金融信贷、技术支持、财政扶持等方面予以扶持和帮助，并按国家规定给予税收优惠。
适用语境与履行义务
-/
def check_c2540e3171f2_25 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对合理利用非物质文化遗产资源的单位和个人在规划用地、场所建设、设施配套、宣传推介、产品营销、金融信贷、技术支持、财政扶持等方面予以扶持和帮助，并按国家规定给予税收优惠", .duty⟩
theorem rule_c2540e3171f2_25 (e : Evidence) :
    review check_c2540e3171f2_25 e = outcome check_c2540e3171f2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2540e3171f2_25.context = .yes ∧ e.party check_c2540e3171f2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2540e3171f2_25.action = .yes ∧ qualification check_c2540e3171f2_25 e = .yes :=
  review_iff check_c2540e3171f2_25 e
example : tests check_c2540e3171f2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
