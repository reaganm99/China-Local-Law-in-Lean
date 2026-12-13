import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十四条（节选）　根据常务委员会会议的议题及有关单位和人员提出的申请，常务委员会会议可以设立旁听席。
适用语境与选择办理
-/
def check_f49b044c4245_14 : Rule :=
  ⟨"根据常务委员会会议的议题及有关单位和人员提出的申请", "常务委员会会议", "", "设立旁听席", .choice⟩
theorem rule_f49b044c4245_14 (e : Evidence) :
    review check_f49b044c4245_14 e = outcome check_f49b044c4245_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_14.context = .yes ∧ e.party check_f49b044c4245_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_14.action = .yes ∧ qualification check_f49b044c4245_14 e = .yes :=
  review_iff check_f49b044c4245_14 e
example : tests check_f49b044c4245_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十一条（节选）　对列入常务委员会会议议程的议案，提案机关和有关专门委员会、常务委员会有关工作机构应当提供相关资料。
适用语境与履行义务
-/
def check_f49b044c4245_21 : Rule :=
  ⟨"对列入常务委员会会议议程的议案", "提案机关和有关专门委员会、常务委员会有关工作机构", "", "提供相关资料", .duty⟩
theorem rule_f49b044c4245_21 (e : Evidence) :
    review check_f49b044c4245_21 e = outcome check_f49b044c4245_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_21.context = .yes ∧ e.party check_f49b044c4245_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_21.action = .yes ∧ qualification check_f49b044c4245_21 e = .yes :=
  review_iff check_f49b044c4245_21 e
example : tests check_f49b044c4245_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
适用语境与选择办理
-/
def check_f49b044c4245_24 : Rule :=
  ⟨"内容相关联的议案", "内容相关联的议案", "", "合并说明", .choice⟩
theorem rule_f49b044c4245_24 (e : Evidence) :
    review check_f49b044c4245_24 e = outcome check_f49b044c4245_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_24.context = .yes ∧ e.party check_f49b044c4245_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_24.action = .yes ∧ qualification check_f49b044c4245_24 e = .yes :=
  review_iff check_f49b044c4245_24 e
example : tests check_f49b044c4245_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十一条（节选）　拟提请常务委员会会议听取和审议的报告，报告机关应当将报告文本在常务委员会会议举行的二十日前送交常务委员会办事机构。
适用语境与履行义务
-/
def check_f49b044c4245_31 : Rule :=
  ⟨"拟提请常务委员会会议听取和审议的报告", "报告机关", "", "将报告文本在常务委员会会议举行的二十日前送交常务委员会办事机构", .duty⟩
theorem rule_f49b044c4245_31 (e : Evidence) :
    review check_f49b044c4245_31 e = outcome check_f49b044c4245_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_31.context = .yes ∧ e.party check_f49b044c4245_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_31.action = .yes ∧ qualification check_f49b044c4245_31 e = .yes :=
  review_iff check_f49b044c4245_31 e
example : tests check_f49b044c4245_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十六条（节选）　根据专题询问的议题，自治州人民政府及其有关部门和自治州监察委员会、自治州中级人民法院、自治州人民检察院的负责人应当到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_f49b044c4245_36 : Rule :=
  ⟨"根据专题询问的议题", "自治州人民政府及其有关部门和自治州监察委员会、自治州中级人民法院、自治州人民检察院的负责人", "", "到会，听取意见，回答询问", .duty⟩
theorem rule_f49b044c4245_36 (e : Evidence) :
    review check_f49b044c4245_36 e = outcome check_f49b044c4245_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_36.context = .yes ∧ e.party check_f49b044c4245_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_36.action = .yes ∧ qualification check_f49b044c4245_36 e = .yes :=
  review_iff check_f49b044c4245_36 e
example : tests check_f49b044c4245_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十七条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提交开展调研询问情况的报告。
适用语境与选择办理
-/
def check_f49b044c4245_37 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托", "专门委员会", "", "就有关问题开展调研询问，并提交开展调研询问情况的报告", .choice⟩
theorem rule_f49b044c4245_37 (e : Evidence) :
    review check_f49b044c4245_37 e = outcome check_f49b044c4245_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_37.context = .yes ∧ e.party check_f49b044c4245_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_37.action = .yes ∧ qualification check_f49b044c4245_37 e = .yes :=
  review_iff check_f49b044c4245_37 e
example : tests check_f49b044c4245_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十八条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对自治州人民政府及其部门、自治州监察委员会、自治州中级人民法院、自治州人民检察院的质询案。
适用语境与选择办理
-/
def check_f49b044c4245_38 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名", "在常务委员会会议期间，常务委员会组成人员五人以上联名", "", "向常务委员会书面提出对自治州人民政府及其部门、自治州监察委员会、自治州中级人民法院、自治州人民检察院的质询案", .choice⟩
theorem rule_f49b044c4245_38 (e : Evidence) :
    review check_f49b044c4245_38 e = outcome check_f49b044c4245_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_38.context = .yes ∧ e.party check_f49b044c4245_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_38.action = .yes ∧ qualification check_f49b044c4245_38 e = .yes :=
  review_iff check_f49b044c4245_38 e
