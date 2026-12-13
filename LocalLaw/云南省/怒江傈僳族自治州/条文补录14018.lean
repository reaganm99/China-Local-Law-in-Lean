import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第九条（节选）　各级人民政府应当建立环境卫生举报、投诉、处理和反馈制度。
机构身份与应办事项记录
-/
def check_6b0da92686d8_9 : Rule :=
  ⟨"各级人民政府", "建立环境卫生举报、投诉、处理和反馈制度", .duty⟩
theorem rule_6b0da92686d8_9 (e : Evidence) :
    review check_6b0da92686d8_9 e = finding check_6b0da92686d8_9.role true ↔ e.sameCase = true ∧
    e.identity check_6b0da92686d8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b0da92686d8_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b0da92686d8_9.office check_6b0da92686d8_9.remit = .yes :=
  seen_iff check_6b0da92686d8_9 e
example : tests check_6b0da92686d8_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十二条（节选）　县（市）人民政府应当依照国家有关规定，配套生活垃圾的清扫、收集、运输和处理等环境卫生设施。
机构身份与应办事项记录
-/
def check_6b0da92686d8_12 : Rule :=
  ⟨"县（市）人民政府", "依照国家有关规定，配套生活垃圾的清扫、收集、运输和处理等环境卫生设施", .duty⟩
theorem rule_6b0da92686d8_12 (e : Evidence) :
    review check_6b0da92686d8_12 e = finding check_6b0da92686d8_12.role true ↔ e.sameCase = true ∧
    e.identity check_6b0da92686d8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b0da92686d8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b0da92686d8_12.office check_6b0da92686d8_12.remit = .yes :=
  seen_iff check_6b0da92686d8_12 e
example : tests check_6b0da92686d8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十七条（节选）　施工单位应当在施工工地设置硬质密闭围挡，采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。
机构身份与应办事项记录
-/
def check_6b0da92686d8_17 : Rule :=
  ⟨"施工单位", "在施工工地设置硬质密闭围挡，采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .duty⟩
theorem rule_6b0da92686d8_17 (e : Evidence) :
    review check_6b0da92686d8_17 e = finding check_6b0da92686d8_17.role true ↔ e.sameCase = true ∧
    e.identity check_6b0da92686d8_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b0da92686d8_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b0da92686d8_17.office check_6b0da92686d8_17.remit = .yes :=
  seen_iff check_6b0da92686d8_17 e
example : tests check_6b0da92686d8_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十条（节选）　乡（镇）人民政府应当合理规划、统筹推进乡（镇）环境卫生基础设施建设。
机构身份与应办事项记录
-/
def check_6b0da92686d8_20 : Rule :=
  ⟨"乡（镇）人民政府", "合理规划、统筹推进乡（镇）环境卫生基础设施建设", .duty⟩
theorem rule_6b0da92686d8_20 (e : Evidence) :
    review check_6b0da92686d8_20 e = finding check_6b0da92686d8_20.role true ↔ e.sameCase = true ∧
    e.identity check_6b0da92686d8_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b0da92686d8_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b0da92686d8_20.office check_6b0da92686d8_20.remit = .yes :=
  seen_iff check_6b0da92686d8_20 e
example : tests check_6b0da92686d8_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十一条（节选）　乡（镇）人民政府应当加强村庄公共厕所建设，推行农村无害化卫生厕所改造。
机构身份与应办事项记录
-/
def check_6b0da92686d8_21 : Rule :=
  ⟨"乡（镇）人民政府", "加强村庄公共厕所建设，推行农村无害化卫生厕所改造", .duty⟩
theorem rule_6b0da92686d8_21 (e : Evidence) :
    review check_6b0da92686d8_21 e = finding check_6b0da92686d8_21.role true ↔ e.sameCase = true ∧
    e.identity check_6b0da92686d8_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b0da92686d8_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b0da92686d8_21.office check_6b0da92686d8_21.remit = .yes :=
  seen_iff check_6b0da92686d8_21 e
