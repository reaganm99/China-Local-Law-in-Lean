import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第三条（节选）　州、县（市）人民政府应当编制农作物种子产业发展规划，推进农作物种子生产基地建设，实施培育、繁殖、推广一体化工程，整合优质农作物种子生产基地资源，形成全产业链发展的生产体系和经营体系。
明示主体的整句履行义务
-/
def check_4bed2e30dbb4_3 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "编制农作物种子产业发展规划，推进农作物种子生产基地建设，实施培育、繁殖、推广一体化工程，整合优质农作物种子生产基地资源，形成全产业链发展的生产体系和经营体系", .duty⟩
theorem rule_4bed2e30dbb4_3 (e : Evidence) :
    review check_4bed2e30dbb4_3 e = outcome check_4bed2e30dbb4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_3.context = .yes ∧ e.party check_4bed2e30dbb4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_3.action = .yes ∧ qualification check_4bed2e30dbb4_3 e = .yes :=
  review_iff check_4bed2e30dbb4_3 e
example : tests check_4bed2e30dbb4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十条（节选）　州、县（市）农业农村主管部门应当建立农作物种子生产企业诚信档案，主要包括企业的基本信息、生产经营状况、服务质量、种子质量、合同履行等内容。
明示主体的整句履行义务
-/
def check_4bed2e30dbb4_10 : Rule :=
  ⟨"州、县（市）农业农村主管部门", "州、县（市）农业农村主管部门", "", "建立农作物种子生产企业诚信档案，主要包括企业的基本信息、生产经营状况、服务质量、种子质量、合同履行等内容", .duty⟩
theorem rule_4bed2e30dbb4_10 (e : Evidence) :
    review check_4bed2e30dbb4_10 e = outcome check_4bed2e30dbb4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_10.context = .yes ∧ e.party check_4bed2e30dbb4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_10.action = .yes ∧ qualification check_4bed2e30dbb4_10 e = .yes :=
  review_iff check_4bed2e30dbb4_10 e
example : tests check_4bed2e30dbb4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十四条（节选）　州、县（市）人民政府应当安排专项资金，加大对农作物种子生产企业发展、科技创新的支持力度。
明示主体的整句履行义务
-/
def check_4bed2e30dbb4_14 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "安排专项资金，加大对农作物种子生产企业发展、科技创新的支持力度", .duty⟩
theorem rule_4bed2e30dbb4_14 (e : Evidence) :
    review check_4bed2e30dbb4_14 e = outcome check_4bed2e30dbb4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_14.context = .yes ∧ e.party check_4bed2e30dbb4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_14.action = .yes ∧ qualification check_4bed2e30dbb4_14 e = .yes :=
  review_iff check_4bed2e30dbb4_14 e
example : tests check_4bed2e30dbb4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十八条（节选）　州、县（市）人民政府及农业农村、科技等部门应当支持高等院校、科研机构、农作物种子生产企业等开展种业科技交流活动，吸引国内外优势企业和创新机构聚集，培养和引进种子产业领域实用人才。
明示主体的整句履行义务
-/
def check_4bed2e30dbb4_18 : Rule :=
  ⟨"州、县（市）人民政府及农业农村、科技等部门", "州、县（市）人民政府及农业农村、科技等部门", "", "支持高等院校、科研机构、农作物种子生产企业等开展种业科技交流活动，吸引国内外优势企业和创新机构聚集，培养和引进种子产业领域实用人才", .duty⟩
theorem rule_4bed2e30dbb4_18 (e : Evidence) :
    review check_4bed2e30dbb4_18 e = outcome check_4bed2e30dbb4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_18.context = .yes ∧ e.party check_4bed2e30dbb4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_18.action = .yes ∧ qualification check_4bed2e30dbb4_18 e = .yes :=
  review_iff check_4bed2e30dbb4_18 e