example : tests check_f49b044c4245_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第二条（节选）　自治州和有关县（市）人民政府应当加强对冷水鱼产业发展工作的领导，将冷水鱼产业发展纳入国民经济和社会发展规划，制定本行政区域冷水鱼产业发展规划，建立健全协调机制，研究解决冷水鱼产业发展中的重大问题。
适用语境与履行义务
-/
def check_474fde3fc94e_2 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "加强对冷水鱼产业发展工作的领导，将冷水鱼产业发展纳入国民经济和社会发展规划，制定本行政区域冷水鱼产业发展规划，建立健全协调机制，研究解决冷水鱼产业发展中的重大问题", .duty⟩
theorem rule_474fde3fc94e_2 (e : Evidence) :
    review check_474fde3fc94e_2 e = outcome check_474fde3fc94e_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_2.context = .yes ∧ e.party check_474fde3fc94e_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_2.action = .yes ∧ qualification check_474fde3fc94e_2 e = .yes :=
  review_iff check_474fde3fc94e_2 e
example : tests check_474fde3fc94e_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第四条（节选）　自治州和有关县（市）人民政府应当因地制宜，根据生态条件、区域资源禀赋和产业基础，优化冷水鱼养殖布局，确立主推品种、重点区域和主导技术，促进冷水鱼产业健康有序发展。
适用语境与履行义务
-/
def check_474fde3fc94e_4 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "因地制宜，根据生态条件、区域资源禀赋和产业基础，优化冷水鱼养殖布局，确立主推品种、重点区域和主导技术，促进冷水鱼产业健康有序发展", .duty⟩
theorem rule_474fde3fc94e_4 (e : Evidence) :
    review check_474fde3fc94e_4 e = outcome check_474fde3fc94e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_4.context = .yes ∧ e.party check_474fde3fc94e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_4.action = .yes ∧ qualification check_474fde3fc94e_4 e = .yes :=
  review_iff check_474fde3fc94e_4 e
example : tests check_474fde3fc94e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第六条（节选）　冷水鱼养殖、加工应当遵守有关食品安全国家标准。
适用语境与履行义务
-/
def check_474fde3fc94e_6 : Rule :=
  ⟨"冷水鱼养殖、加工", "冷水鱼养殖、加工", "", "遵守有关食品安全国家标准", .duty⟩
theorem rule_474fde3fc94e_6 (e : Evidence) :
    review check_474fde3fc94e_6 e = outcome check_474fde3fc94e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_6.context = .yes ∧ e.party check_474fde3fc94e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_6.action = .yes ∧ qualification check_474fde3fc94e_6 e = .yes :=
  review_iff check_474fde3fc94e_6 e
example : tests check_474fde3fc94e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第七条（节选）　冷水鱼衍生品的加工应当符合法律法规和相关技术标准的规定。
适用语境与履行义务
-/
def check_474fde3fc94e_7 : Rule :=
  ⟨"冷水鱼衍生品的加工", "冷水鱼衍生品的加工", "", "符合法律法规和相关技术标准的规定", .duty⟩
theorem rule_474fde3fc94e_7 (e : Evidence) :
    review check_474fde3fc94e_7 e = outcome check_474fde3fc94e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_7.context = .yes ∧ e.party check_474fde3fc94e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_7.action = .yes ∧ qualification check_474fde3fc94e_7 e = .yes :=
  review_iff check_474fde3fc94e_7 e
example : tests check_474fde3fc94e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第八条（节选）　自治州和有关县（市）人民政府农业农村、市场监督管理等部门应当依法建立冷水鱼产品质量安全追溯体系，指导养殖、加工、销售主体（以下统称生产经营主体）按照规定将冷水鱼质量安全相关信息录入国家农产品质量安全追溯管理信息平台，实现全产业链信息可追溯。
适用语境与履行义务
-/
def check_474fde3fc94e_8 : Rule :=
  ⟨"自治州和有关县（市）人民政府农业农村、市场监督管理等部门", "自治州和有关县（市）人民政府农业农村、市场监督管理等部门", "", "依法建立冷水鱼产品质量安全追溯体系，指导养殖、加工、销售主体（以下统称生产经营主体）按照规定将冷水鱼质量安全相关信息录入国家农产品质量安全追溯管理信息平台，实现全产业链信息可追溯", .duty⟩
theorem rule_474fde3fc94e_8 (e : Evidence) :
    review check_474fde3fc94e_8 e = outcome check_474fde3fc94e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_8.context = .yes ∧ e.party check_474fde3fc94e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_8.action = .yes ∧ qualification check_474fde3fc94e_8 e = .yes :=
  review_iff check_474fde3fc94e_8 e
example : tests check_474fde3fc94e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第十一条（节选）　自治州和有关县（市）人民政府及其有关部门可以举办或者支持举办冷水鱼产品展示展销活动，组织冷水鱼生产经营主体参加国内外展销会、交易会、博览会，为其开拓国内外市场、开展市场营销提供政策咨询和信息服务。
适用语境与选择办理
-/
def check_474fde3fc94e_11 : Rule :=
  ⟨"自治州和有关县（市）人民政府及其有关部门", "自治州和有关县（市）人民政府及其有关部门", "", "举办或者支持举办冷水鱼产品展示展销活动，组织冷水鱼生产经营主体参加国内外展销会、交易会、博览会，为其开拓国内外市场、开展市场营销提供政策咨询和信息服务", .choice⟩