example : tests check_6b0da92686d8_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第七条（节选）　州人民政府应当组织自然资源和规划、交通运输、林草、生态环境、城市绿化行政主管部门等共同编制怒江美丽公路路域绿化规划。
机构身份与应办事项记录
-/
def check_c75d590da3b6_7 : Rule :=
  ⟨"州人民政府", "组织自然资源和规划、交通运输、林草、生态环境、城市绿化行政主管部门等共同编制怒江美丽公路路域绿化规划", .duty⟩
theorem rule_c75d590da3b6_7 (e : Evidence) :
    review check_c75d590da3b6_7 e = finding check_c75d590da3b6_7.role true ↔ e.sameCase = true ∧
    e.identity check_c75d590da3b6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c75d590da3b6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c75d590da3b6_7.office check_c75d590da3b6_7.remit = .yes :=
  seen_iff check_c75d590da3b6_7 e
example : tests check_c75d590da3b6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第八条（节选）　州人民政府住房和城乡建设行政主管部门应当依据怒江美丽公路路域环境总体规划制定怒江美丽公路路域环境建（构）筑物风貌管控规定。
机构身份与应办事项记录
-/
def check_c75d590da3b6_8 : Rule :=
  ⟨"州人民政府住房和城乡建设行政主管部门", "依据怒江美丽公路路域环境总体规划制定怒江美丽公路路域环境建（构）筑物风貌管控规定", .duty⟩
theorem rule_c75d590da3b6_8 (e : Evidence) :
    review check_c75d590da3b6_8 e = finding check_c75d590da3b6_8.role true ↔ e.sameCase = true ∧
    e.identity check_c75d590da3b6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c75d590da3b6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c75d590da3b6_8.office check_c75d590da3b6_8.remit = .yes :=
  seen_iff check_c75d590da3b6_8 e
example : tests check_c75d590da3b6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十条（节选）　绿道、服务区、停车区、观景台经营管理单位负责本区域内环境管理，做到安全卫生、秩序优良、环境优美。
机构身份与职责记录
-/
def check_c75d590da3b6_10 : Rule :=
  ⟨"绿道、服务区、停车区、观景台经营管理单位", "本区域内环境管理，做到安全卫生、秩序优良、环境优美", .responsible⟩
theorem rule_c75d590da3b6_10 (e : Evidence) :
    review check_c75d590da3b6_10 e = finding check_c75d590da3b6_10.role true ↔ e.sameCase = true ∧
    e.identity check_c75d590da3b6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c75d590da3b6_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c75d590da3b6_10.office check_c75d590da3b6_10.remit = .yes :=
  seen_iff check_c75d590da3b6_10 e
example : tests check_c75d590da3b6_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第五条（节选）　州、县（市）人民政府及其有关部门和乡（镇）人民政府、街道办事处应当健全工作机制，按照各自职责做好文明行为促进工作。
机构身份与应办事项记录
-/
def check_52b1ad72c27d_5 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门和乡（镇）人民政府、街道办事处", "健全工作机制，按照各自职责做好文明行为促进工作", .duty⟩
theorem rule_52b1ad72c27d_5 (e : Evidence) :
    review check_52b1ad72c27d_5 e = finding check_52b1ad72c27d_5.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_5.office check_52b1ad72c27d_5.remit = .yes :=
  seen_iff check_52b1ad72c27d_5 e
example : tests check_52b1ad72c27d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第六条（节选）　国家机关应当在文明行为促进工作中发挥示范引领作用。
机构身份与应办事项记录
-/
def check_52b1ad72c27d_6 : Rule :=
  ⟨"国家机关", "在文明行为促进工作中发挥示范引领作用", .duty⟩
theorem rule_52b1ad72c27d_6 (e : Evidence) :
    review check_52b1ad72c27d_6 e = finding check_52b1ad72c27d_6.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_6.office check_52b1ad72c27d_6.remit = .yes :=
  seen_iff check_52b1ad72c27d_6 e
