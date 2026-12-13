import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第七条（节选）　三江并流遗产地范围内的土地、矿藏、地质遗迹、森林、草原、河流、湖泊、湿地、野生动植物、种质资源、文物古迹、民俗民居、旅游资源、自然保护区、风景名胜区等，由有关行政主管部门依照相关的法律、法规进行管理，涉及保护、利用的重大事项，有关行政主管部门应当征求省人民政府三江并流管理机构的意见。
同一主体整组行为的履行义务
-/
def check_66a9e790836c_7 : Rule :=
  ⟨"三江并流遗产地范围内的土地、矿藏、地质遗迹、森林、草原、河流、湖泊、湿地、野生动植物、种质资源、文物古迹、民俗民居、旅游资源、自然保护区、风景名胜区等，由有关行政主管部门依照相关的法律、法规进行管理，涉及保护、利用的重大事项", "有关行政主管部门", "", "征求省人民政府三江并流管理机构的意见", .duty⟩
theorem rule_66a9e790836c_7 (e : Evidence) :
    review check_66a9e790836c_7 e = outcome check_66a9e790836c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_66a9e790836c_7.context = .yes ∧ e.party check_66a9e790836c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66a9e790836c_7.action = .yes ∧ qualification check_66a9e790836c_7 e = .yes :=
  review_iff check_66a9e790836c_7 e
example : tests check_66a9e790836c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第四十二条（节选）　乡镇人民政府应当整合有关资源、资金、队伍，最大限度减少自然灾害损失，确保受灾人员及时得到救援救治。
同一主体整组行为的履行义务
-/
def check_c42008274b45_42 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府", "", "整合有关资源、资金、队伍，最大限度减少自然灾害损失，确保受灾人员及时得到救援救治", .duty⟩
theorem rule_c42008274b45_42 (e : Evidence) :
    review check_c42008274b45_42 e = outcome check_c42008274b45_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c42008274b45_42.context = .yes ∧ e.party check_c42008274b45_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c42008274b45_42.action = .yes ∧ qualification check_c42008274b45_42 e = .yes :=
  review_iff check_c42008274b45_42 e
example : tests check_c42008274b45_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第四条（节选）　在本省行政区域内上道路行驶的专门从事运输和既从事农田作业又从事运输的拖拉机的安全技术检验、驾驶员考核、核发全国统一的道路行驶牌证等项工作，由公安机关按照省人民政府的规定，委托农机管理部门负责，公安机关有权进行监督、检查。
同一主体整组行为的行使权利
-/
def check_20cb3e65ad13_4 : Rule :=
  ⟨"在本省行政区域内上道路行驶的专门从事运输和既从事农田作业又从事运输的拖拉机的安全技术检验、驾驶员考核、核发全国统一的道路行驶牌证等项工作，由公安机关按照省人民政府的规定，委托农机管理部门负责", "公安机关", "", "进行监督、检查", .right⟩
theorem rule_20cb3e65ad13_4 (e : Evidence) :
    review check_20cb3e65ad13_4 e = outcome check_20cb3e65ad13_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_20cb3e65ad13_4.context = .yes ∧ e.party check_20cb3e65ad13_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20cb3e65ad13_4.action = .yes ∧ qualification check_20cb3e65ad13_4 e = .yes :=
  review_iff check_20cb3e65ad13_4 e
example : tests check_20cb3e65ad13_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十六条（节选）　驻在乡级行政区域内的中央、省、州（市）所属单位的职工，可以不参加乡级人大代表的选举，只参加县级人大代表的选举。
同一主体整组行为的选择办理
-/
def check_dbd3652ddcc7_26 : Rule :=
  ⟨"本条适用范围与共同条件", "驻在乡级行政区域内的中央、省、州（市）所属单位的职工", "", "不参加乡级人大代表的选举，只参加县级人大代表的选举", .choice⟩
theorem rule_dbd3652ddcc7_26 (e : Evidence) :
    review check_dbd3652ddcc7_26 e = outcome check_dbd3652ddcc7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbd3652ddcc7_26.context = .yes ∧ e.party check_dbd3652ddcc7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbd3652ddcc7_26.action = .yes ∧ qualification check_dbd3652ddcc7_26 e = .yes :=
  review_iff check_dbd3652ddcc7_26 e
example : tests check_dbd3652ddcc7_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十二条（节选）　卫生健康、生态环境、环境卫生、交通运输等主管部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_88f520676101_62 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、环境卫生、交通运输等主管部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_88f520676101_62 (e : Evidence) :
    review check_88f520676101_62 e = outcome check_88f520676101_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_88f520676101_62.context = .yes ∧ e.party check_88f520676101_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88f520676101_62.action = .yes ∧ qualification check_88f520676101_62 e = .yes :=
  review_iff check_88f520676101_62 e
example : tests check_88f520676101_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第九条（节选）　各级人民政府和有关部门应当对举报人予以保护，对举报有功人员以及在禁毒工作中有突出贡献的单位和个人，按照有关规定给予表彰和奖励。
同一主体整组行为的履行义务
-/
def check_0b7bf317dc4a_9 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和有关部门", "", "对举报人予以保护，对举报有功人员以及在禁毒工作中有突出贡献的单位和个人，按照有关规定给予表彰和奖励", .duty⟩
theorem rule_0b7bf317dc4a_9 (e : Evidence) :
    review check_0b7bf317dc4a_9 e = outcome check_0b7bf317dc4a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_9.context = .yes ∧ e.party check_0b7bf317dc4a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_9.action = .yes ∧ qualification check_0b7bf317dc4a_9 e = .yes :=
  review_iff check_0b7bf317dc4a_9 e
example : tests check_0b7bf317dc4a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十一条（节选）　省禁毒委员会应当组织评估，必要时报告国家禁毒委员会。
同一主体整组行为的履行义务
-/
def check_0b7bf317dc4a_21 : Rule :=
  ⟨"本条适用范围与共同条件", "省禁毒委员会", "", "组织评估，必要时报告国家禁毒委员会", .duty⟩
theorem rule_0b7bf317dc4a_21 (e : Evidence) :
    review check_0b7bf317dc4a_21 e = outcome check_0b7bf317dc4a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_21.context = .yes ∧ e.party check_0b7bf317dc4a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_21.action = .yes ∧ qualification check_0b7bf317dc4a_21 e = .yes :=
  review_iff check_0b7bf317dc4a_21 e
example : tests check_0b7bf317dc4a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十四条（节选）　公安、交通运输、邮政、工业和信息化等部门应当建立健全禁毒联合检查机制，对邮政、寄递、物流等经营单位执行禁毒管理制度进行检查，对托运、寄递的物品进行抽查。
同一主体整组行为的履行义务
-/
def check_0b7bf317dc4a_24 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、交通运输、邮政、工业和信息化等部门", "", "建立健全禁毒联合检查机制，对邮政、寄递、物流等经营单位执行禁毒管理制度进行检查，对托运、寄递的物品进行抽查", .duty⟩
theorem rule_0b7bf317dc4a_24 (e : Evidence) :
    review check_0b7bf317dc4a_24 e = outcome check_0b7bf317dc4a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_24.context = .yes ∧ e.party check_0b7bf317dc4a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_24.action = .yes ∧ qualification check_0b7bf317dc4a_24 e = .yes :=
  review_iff check_0b7bf317dc4a_24 e
example : tests check_0b7bf317dc4a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