theorem rule_474fde3fc94e_11 (e : Evidence) :
    review check_474fde3fc94e_11 e = outcome check_474fde3fc94e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_11.context = .yes ∧ e.party check_474fde3fc94e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_11.action = .yes ∧ qualification check_474fde3fc94e_11 e = .yes :=
  review_iff check_474fde3fc94e_11 e
example : tests check_474fde3fc94e_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第四条（节选）　博河流域生态环境保护应当坚持生态优先、保护为主，科学规划、自然恢复，公众参与、损害担责的原则，建立党委领导、政府统筹、部门主管、社会公众共同参与的环境治理机制，实行兵地一体、统一管理。
适用语境与履行义务
-/
def check_eb6ce32262eb_4 : Rule :=
  ⟨"博河流域生态环境保护", "博河流域生态环境保护", "", "坚持生态优先、保护为主，科学规划、自然恢复，公众参与、损害担责的原则，建立党委领导、政府统筹、部门主管、社会公众共同参与的环境治理机制，实行兵地一体、统一管理", .duty⟩
theorem rule_eb6ce32262eb_4 (e : Evidence) :
    review check_eb6ce32262eb_4 e = outcome check_eb6ce32262eb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb6ce32262eb_4.context = .yes ∧ e.party check_eb6ce32262eb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb6ce32262eb_4.action = .yes ∧ qualification check_eb6ce32262eb_4 e = .yes :=
  review_iff check_eb6ce32262eb_4 e
example : tests check_eb6ce32262eb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十四条（节选）　在博河流域内从事保护、开发、利用和管理等活动，应当服从博河流域生态环境保护总体规划的要求。
适用语境与履行义务
-/
def check_eb6ce32262eb_14 : Rule :=
  ⟨"在博河流域内从事保护、开发、利用和管理等活动", "在博河流域内从事保护、开发、利用和管理等活动", "", "服从博河流域生态环境保护总体规划的要求", .duty⟩
theorem rule_eb6ce32262eb_14 (e : Evidence) :
    review check_eb6ce32262eb_14 e = outcome check_eb6ce32262eb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb6ce32262eb_14.context = .yes ∧ e.party check_eb6ce32262eb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb6ce32262eb_14.action = .yes ∧ qualification check_eb6ce32262eb_14 e = .yes :=
  review_iff check_eb6ce32262eb_14 e
example : tests check_eb6ce32262eb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十六条（节选）　收到报告的人民政府应当采取措施，组织治理，并向社会公布治理情况。
适用语境与履行义务
-/
def check_eb6ce32262eb_26 : Rule :=
  ⟨"收到报告的人民政府", "收到报告的人民政府", "", "采取措施，组织治理，并向社会公布治理情况", .duty⟩
theorem rule_eb6ce32262eb_26 (e : Evidence) :
    review check_eb6ce32262eb_26 e = outcome check_eb6ce32262eb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb6ce32262eb_26.context = .yes ∧ e.party check_eb6ce32262eb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb6ce32262eb_26.action = .yes ∧ qualification check_eb6ce32262eb_26 e = .yes :=
  review_iff check_eb6ce32262eb_26 e
example : tests check_eb6ce32262eb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十四条（节选）　水资源开发利用应当符合水资源规划和水污染防治规划，服从防洪总体安排，正确处理上下游、左右岸、干支流之间的关系，统筹兼顾供水、灌溉、治涝、发电、渔业和水土保持等各方需要，充分发挥水资源的综合效益。
适用语境与履行义务
-/
def check_eb6ce32262eb_34 : Rule :=
  ⟨"水资源开发利用", "水资源开发利用", "", "符合水资源规划和水污染防治规划，服从防洪总体安排，正确处理上下游、左右岸、干支流之间的关系，统筹兼顾供水、灌溉、治涝、发电、渔业和水土保持等各方需要，充分发挥水资源的综合效益", .duty⟩
theorem rule_eb6ce32262eb_34 (e : Evidence) :
    review check_eb6ce32262eb_34 e = outcome check_eb6ce32262eb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb6ce32262eb_34.context = .yes ∧ e.party check_eb6ce32262eb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb6ce32262eb_34.action = .yes ∧ qualification check_eb6ce32262eb_34 e = .yes :=
  review_iff check_eb6ce32262eb_34 e
example : tests check_eb6ce32262eb_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第七条（节选）　康养旅游经营者和旅游者应当遵守文明康养旅游公约，共同维护康养旅游秩序，保护康养旅游资源。
适用语境与履行义务
-/
def check_326fc78b2464_7 : Rule :=
  ⟨"康养旅游经营者和旅游者", "康养旅游经营者和旅游者", "", "遵守文明康养旅游公约，共同维护康养旅游秩序，保护康养旅游资源", .duty⟩