example : tests check_52b1ad72c27d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十条（节选）　州、县（市）精神文明建设工作机构应当将文明行为促进工作纳入群众性精神文明创建活动评选内容，定期督查，公开监督渠道，接受公众的监督。
机构身份与应办事项记录
-/
def check_52b1ad72c27d_20 : Rule :=
  ⟨"州、县（市）精神文明建设工作机构", "将文明行为促进工作纳入群众性精神文明创建活动评选内容，定期督查，公开监督渠道，接受公众的监督", .duty⟩
theorem rule_52b1ad72c27d_20 (e : Evidence) :
    review check_52b1ad72c27d_20 e = finding check_52b1ad72c27d_20.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_20.office check_52b1ad72c27d_20.remit = .yes :=
  seen_iff check_52b1ad72c27d_20 e
example : tests check_52b1ad72c27d_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十一条（节选）　州、县（市）人民政府应当建立新时代文明实践活动体系，组织开展新时代文明实践志愿服务，引导群众提高思想觉悟、道德水准和文明素养。
机构身份与应办事项记录
-/
def check_52b1ad72c27d_21 : Rule :=
  ⟨"州、县（市）人民政府", "建立新时代文明实践活动体系，组织开展新时代文明实践志愿服务，引导群众提高思想觉悟、道德水准和文明素养", .duty⟩
theorem rule_52b1ad72c27d_21 (e : Evidence) :
    review check_52b1ad72c27d_21 e = finding check_52b1ad72c27d_21.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_21.office check_52b1ad72c27d_21.remit = .yes :=
  seen_iff check_52b1ad72c27d_21 e
example : tests check_52b1ad72c27d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十三条（节选）　州、县（市）人民政府及其有关部门应当科学规划、合理布局，建设完善与文明行为促进工作有关的设施设备，并加强日常管护工作。
机构身份与应办事项记录
-/
def check_52b1ad72c27d_23 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "科学规划、合理布局，建设完善与文明行为促进工作有关的设施设备，并加强日常管护工作", .duty⟩
theorem rule_52b1ad72c27d_23 (e : Evidence) :
    review check_52b1ad72c27d_23 e = finding check_52b1ad72c27d_23.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_23.office check_52b1ad72c27d_23.remit = .yes :=
  seen_iff check_52b1ad72c27d_23 e
example : tests check_52b1ad72c27d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十五条（节选）　州、县（市）人民政府及其有关部门应当根据各自职能职责，结合本行政区域内文明行为促进工作实际，制定不文明行为重点治理清单并向社会公布，开展不文明行为治理重点监管、联合检查、联合执法等工作，定期向社会公开检查和执法情况。
机构身份与应办事项记录
-/
def check_52b1ad72c27d_25 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "根据各自职能职责，结合本行政区域内文明行为促进工作实际，制定不文明行为重点治理清单并向社会公布，开展不文明行为治理重点监管、联合检查、联合执法等工作，定期向社会公开检查和执法情况", .duty⟩
theorem rule_52b1ad72c27d_25 (e : Evidence) :
    review check_52b1ad72c27d_25 e = finding check_52b1ad72c27d_25.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_25.office check_52b1ad72c27d_25.remit = .yes :=
  seen_iff check_52b1ad72c27d_25 e
example : tests check_52b1ad72c27d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十六条（节选）　州、县（市）人民政府及其有关部门可以向社会招募志愿者和文明劝导员，做好文明行为宣传引导和不文明行为教育劝导等工作。
机构身份与可选事项记录
-/
def check_52b1ad72c27d_26 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "向社会招募志愿者和文明劝导员，做好文明行为宣传引导和不文明行为教育劝导等工作", .permission⟩
theorem rule_52b1ad72c27d_26 (e : Evidence) :
    review check_52b1ad72c27d_26 e = finding check_52b1ad72c27d_26.role true ↔ e.sameCase = true ∧
    e.identity check_52b1ad72c27d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b1ad72c27d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b1ad72c27d_26.office check_52b1ad72c27d_26.remit = .yes :=
  seen_iff check_52b1ad72c27d_26 e