example : tests check_4bed2e30dbb4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州促进农作物种子产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
原文节选
第十九条（节选）　州、县（市）人民政府应当加强对农作物种子产业发展的组织和协调，建立农业农村、公安、自然资源、生态环境、市场监督管理、交通运输等有关部门的联合执法机制，维护农作物种子生产经营秩序。
明示主体的整句履行义务
-/
def check_4bed2e30dbb4_19 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强对农作物种子产业发展的组织和协调，建立农业农村、公安、自然资源、生态环境、市场监督管理、交通运输等有关部门的联合执法机制，维护农作物种子生产经营秩序", .duty⟩
theorem rule_4bed2e30dbb4_19 (e : Evidence) :
    review check_4bed2e30dbb4_19 e = outcome check_4bed2e30dbb4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bed2e30dbb4_19.context = .yes ∧ e.party check_4bed2e30dbb4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bed2e30dbb4_19.action = .yes ∧ qualification check_4bed2e30dbb4_19 e = .yes :=
  review_iff check_4bed2e30dbb4_19 e
example : tests check_4bed2e30dbb4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十九条（节选）　自治州、县（市）人民政府应当制定和实施旅游发展人才引进优惠政策，设立旅游专家智库，引进和培养旅游领域创新创业型人才及高端旅游策划、经营管理、行政管理、实用技能人才。
明示主体的整句履行义务
-/
def check_a4761baa7bf7_49 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "制定和实施旅游发展人才引进优惠政策，设立旅游专家智库，引进和培养旅游领域创新创业型人才及高端旅游策划、经营管理、行政管理、实用技能人才", .duty⟩
theorem rule_a4761baa7bf7_49 (e : Evidence) :
    review check_a4761baa7bf7_49 e = outcome check_a4761baa7bf7_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4761baa7bf7_49.context = .yes ∧ e.party check_a4761baa7bf7_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4761baa7bf7_49.action = .yes ∧ qualification check_a4761baa7bf7_49 e = .yes :=
  review_iff check_a4761baa7bf7_49 e
example : tests check_a4761baa7bf7_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第十七条（节选）　县（市）民政部门应当会同卫生健康、医疗保障等部门开展老年人能力评估，根据评估结果确定老年人失能等级及其服务需求类型，确定相应的养老服务标准。
明示主体的整句履行义务
-/
def check_9e806c429d3f_17 : Rule :=
  ⟨"县（市）民政部门", "县（市）民政部门", "", "会同卫生健康、医疗保障等部门开展老年人能力评估，根据评估结果确定老年人失能等级及其服务需求类型，确定相应的养老服务标准", .duty⟩
theorem rule_9e806c429d3f_17 (e : Evidence) :
    review check_9e806c429d3f_17 e = outcome check_9e806c429d3f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e806c429d3f_17.context = .yes ∧ e.party check_9e806c429d3f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e806c429d3f_17.action = .yes ∧ qualification check_9e806c429d3f_17 e = .yes :=
  review_iff check_9e806c429d3f_17 e
example : tests check_9e806c429d3f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十二条（节选）　法院、检察院、公安机关、司法行政部门应当健全侵害未成年人一站式办案救助机制，加强未成年人案件办理的专业化队伍建设。
明示主体的整句履行义务
-/
def check_81200a7c2e1b_12 : Rule :=
  ⟨"法院、检察院、公安机关、司法行政部门", "法院、检察院、公安机关、司法行政部门", "", "健全侵害未成年人一站式办案救助机制，加强未成年人案件办理的专业化队伍建设", .duty⟩
theorem rule_81200a7c2e1b_12 (e : Evidence) :
    review check_81200a7c2e1b_12 e = outcome check_81200a7c2e1b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_81200a7c2e1b_12.context = .yes ∧ e.party check_81200a7c2e1b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81200a7c2e1b_12.action = .yes ∧ qualification check_81200a7c2e1b_12 e = .yes :=
  review_iff check_81200a7c2e1b_12 e
example : tests check_81200a7c2e1b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