theorem rule_326fc78b2464_7 (e : Evidence) :
    review check_326fc78b2464_7 e = outcome check_326fc78b2464_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_7.context = .yes ∧ e.party check_326fc78b2464_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_7.action = .yes ∧ qualification check_326fc78b2464_7 e = .yes :=
  review_iff check_326fc78b2464_7 e
example : tests check_326fc78b2464_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十四条（节选）　自治州、县（市）人民政府应当通过政策扶持、宣传推广、协调指导等措施，依托优质生态资源和特色村镇，促进乡村康养旅游项目建设，开发户外拓展、山地运动、森林康养、温泉度假、民俗体验、农耕体验、生态教育等乡村康养旅游产品，推动乡村康养旅游规范化、特色化、品质化发展。
适用语境与履行义务
-/
def check_326fc78b2464_14 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "通过政策扶持、宣传推广、协调指导等措施，依托优质生态资源和特色村镇，促进乡村康养旅游项目建设，开发户外拓展、山地运动、森林康养、温泉度假、民俗体验、农耕体验、生态教育等乡村康养旅游产品，推动乡村康养旅游规范化、特色化、品质化发展", .duty⟩
theorem rule_326fc78b2464_14 (e : Evidence) :
    review check_326fc78b2464_14 e = outcome check_326fc78b2464_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_14.context = .yes ∧ e.party check_326fc78b2464_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_14.action = .yes ∧ qualification check_326fc78b2464_14 e = .yes :=
  review_iff check_326fc78b2464_14 e
example : tests check_326fc78b2464_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十七条（节选）　自治州、县（市）人民政府应当挖掘地域和历史文化，打造城市文化品牌，鼓励具备历史传承、地域特色、民族风情的乡村建设民俗博物馆，丰富康养旅游文化内涵。
适用语境与履行义务
-/
def check_326fc78b2464_17 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "挖掘地域和历史文化，打造城市文化品牌，鼓励具备历史传承、地域特色、民族风情的乡村建设民俗博物馆，丰富康养旅游文化内涵", .duty⟩
theorem rule_326fc78b2464_17 (e : Evidence) :
    review check_326fc78b2464_17 e = outcome check_326fc78b2464_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_17.context = .yes ∧ e.party check_326fc78b2464_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_17.action = .yes ∧ qualification check_326fc78b2464_17 e = .yes :=
  review_iff check_326fc78b2464_17 e
example : tests check_326fc78b2464_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当在土地利用年度计划中统筹安排康养旅游发展用地，保障重大、重点康养旅游项目，康养旅游基础设施和公共服务设施用地。
适用语境与履行义务
-/
def check_326fc78b2464_21 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "在土地利用年度计划中统筹安排康养旅游发展用地，保障重大、重点康养旅游项目，康养旅游基础设施和公共服务设施用地", .duty⟩
theorem rule_326fc78b2464_21 (e : Evidence) :
    review check_326fc78b2464_21 e = outcome check_326fc78b2464_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_21.context = .yes ∧ e.party check_326fc78b2464_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_21.action = .yes ∧ qualification check_326fc78b2464_21 e = .yes :=
  review_iff check_326fc78b2464_21 e
example : tests check_326fc78b2464_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十五条（节选）　自治州、县（市）人民政府文体广旅主管部门应当组织有关单位利用专业会议、体育赛事、文艺演出、商贸会展等活动以及新媒体、新平台，开展康养旅游推介，宣传、推广康养旅游形象。
适用语境与履行义务
-/
def check_326fc78b2464_25 : Rule :=
  ⟨"自治州、县（市）人民政府文体广旅主管部门", "自治州、县（市）人民政府文体广旅主管部门", "", "组织有关单位利用专业会议、体育赛事、文艺演出、商贸会展等活动以及新媒体、新平台，开展康养旅游推介，宣传、推广康养旅游形象", .duty⟩
theorem rule_326fc78b2464_25 (e : Evidence) :
    review check_326fc78b2464_25 e = outcome check_326fc78b2464_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_25.context = .yes ∧ e.party check_326fc78b2464_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_25.action = .yes ∧ qualification check_326fc78b2464_25 e = .yes :=
  review_iff check_326fc78b2464_25 e
example : tests check_326fc78b2464_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第六条（节选）　自治州和有关县（市）人民政府应当推进精河枸杞产业标准化建设，会同标准化行政有关部门依法完善种植、加工、贮存、运输、销售等全产业链技术规程，指导精河枸杞生产经营主体按照标准开展生产经营，提高产业整体质量。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_6 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "推进精河枸杞产业标准化建设，会同标准化行政有关部门依法完善种植、加工、贮存、运输、销售等全产业链技术规程，指导精河枸杞生产经营主体按照标准开展生产经营，提高产业整体质量", .duty⟩
theorem rule_f9c3cbbd5bd4_6 (e : Evidence) :
    review check_f9c3cbbd5bd4_6 e = outcome check_f9c3cbbd5bd4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_6.context = .yes ∧ e.party check_f9c3cbbd5bd4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_6.action = .yes ∧ qualification check_f9c3cbbd5bd4_6 e = .yes :=
  review_iff check_f9c3cbbd5bd4_6 e