example : tests check_52b1ad72c27d_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第五条（节选）　县（市）人民政府应当在有条件的村（居）民委会、传统村落、旅游特色村等，统筹规划建设民俗文化馆或者村史馆，展示民俗风情、乡村记忆，传承、传播非物质文化遗产活动。
机构身份与应办事项记录
-/
def check_008e04bcb31b_5 : Rule :=
  ⟨"县（市）人民政府", "在有条件的村（居）民委会、传统村落、旅游特色村等，统筹规划建设民俗文化馆或者村史馆，展示民俗风情、乡村记忆，传承、传播非物质文化遗产活动", .duty⟩
theorem rule_008e04bcb31b_5 (e : Evidence) :
    review check_008e04bcb31b_5 e = finding check_008e04bcb31b_5.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_5.office check_008e04bcb31b_5.remit = .yes :=
  seen_iff check_008e04bcb31b_5 e
example : tests check_008e04bcb31b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第六条（节选）　州、县（市）文化行政主管部门负责本行政区域内非物质文化遗产保护工作。
机构身份与职责记录
-/
def check_008e04bcb31b_6 : Rule :=
  ⟨"州、县（市）文化行政主管部门", "本行政区域内非物质文化遗产保护工作", .responsible⟩
theorem rule_008e04bcb31b_6 (e : Evidence) :
    review check_008e04bcb31b_6 e = finding check_008e04bcb31b_6.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_6.office check_008e04bcb31b_6.remit = .yes :=
  seen_iff check_008e04bcb31b_6 e
example : tests check_008e04bcb31b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第八条（节选）　公民、法人和其他组织可以依法进行非物质文化遗产调查。
机构身份与可选事项记录
-/
def check_008e04bcb31b_8 : Rule :=
  ⟨"公民、法人和其他组织", "依法进行非物质文化遗产调查", .permission⟩
theorem rule_008e04bcb31b_8 (e : Evidence) :
    review check_008e04bcb31b_8 e = finding check_008e04bcb31b_8.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_8.office check_008e04bcb31b_8.remit = .yes :=
  seen_iff check_008e04bcb31b_8 e
example : tests check_008e04bcb31b_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第九条（节选）　其他有关部门应当在调查结束后，将调查所取得的实物图片、资料复制件汇总交同级文化行政主管部门。
机构身份与应办事项记录
-/
def check_008e04bcb31b_9 : Rule :=
  ⟨"其他有关部门", "在调查结束后，将调查所取得的实物图片、资料复制件汇总交同级文化行政主管部门", .duty⟩
theorem rule_008e04bcb31b_9 (e : Evidence) :
    review check_008e04bcb31b_9 e = finding check_008e04bcb31b_9.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_9.office check_008e04bcb31b_9.remit = .yes :=
  seen_iff check_008e04bcb31b_9 e
example : tests check_008e04bcb31b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十六条（节选）　文化行政主管部门可以从调查发现的非物质文化遗产代表性项目中，遴选拟列入本级名录的项目。
机构身份与可选事项记录
-/
def check_008e04bcb31b_16 : Rule :=
  ⟨"文化行政主管部门", "从调查发现的非物质文化遗产代表性项目中，遴选拟列入本级名录的项目", .permission⟩
theorem rule_008e04bcb31b_16 (e : Evidence) :
    review check_008e04bcb31b_16 e = finding check_008e04bcb31b_16.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_16.office check_008e04bcb31b_16.remit = .yes :=
  seen_iff check_008e04bcb31b_16 e
example : tests check_008e04bcb31b_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十七条（节选）　文化行政主管部门应当将评审后拟列入本级非物质文化遗产保护名录的代表性项目及其保护责任单位，征求有关部门意见，并进行公示。
机构身份与应办事项记录
-/
def check_008e04bcb31b_17 : Rule :=
  ⟨"文化行政主管部门", "将评审后拟列入本级非物质文化遗产保护名录的代表性项目及其保护责任单位，征求有关部门意见，并进行公示", .duty⟩