example : tests check_f9c3cbbd5bd4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十二条（节选）　自治州和有关县（市）人民政府应当支持精河枸杞专业市场、贸易集散中心、电子交易平台等机构和场所的建设、运营，引导完善仓储、物流、质量监测和信息管理等配套服务体系。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_12 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "支持精河枸杞专业市场、贸易集散中心、电子交易平台等机构和场所的建设、运营，引导完善仓储、物流、质量监测和信息管理等配套服务体系", .duty⟩
theorem rule_f9c3cbbd5bd4_12 (e : Evidence) :
    review check_f9c3cbbd5bd4_12 e = outcome check_f9c3cbbd5bd4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_12.context = .yes ∧ e.party check_f9c3cbbd5bd4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_12.action = .yes ∧ qualification check_f9c3cbbd5bd4_12 e = .yes :=
  review_iff check_f9c3cbbd5bd4_12 e
example : tests check_f9c3cbbd5bd4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十三条（节选）　自治州和有关县（市）人民政府及其有关部门可以举办或者支持举办精河枸杞产品展示展销活动，组织精河枸杞生产经营主体参加国内外展销会、交易会、博览会，为其开拓国内外市场、开展市场营销提供政策咨询和信息服务。
适用语境与选择办理
-/
def check_f9c3cbbd5bd4_13 : Rule :=
  ⟨"自治州和有关县（市）人民政府及其有关部门", "自治州和有关县（市）人民政府及其有关部门", "", "举办或者支持举办精河枸杞产品展示展销活动，组织精河枸杞生产经营主体参加国内外展销会、交易会、博览会，为其开拓国内外市场、开展市场营销提供政策咨询和信息服务", .choice⟩
theorem rule_f9c3cbbd5bd4_13 (e : Evidence) :
    review check_f9c3cbbd5bd4_13 e = outcome check_f9c3cbbd5bd4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_13.context = .yes ∧ e.party check_f9c3cbbd5bd4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_13.action = .yes ∧ qualification check_f9c3cbbd5bd4_13 e = .yes :=
  review_iff check_f9c3cbbd5bd4_13 e
example : tests check_f9c3cbbd5bd4_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第十五条（节选）　自治州和有关县（市）人民政府应当建立和完善精河枸杞产业发展风险防范机制，加强风险评估、预测和风险提示，采取措施帮助精河枸杞生产经营主体抵御因自然灾害、市场波动等原因造成的产业发展风险。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_15 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "建立和完善精河枸杞产业发展风险防范机制，加强风险评估、预测和风险提示，采取措施帮助精河枸杞生产经营主体抵御因自然灾害、市场波动等原因造成的产业发展风险", .duty⟩
theorem rule_f9c3cbbd5bd4_15 (e : Evidence) :
    review check_f9c3cbbd5bd4_15 e = outcome check_f9c3cbbd5bd4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_15.context = .yes ∧ e.party check_f9c3cbbd5bd4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_15.action = .yes ∧ qualification check_f9c3cbbd5bd4_15 e = .yes :=
  review_iff check_f9c3cbbd5bd4_15 e
example : tests check_f9c3cbbd5bd4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十一条（节选）　自治州和精河县人民政府应当加强产地保护，保持精河枸杞种植规模。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_21 : Rule :=
  ⟨"自治州和精河县人民政府", "自治州和精河县人民政府", "", "加强产地保护，保持精河枸杞种植规模", .duty⟩
theorem rule_f9c3cbbd5bd4_21 (e : Evidence) :
    review check_f9c3cbbd5bd4_21 e = outcome check_f9c3cbbd5bd4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_21.context = .yes ∧ e.party check_f9c3cbbd5bd4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_21.action = .yes ∧ qualification check_f9c3cbbd5bd4_21 e = .yes :=
  review_iff check_f9c3cbbd5bd4_21 e
example : tests check_f9c3cbbd5bd4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十五条（节选）　种植管理台账保存期限不得少于二年。
适用语境与禁止行为
-/
def check_f9c3cbbd5bd4_25 : Rule :=
  ⟨"种植管理台账保存期限", "种植管理台账保存期限", "", "少于二年", .ban⟩
theorem rule_f9c3cbbd5bd4_25 (e : Evidence) :
    review check_f9c3cbbd5bd4_25 e = outcome check_f9c3cbbd5bd4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_25.context = .yes ∧ e.party check_f9c3cbbd5bd4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_25.action = .yes ∧ qualification check_f9c3cbbd5bd4_25 e = .yes :=
  review_iff check_f9c3cbbd5bd4_25 e
example : tests check_f9c3cbbd5bd4_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十七条（节选）　自治州和有关县（市）人民政府应当采取措施推进精河枸杞产地加工和副产品综合利用，培育壮大优势特色产业集群，延伸产业链，做强做优做大精河枸杞加工业。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_27 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "采取措施推进精河枸杞产地加工和副产品综合利用，培育壮大优势特色产业集群，延伸产业链，做强做优做大精河枸杞加工业", .duty⟩
theorem rule_f9c3cbbd5bd4_27 (e : Evidence) :
    review check_f9c3cbbd5bd4_27 e = outcome check_f9c3cbbd5bd4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_27.context = .yes ∧ e.party check_f9c3cbbd5bd4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_27.action = .yes ∧ qualification check_f9c3cbbd5bd4_27 e = .yes :=
  review_iff check_f9c3cbbd5bd4_27 e
example : tests check_f9c3cbbd5bd4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十八条（节选）　自治州和有关县（市）人民政府应当强化精河枸杞品牌建设，对获得地理标志专用标志使用权、有机产品、绿色食品等食品农产品认证的精河枸杞生产经营主体，给予补助或者奖励。
适用语境与履行义务
-/
def check_f9c3cbbd5bd4_38 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "强化精河枸杞品牌建设，对获得地理标志专用标志使用权、有机产品、绿色食品等食品农产品认证的精河枸杞生产经营主体，给予补助或者奖励", .duty⟩
theorem rule_f9c3cbbd5bd4_38 (e : Evidence) :
    review check_f9c3cbbd5bd4_38 e = outcome check_f9c3cbbd5bd4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_38.context = .yes ∧ e.party check_f9c3cbbd5bd4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_38.action = .yes ∧ qualification check_f9c3cbbd5bd4_38 e = .yes :=
  review_iff check_f9c3cbbd5bd4_38 e
example : tests check_f9c3cbbd5bd4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第六条（节选）　州人民政府应当将赛里木湖生态环境保护纳入国民经济和社会发展规划，逐步加大对赛里木湖生态环境保护经费的投入。
适用语境与履行义务
-/
def check_3f5eb158991d_6 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "将赛里木湖生态环境保护纳入国民经济和社会发展规划，逐步加大对赛里木湖生态环境保护经费的投入", .duty⟩
theorem rule_3f5eb158991d_6 (e : Evidence) :
    review check_3f5eb158991d_6 e = outcome check_3f5eb158991d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f5eb158991d_6.context = .yes ∧ e.party check_3f5eb158991d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f5eb158991d_6.action = .yes ∧ qualification check_3f5eb158991d_6 e = .yes :=
  review_iff check_3f5eb158991d_6 e
example : tests check_3f5eb158991d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第九条（节选）　任何单位和个人都有保护资源的权利和义务，对破坏赛里木湖自然资源和自然环境的行为，有权进行检举和控告。
适用语境与行使权利
-/
def check_3f5eb158991d_9 : Rule :=
  ⟨"任何单位和个人都有保护资源的权利和义务，对破坏赛里木湖自然资源和自然环境的行为", "任何单位和个人都有保护资源的权利和义务，对破坏赛里木湖自然资源和自然环境的行为", "", "进行检举和控告", .right⟩
theorem rule_3f5eb158991d_9 (e : Evidence) :
    review check_3f5eb158991d_9 e = outcome check_3f5eb158991d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f5eb158991d_9.context = .yes ∧ e.party check_3f5eb158991d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f5eb158991d_9.action = .yes ∧ qualification check_3f5eb158991d_9 e = .yes :=
  review_iff check_3f5eb158991d_9 e
example : tests check_3f5eb158991d_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十四条（节选）　赛里木湖二级保护区范围内，可以适度进行放牧，建设与景区相适应的人文景观。
适用语境与选择办理
-/
def check_3f5eb158991d_14 : Rule :=
  ⟨"赛里木湖二级保护区范围内", "赛里木湖二级保护区范围内", "", "适度进行放牧，建设与景区相适应的人文景观", .choice⟩
theorem rule_3f5eb158991d_14 (e : Evidence) :
    review check_3f5eb158991d_14 e = outcome check_3f5eb158991d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f5eb158991d_14.context = .yes ∧ e.party check_3f5eb158991d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f5eb158991d_14.action = .yes ∧ qualification check_3f5eb158991d_14 e = .yes :=
  review_iff check_3f5eb158991d_14 e
example : tests check_3f5eb158991d_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十条（节选）　博乐市人民政府健全社会参与机制，调动社会资本、社会力量参与古城遗址保护的积极性，鼓励公民、法人和其他组织通过出资、捐赠、技术支持、志愿服务、公益宣传教育等方式，依法参与古城遗址保护和利用，文物行政部门应当提供必要的指导和支持。
适用语境与履行义务
-/
def check_3c7bcf4807aa_10 : Rule :=
  ⟨"博乐市人民政府健全社会参与机制，调动社会资本、社会力量参与古城遗址保护的积极性，鼓励公民、法人和其他组织通过出资、捐赠、技术支持、志愿服务、公益宣传教育等方式，依法参与古城遗址保护和利用", "文物行政部门", "", "提供必要的指导和支持", .duty⟩
theorem rule_3c7bcf4807aa_10 (e : Evidence) :
    review check_3c7bcf4807aa_10 e = outcome check_3c7bcf4807aa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c7bcf4807aa_10.context = .yes ∧ e.party check_3c7bcf4807aa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c7bcf4807aa_10.action = .yes ∧ qualification check_3c7bcf4807aa_10 e = .yes :=
  review_iff check_3c7bcf4807aa_10 e