theorem rule_008e04bcb31b_17 (e : Evidence) :
    review check_008e04bcb31b_17 e = finding check_008e04bcb31b_17.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_17.office check_008e04bcb31b_17.remit = .yes :=
  seen_iff check_008e04bcb31b_17 e
example : tests check_008e04bcb31b_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十一条（节选）　代表性传承人、保护单位应当履行规定义务或者职责。
机构身份与应办事项记录
-/
def check_008e04bcb31b_21 : Rule :=
  ⟨"代表性传承人、保护单位", "履行规定义务或者职责", .duty⟩
theorem rule_008e04bcb31b_21 (e : Evidence) :
    review check_008e04bcb31b_21 e = finding check_008e04bcb31b_21.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_21.office check_008e04bcb31b_21.remit = .yes :=
  seen_iff check_008e04bcb31b_21 e
example : tests check_008e04bcb31b_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十四条（节选）　州、县（市）人民政府应当对掌握特殊技艺的非物质文化遗产代表性项目的代表性传承人给予政策扶持。
机构身份与应办事项记录
-/
def check_008e04bcb31b_24 : Rule :=
  ⟨"州、县（市）人民政府", "对掌握特殊技艺的非物质文化遗产代表性项目的代表性传承人给予政策扶持", .duty⟩
theorem rule_008e04bcb31b_24 (e : Evidence) :
    review check_008e04bcb31b_24 e = finding check_008e04bcb31b_24.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_24.office check_008e04bcb31b_24.remit = .yes :=
  seen_iff check_008e04bcb31b_24 e
example : tests check_008e04bcb31b_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十五条（节选）　州、县（市）人民政府应当结合各民族传统民族节庆、民间习俗、文化和自然遗产日，组织、举办民族传统体育、赛事活动，开展非物质文化遗产的展示、宣传和推介活动。
机构身份与应办事项记录
-/
def check_008e04bcb31b_25 : Rule :=
  ⟨"州、县（市）人民政府", "结合各民族传统民族节庆、民间习俗、文化和自然遗产日，组织、举办民族传统体育、赛事活动，开展非物质文化遗产的展示、宣传和推介活动", .duty⟩
theorem rule_008e04bcb31b_25 (e : Evidence) :
    review check_008e04bcb31b_25 e = finding check_008e04bcb31b_25.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_25.office check_008e04bcb31b_25.remit = .yes :=
  seen_iff check_008e04bcb31b_25 e
example : tests check_008e04bcb31b_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十六条（节选）　旅游行政主管部门应当将非物质文化遗产列为本行政区域旅游形象宣传内容，支持、指导传承基地和有条件的代表性传承人、保护单位参与开发文化旅游、乡村旅游项目，鼓励、引导旅游经营者开发非物质文化遗产特色旅游项目。
机构身份与应办事项记录
-/
def check_008e04bcb31b_26 : Rule :=
  ⟨"旅游行政主管部门", "将非物质文化遗产列为本行政区域旅游形象宣传内容，支持、指导传承基地和有条件的代表性传承人、保护单位参与开发文化旅游、乡村旅游项目，鼓励、引导旅游经营者开发非物质文化遗产特色旅游项目", .duty⟩
theorem rule_008e04bcb31b_26 (e : Evidence) :
    review check_008e04bcb31b_26 e = finding check_008e04bcb31b_26.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_26.office check_008e04bcb31b_26.remit = .yes :=
  seen_iff check_008e04bcb31b_26 e