example : tests check_3c7bcf4807aa_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十七条（节选）　在古城遗址建设控制地带内新建、改建、扩建建筑物或者构筑物，其形式、高度、体量、色调等应当与古城遗址的历史风貌、自然环境相协调，表现和展示中华文化符号和中华民族形象。
适用语境与履行义务
-/
def check_3c7bcf4807aa_17 : Rule :=
  ⟨"在古城遗址建设控制地带内新建、改建、扩建建筑物或者构筑物", "其形式、高度、体量、色调等", "", "与古城遗址的历史风貌、自然环境相协调，表现和展示中华文化符号和中华民族形象", .duty⟩
theorem rule_3c7bcf4807aa_17 (e : Evidence) :
    review check_3c7bcf4807aa_17 e = outcome check_3c7bcf4807aa_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c7bcf4807aa_17.context = .yes ∧ e.party check_3c7bcf4807aa_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c7bcf4807aa_17.action = .yes ∧ qualification check_3c7bcf4807aa_17 e = .yes :=
  review_iff check_3c7bcf4807aa_17 e
example : tests check_3c7bcf4807aa_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十一条（节选）　自治州、博乐市人民政府及其有关部门应当系统开展古城遗址研究，加强对古城遗址价值的挖掘阐释，发挥古城遗址在推动各民族交往交流交融、传承中华优秀传统文化、铸牢中华民族共同体意识中的作用，助力文化润疆、文旅兴州。
适用语境与履行义务
-/
def check_3c7bcf4807aa_21 : Rule :=
  ⟨"自治州、博乐市人民政府及其有关部门", "自治州、博乐市人民政府及其有关部门", "", "系统开展古城遗址研究，加强对古城遗址价值的挖掘阐释，发挥古城遗址在推动各民族交往交流交融、传承中华优秀传统文化、铸牢中华民族共同体意识中的作用，助力文化润疆、文旅兴州", .duty⟩
theorem rule_3c7bcf4807aa_21 (e : Evidence) :
    review check_3c7bcf4807aa_21 e = outcome check_3c7bcf4807aa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c7bcf4807aa_21.context = .yes ∧ e.party check_3c7bcf4807aa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c7bcf4807aa_21.action = .yes ∧ qualification check_3c7bcf4807aa_21 e = .yes :=
  review_iff check_3c7bcf4807aa_21 e
example : tests check_3c7bcf4807aa_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第七条（节选）　管委会可以按照规定，根据综保区发展水平和工作实际动态调整薪酬总额。
适用语境与选择办理
-/
def check_f42c88df1007_7 : Rule :=
  ⟨"管委会", "管委会", "", "按照规定，根据综保区发展水平和工作实际动态调整薪酬总额", .choice⟩
theorem rule_f42c88df1007_7 (e : Evidence) :
    review check_f42c88df1007_7 e = outcome check_f42c88df1007_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_7.context = .yes ∧ e.party check_f42c88df1007_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_7.action = .yes ∧ qualification check_f42c88df1007_7 e = .yes :=
  review_iff check_f42c88df1007_7 e
example : tests check_f42c88df1007_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十二条（节选）　管委会应当围绕打造国际商贸物流枢纽，重点发展商贸、跨境物流、保税贸易、保税物流、保税仓储、保税加工等业务，突出进口金属矿产品贸易和加工、进口农副产品精深加工、装备制造及服装纺织等产业，建立产业协作发展机制，创新合作模式，推动产业布局统筹协调和产业链集群化，助推“博阿精”区域经济一体化协同联动发展，形成共生互补的产业生态体系，培育壮大综保区产业集群。
适用语境与履行义务
-/
def check_f42c88df1007_12 : Rule :=
  ⟨"管委会", "管委会", "", "围绕打造国际商贸物流枢纽，重点发展商贸、跨境物流、保税贸易、保税物流、保税仓储、保税加工等业务，突出进口金属矿产品贸易和加工、进口农副产品精深加工、装备制造及服装纺织等产业，建立产业协作发展机制，创新合作模式，推动产业布局统筹协调和产业链集群化，助推“博阿精”区域经济一体化协同联动发展，形成共生互补的产业生态体系，培育壮大综保区产业集群", .duty⟩
theorem rule_f42c88df1007_12 (e : Evidence) :
    review check_f42c88df1007_12 e = outcome check_f42c88df1007_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_12.context = .yes ∧ e.party check_f42c88df1007_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_12.action = .yes ∧ qualification check_f42c88df1007_12 e = .yes :=
  review_iff check_f42c88df1007_12 e
example : tests check_f42c88df1007_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十三条（节选）　自治州、阿拉山口市人民政府及其有关部门应当支持综保区发展“飞地经济”，打造“飞地园区”，鼓励援疆省份或者其他省份在保税区内建设单独管理或者共同管理的园区，实行成本分担和利益共享。
适用语境与履行义务
-/
def check_f42c88df1007_13 : Rule :=
  ⟨"自治州、阿拉山口市人民政府及其有关部门", "自治州、阿拉山口市人民政府及其有关部门", "", "支持综保区发展“飞地经济”，打造“飞地园区”，鼓励援疆省份或者其他省份在保税区内建设单独管理或者共同管理的园区，实行成本分担和利益共享", .duty⟩