example : tests check_008e04bcb31b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十七条（节选）　各类学校可以将本地优秀的体现民族精神与民间特色的非物质文化遗产列入教学内容，开设非物质文化遗产保护有关内容的课程，组织学生学习非物质文化遗产知识和技能，传承和弘扬优秀的民族民间传统文化。
机构身份与可选事项记录
-/
def check_008e04bcb31b_27 : Rule :=
  ⟨"各类学校", "将本地优秀的体现民族精神与民间特色的非物质文化遗产列入教学内容，开设非物质文化遗产保护有关内容的课程，组织学生学习非物质文化遗产知识和技能，传承和弘扬优秀的民族民间传统文化", .permission⟩
theorem rule_008e04bcb31b_27 (e : Evidence) :
    review check_008e04bcb31b_27 e = finding check_008e04bcb31b_27.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_27.office check_008e04bcb31b_27.remit = .yes :=
  seen_iff check_008e04bcb31b_27 e
example : tests check_008e04bcb31b_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十二条（节选）　保护区所在地的县（市）人民政府应当从每年旅游收入中安排一定比例资金，用于保护区的保护和建设。
机构身份与应办事项记录
-/
def check_008e04bcb31b_32 : Rule :=
  ⟨"保护区所在地的县（市）人民政府", "从每年旅游收入中安排一定比例资金，用于保护区的保护和建设", .duty⟩
theorem rule_008e04bcb31b_32 (e : Evidence) :
    review check_008e04bcb31b_32 e = finding check_008e04bcb31b_32.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_32.office check_008e04bcb31b_32.remit = .yes :=
  seen_iff check_008e04bcb31b_32 e
example : tests check_008e04bcb31b_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十三条（节选）　州、县（市）人民政府应当将非物质文化遗产保护经费列入本级财政预算，设立非物质文化遗产保护专项资金，并随着经济发展整体水平的提高相应增长。
机构身份与应办事项记录
-/
def check_008e04bcb31b_33 : Rule :=
  ⟨"州、县（市）人民政府", "将非物质文化遗产保护经费列入本级财政预算，设立非物质文化遗产保护专项资金，并随着经济发展整体水平的提高相应增长", .duty⟩
theorem rule_008e04bcb31b_33 (e : Evidence) :
    review check_008e04bcb31b_33 e = finding check_008e04bcb31b_33.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_33.office check_008e04bcb31b_33.remit = .yes :=
  seen_iff check_008e04bcb31b_33 e
example : tests check_008e04bcb31b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十四条（节选）　州、县（市）人民政府应当加强非物质文化遗产展示、传承和交流场所建设，根据需要建设非物质文化遗产专题公共文化设施。
机构身份与应办事项记录
-/
def check_008e04bcb31b_34 : Rule :=
  ⟨"州、县（市）人民政府", "加强非物质文化遗产展示、传承和交流场所建设，根据需要建设非物质文化遗产专题公共文化设施", .duty⟩
theorem rule_008e04bcb31b_34 (e : Evidence) :
    review check_008e04bcb31b_34 e = finding check_008e04bcb31b_34.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_34.office check_008e04bcb31b_34.remit = .yes :=
  seen_iff check_008e04bcb31b_34 e
example : tests check_008e04bcb31b_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第三十九条（节选）　文化行政主管部门应当建立非物质文化遗产保护评估机制，组织对本级非物质文化遗产代表性项目保护单位开展保护工作情况和代表性传承人开展传承情况进行评估，并向社会公开评估结果。
机构身份与应办事项记录
-/
def check_008e04bcb31b_39 : Rule :=
  ⟨"文化行政主管部门", "建立非物质文化遗产保护评估机制，组织对本级非物质文化遗产代表性项目保护单位开展保护工作情况和代表性传承人开展传承情况进行评估，并向社会公开评估结果", .duty⟩
theorem rule_008e04bcb31b_39 (e : Evidence) :
    review check_008e04bcb31b_39 e = finding check_008e04bcb31b_39.role true ↔ e.sameCase = true ∧
    e.identity check_008e04bcb31b_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_008e04bcb31b_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_008e04bcb31b_39.office check_008e04bcb31b_39.remit = .yes :=
  seen_iff check_008e04bcb31b_39 e
example : tests check_008e04bcb31b_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