theorem rule_f42c88df1007_13 (e : Evidence) :
    review check_f42c88df1007_13 e = outcome check_f42c88df1007_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_13.context = .yes ∧ e.party check_f42c88df1007_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_13.action = .yes ∧ qualification check_f42c88df1007_13 e = .yes :=
  review_iff check_f42c88df1007_13 e
example : tests check_f42c88df1007_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十四条（节选）　自治州、阿拉山口市人民政府及其有关部门应当支持综保区内企业开展跨境电商进出口业务以及线上商城、直播带货、集货分拨、物流寄送、支付结算等配套业务，完善跨境电商服务和监管体系，培育跨境电商新业态新模式。
适用语境与履行义务
-/
def check_f42c88df1007_14 : Rule :=
  ⟨"自治州、阿拉山口市人民政府及其有关部门", "自治州、阿拉山口市人民政府及其有关部门", "", "支持综保区内企业开展跨境电商进出口业务以及线上商城、直播带货、集货分拨、物流寄送、支付结算等配套业务，完善跨境电商服务和监管体系，培育跨境电商新业态新模式", .duty⟩
theorem rule_f42c88df1007_14 (e : Evidence) :
    review check_f42c88df1007_14 e = outcome check_f42c88df1007_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_14.context = .yes ∧ e.party check_f42c88df1007_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_14.action = .yes ∧ qualification check_f42c88df1007_14 e = .yes :=
  review_iff check_f42c88df1007_14 e
example : tests check_f42c88df1007_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十六条（节选）　自治州、阿拉山口市人民政府及其有关部门应当支持综保区拓展保税租赁、保税维修和保税研发等功能业态。
适用语境与履行义务
-/
def check_f42c88df1007_16 : Rule :=
  ⟨"自治州、阿拉山口市人民政府及其有关部门", "自治州、阿拉山口市人民政府及其有关部门", "", "支持综保区拓展保税租赁、保税维修和保税研发等功能业态", .duty⟩
theorem rule_f42c88df1007_16 (e : Evidence) :
    review check_f42c88df1007_16 e = outcome check_f42c88df1007_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_16.context = .yes ∧ e.party check_f42c88df1007_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_16.action = .yes ∧ qualification check_f42c88df1007_16 e = .yes :=
  review_iff check_f42c88df1007_16 e
example : tests check_f42c88df1007_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十九条（节选）　自治州人民政府、管委会应当统筹政务信息系统和服务资源，统一服务标准，优化服务流程，为综保区市场主体提供一个窗口受理、一站式服务、一网通办的政务服务。
适用语境与履行义务
-/
def check_f42c88df1007_19 : Rule :=
  ⟨"自治州人民政府、管委会", "自治州人民政府、管委会", "", "统筹政务信息系统和服务资源，统一服务标准，优化服务流程，为综保区市场主体提供一个窗口受理、一站式服务、一网通办的政务服务", .duty⟩
theorem rule_f42c88df1007_19 (e : Evidence) :
    review check_f42c88df1007_19 e = outcome check_f42c88df1007_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_19.context = .yes ∧ e.party check_f42c88df1007_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_19.action = .yes ∧ qualification check_f42c88df1007_19 e = .yes :=
  review_iff check_f42c88df1007_19 e
example : tests check_f42c88df1007_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十四条（节选）　管委会应当加强与海关、出入境边防检查、金融、税务、民航、国际道路运输、邮政管理等中央驻博单位的沟通协调，为相关单位履职提供便利和协助，争取国家和自治区在综保区开展改革试点。
适用语境与履行义务
-/
def check_f42c88df1007_24 : Rule :=
  ⟨"管委会", "管委会", "", "加强与海关、出入境边防检查、金融、税务、民航、国际道路运输、邮政管理等中央驻博单位的沟通协调，为相关单位履职提供便利和协助，争取国家和自治区在综保区开展改革试点", .duty⟩
theorem rule_f42c88df1007_24 (e : Evidence) :
    review check_f42c88df1007_24 e = outcome check_f42c88df1007_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_24.context = .yes ∧ e.party check_f42c88df1007_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_24.action = .yes ∧ qualification check_f42c88df1007_24 e = .yes :=
  review_iff check_f42c88df1007_24 e
example : tests check_f42c88df1007_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十九条（节选）　自治州、阿拉山口市人民政府应当定期向本级人民代表大会常务委员会报告综保区改革发展情况，接受本级人民代表大会及其常务委员会的监督。
适用语境与履行义务
-/
def check_f42c88df1007_29 : Rule :=
  ⟨"自治州、阿拉山口市人民政府", "自治州、阿拉山口市人民政府", "", "定期向本级人民代表大会常务委员会报告综保区改革发展情况，接受本级人民代表大会及其常务委员会的监督", .duty⟩
theorem rule_f42c88df1007_29 (e : Evidence) :
    review check_f42c88df1007_29 e = outcome check_f42c88df1007_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_29.context = .yes ∧ e.party check_f42c88df1007_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_29.action = .yes ∧ qualification check_f42c88df1007_29 e = .yes :=
  review_iff check_f42c88df1007_29 e
example : tests check_f42c88df1007_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
