import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第三十四条（节选）　对老年人出行、就医、消费、文化娱乐等事项，有关单位应当采取传统服务与智能服务相结合的方式，保障老年人基本服务需求。
适用语境与履行义务
-/
def check_5483536fd485_34 : Rule :=
  ⟨"对老年人出行、就医、消费、文化娱乐等事项", "有关单位", "", "采取传统服务与智能服务相结合的方式，保障老年人基本服务需求", .duty⟩
theorem rule_5483536fd485_34 (e : Evidence) :
    review check_5483536fd485_34 e = outcome check_5483536fd485_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_34.context = .yes ∧ e.party check_5483536fd485_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_34.action = .yes ∧ qualification check_5483536fd485_34 e = .yes :=
  review_iff check_5483536fd485_34 e
example : tests check_5483536fd485_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第九条（节选）　国有资产监督管理机构或者企业管理部门任免企业高级管理人员的职务时，应当将职工代表大会评议的结果作为考核任免和奖惩的重要依据。
适用语境与履行义务
-/
def check_f5bd4de48afe_9 : Rule :=
  ⟨"国有资产监督管理机构或者企业管理部门任免企业高级管理人员的职务时", "国有资产监督管理机构或者企业管理部门任免企业高级管理人员的职务时", "", "将职工代表大会评议的结果作为考核任免和奖惩的重要依据", .duty⟩
theorem rule_f5bd4de48afe_9 (e : Evidence) :
    review check_f5bd4de48afe_9 e = outcome check_f5bd4de48afe_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_9.context = .yes ∧ e.party check_f5bd4de48afe_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_9.action = .yes ∧ qualification check_f5bd4de48afe_9 e = .yes :=
  review_iff check_f5bd4de48afe_9 e
example : tests check_f5bd4de48afe_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十六条（节选）　职工代表应当具有较高的政治素质和议事能力。
适用语境与履行义务
-/
def check_f5bd4de48afe_16 : Rule :=
  ⟨"职工代表", "职工代表", "", "具有较高的政治素质和议事能力", .duty⟩
theorem rule_f5bd4de48afe_16 (e : Evidence) :
    review check_f5bd4de48afe_16 e = outcome check_f5bd4de48afe_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_16.context = .yes ∧ e.party check_f5bd4de48afe_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_16.action = .yes ∧ qualification check_f5bd4de48afe_16 e = .yes :=
  review_iff check_f5bd4de48afe_16 e
example : tests check_f5bd4de48afe_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十九条（节选）　女职工代表、少数民族职工代表的比例应当与其在本单位职工中所占比例相适应。
适用语境与履行义务
-/
def check_f5bd4de48afe_19 : Rule :=
  ⟨"女职工代表、少数民族职工代表的比例", "女职工代表、少数民族职工代表的比例", "", "与其在本单位职工中所占比例相适应", .duty⟩
theorem rule_f5bd4de48afe_19 (e : Evidence) :
    review check_f5bd4de48afe_19 e = outcome check_f5bd4de48afe_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_19.context = .yes ∧ e.party check_f5bd4de48afe_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_19.action = .yes ∧ qualification check_f5bd4de48afe_19 e = .yes :=
  review_iff check_f5bd4de48afe_19 e
example : tests check_f5bd4de48afe_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十一条（节选）　企业事业单位、社会组织实行多级民主管理制度，其所属的分公司、分厂、车间以及其他分支机构也应当通过职工代表大会或者其他形式，保障职工行使民主管理权利。
适用语境与履行义务
-/
def check_f5bd4de48afe_31 : Rule :=
  ⟨"企业事业单位、社会组织实行多级民主管理制度", "其所属的分公司、分厂、车间以及其他分支机构也", "", "通过职工代表大会或者其他形式，保障职工行使民主管理权利", .duty⟩
theorem rule_f5bd4de48afe_31 (e : Evidence) :
    review check_f5bd4de48afe_31 e = outcome check_f5bd4de48afe_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_31.context = .yes ∧ e.party check_f5bd4de48afe_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_31.action = .yes ∧ qualification check_f5bd4de48afe_31 e = .yes :=
  review_iff check_f5bd4de48afe_31 e
example : tests check_f5bd4de48afe_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十四条（节选）　职工代表大会闭会后的七个工作日内，企业事业单位、社会组织工会委员会应当将会议的有关情况报上一级工会备案。
适用语境与履行义务
-/
def check_f5bd4de48afe_34 : Rule :=
  ⟨"职工代表大会闭会后的七个工作日内", "企业事业单位、社会组织工会委员会", "", "将会议的有关情况报上一级工会备案", .duty⟩
theorem rule_f5bd4de48afe_34 (e : Evidence) :
    review check_f5bd4de48afe_34 e = outcome check_f5bd4de48afe_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_34.context = .yes ∧ e.party check_f5bd4de48afe_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_34.action = .yes ∧ qualification check_f5bd4de48afe_34 e = .yes :=
  review_iff check_f5bd4de48afe_34 e
example : tests check_f5bd4de48afe_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十七条（节选）　对侵犯职工代表大会职权及打击报复职工代表的违法违纪等行为，县级以上地方总工会或者产业工会向有关部门提出处理建议的，有关部门应当及时依法处理，并将处理结果通报县级以上地方总工会、产业工会。
适用语境与履行义务
-/
def check_f5bd4de48afe_37 : Rule :=
  ⟨"对侵犯职工代表大会职权及打击报复职工代表的违法违纪等行为，县级以上地方总工会或者产业工会向有关部门提出处理建议的", "有关部门", "", "及时依法处理，并将处理结果通报县级以上地方总工会、产业工会", .duty⟩
theorem rule_f5bd4de48afe_37 (e : Evidence) :
    review check_f5bd4de48afe_37 e = outcome check_f5bd4de48afe_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_37.context = .yes ∧ e.party check_f5bd4de48afe_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_37.action = .yes ∧ qualification check_f5bd4de48afe_37 e = .yes :=
  review_iff check_f5bd4de48afe_37 e
example : tests check_f5bd4de48afe_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府部署做好本行政区域内艾滋病防治工作。
适用语境与履行义务
-/
def check_ff72401dd178_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "按照上级人民政府部署做好本行政区域内艾滋病防治工作", .duty⟩
theorem rule_ff72401dd178_6 (e : Evidence) :
    review check_ff72401dd178_6 e = outcome check_ff72401dd178_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_6.context = .yes ∧ e.party check_ff72401dd178_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_6.action = .yes ∧ qualification check_ff72401dd178_6 e = .yes :=
  review_iff check_ff72401dd178_6 e
example : tests check_ff72401dd178_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十二条（节选）　妇幼保健和计划生育技术服务机构向育龄人群提供计划生育技术服务和生殖健康服务时，应当同时开展艾滋病防治宣传教育。
适用语境与履行义务
-/
def check_ff72401dd178_12 : Rule :=
  ⟨"妇幼保健和计划生育技术服务机构向育龄人群提供计划生育技术服务和生殖健康服务时", "妇幼保健和计划生育技术服务机构向育龄人群提供计划生育技术服务和生殖健康服务时", "", "同时开展艾滋病防治宣传教育", .duty⟩
theorem rule_ff72401dd178_12 (e : Evidence) :
    review check_ff72401dd178_12 e = outcome check_ff72401dd178_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_12.context = .yes ∧ e.party check_ff72401dd178_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_12.action = .yes ∧ qualification check_ff72401dd178_12 e = .yes :=
  review_iff check_ff72401dd178_12 e
example : tests check_ff72401dd178_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十三条（节选）　文化和旅游、广播电视、新闻出版部门，应当督促、检查宣传教育工作落实情况。
适用语境与履行义务
-/
def check_ff72401dd178_13 : Rule :=
  ⟨"文化和旅游、广播电视、新闻出版部门", "文化和旅游、广播电视、新闻出版部门", "", "督促、检查宣传教育工作落实情况", .duty⟩
theorem rule_ff72401dd178_13 (e : Evidence) :
    review check_ff72401dd178_13 e = outcome check_ff72401dd178_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_13.context = .yes ∧ e.party check_ff72401dd178_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_13.action = .yes ∧ qualification check_ff72401dd178_13 e = .yes :=
  review_iff check_ff72401dd178_13 e
example : tests check_ff72401dd178_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十四条（节选）　行政执法监督人员开展行政执法监督工作时，不得少于两人，并对监督行为进行文字或者音像记录。
适用语境与禁止行为
-/
def check_a1852eeacfb2_24 : Rule :=
  ⟨"行政执法监督人员开展行政执法监督工作时", "行政执法监督人员开展行政执法监督工作时", "", "少于两人，并对监督行为进行文字或者音像记录", .ban⟩
theorem rule_a1852eeacfb2_24 (e : Evidence) :
    review check_a1852eeacfb2_24 e = outcome check_a1852eeacfb2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1852eeacfb2_24.context = .yes ∧ e.party check_a1852eeacfb2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1852eeacfb2_24.action = .yes ∧ qualification check_a1852eeacfb2_24 e = .yes :=
  review_iff check_a1852eeacfb2_24 e
example : tests check_a1852eeacfb2_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十一条（节选）　行政执法监督结果应当纳入法治政府建设考评指标体系，作为被监督机关法治政府建设示范创建、被监督机关主要负责人履行推进法治建设第一责任人职责和相关人员问责追责的重要依据。
适用语境与履行义务
-/
def check_a1852eeacfb2_31 : Rule :=
  ⟨"行政执法监督结果", "行政执法监督结果", "", "纳入法治政府建设考评指标体系，作为被监督机关法治政府建设示范创建、被监督机关主要负责人履行推进法治建设第一责任人职责和相关人员问责追责的重要依据", .duty⟩
theorem rule_a1852eeacfb2_31 (e : Evidence) :
    review check_a1852eeacfb2_31 e = outcome check_a1852eeacfb2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1852eeacfb2_31.context = .yes ∧ e.party check_a1852eeacfb2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1852eeacfb2_31.action = .yes ∧ qualification check_a1852eeacfb2_31 e = .yes :=
  review_iff check_a1852eeacfb2_31 e
example : tests check_a1852eeacfb2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十二条（节选）　行政执法监督工作应当为有关机关作出重大决策以及立法机关开展立法论证和立法后评估等工作提供支持。
适用语境与履行义务
-/
def check_a1852eeacfb2_32 : Rule :=
  ⟨"行政执法监督工作", "行政执法监督工作", "", "为有关机关作出重大决策以及立法机关开展立法论证和立法后评估等工作提供支持", .duty⟩
theorem rule_a1852eeacfb2_32 (e : Evidence) :
    review check_a1852eeacfb2_32 e = outcome check_a1852eeacfb2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1852eeacfb2_32.context = .yes ∧ e.party check_a1852eeacfb2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1852eeacfb2_32.action = .yes ∧ qualification check_a1852eeacfb2_32 e = .yes :=
  review_iff check_a1852eeacfb2_32 e
example : tests check_a1852eeacfb2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十三条（节选）　行政执法监督机关应当加强与监察机关、检察机关的协作配合，探索建立信息资源共享机制。
适用语境与履行义务
-/
def check_a1852eeacfb2_33 : Rule :=
  ⟨"行政执法监督机关", "行政执法监督机关", "", "加强与监察机关、检察机关的协作配合，探索建立信息资源共享机制", .duty⟩
theorem rule_a1852eeacfb2_33 (e : Evidence) :
    review check_a1852eeacfb2_33 e = outcome check_a1852eeacfb2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1852eeacfb2_33.context = .yes ∧ e.party check_a1852eeacfb2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1852eeacfb2_33.action = .yes ∧ qualification check_a1852eeacfb2_33 e = .yes :=
  review_iff check_a1852eeacfb2_33 e
example : tests check_a1852eeacfb2_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第九条（节选）　各类集贸市场和商场应当设置无偿使用的公平秤、公平尺等计量器具。
适用语境与履行义务
-/
def check_5b2bb085cd4e_9 : Rule :=
  ⟨"各类集贸市场和商场", "各类集贸市场和商场", "", "设置无偿使用的公平秤、公平尺等计量器具", .duty⟩
theorem rule_5b2bb085cd4e_9 (e : Evidence) :
    review check_5b2bb085cd4e_9 e = outcome check_5b2bb085cd4e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b2bb085cd4e_9.context = .yes ∧ e.party check_5b2bb085cd4e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b2bb085cd4e_9.action = .yes ∧ qualification check_5b2bb085cd4e_9 e = .yes :=
  review_iff check_5b2bb085cd4e_9 e
example : tests check_5b2bb085cd4e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十一条（节选）　生产（含分装）、销售定量包装商品，应当在包装物的显著位置正确、清晰地标注净含量。
适用语境与履行义务
-/
def check_5b2bb085cd4e_11 : Rule :=
  ⟨"生产（含分装）、销售定量包装商品", "生产（含分装）、销售定量包装商品", "", "在包装物的显著位置正确、清晰地标注净含量", .duty⟩
theorem rule_5b2bb085cd4e_11 (e : Evidence) :
    review check_5b2bb085cd4e_11 e = outcome check_5b2bb085cd4e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b2bb085cd4e_11.context = .yes ∧ e.party check_5b2bb085cd4e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b2bb085cd4e_11.action = .yes ∧ qualification check_5b2bb085cd4e_11 e = .yes :=
  review_iff check_5b2bb085cd4e_11 e
example : tests check_5b2bb085cd4e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第三十三条（节选）　广播、电视、报刊、网络等媒体应当加强质量促进宣传，传播先进质量理念和经验，对质量违法行为进行舆论监督。
适用语境与履行义务
-/
def check_a65e1a4bdf0d_33 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "加强质量促进宣传，传播先进质量理念和经验，对质量违法行为进行舆论监督", .duty⟩
theorem rule_a65e1a4bdf0d_33 (e : Evidence) :
    review check_a65e1a4bdf0d_33 e = outcome check_a65e1a4bdf0d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65e1a4bdf0d_33.context = .yes ∧ e.party check_a65e1a4bdf0d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65e1a4bdf0d_33.action = .yes ∧ qualification check_a65e1a4bdf0d_33 e = .yes :=
  review_iff check_a65e1a4bdf0d_33 e
example : tests check_a65e1a4bdf0d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第四条（节选）　各级边防领导机构应当加强统筹指导，实行重要情况综合研判、重大工作统一部署、重大事件联合处置、重点建设统筹推进的工作机制，研究解决相关问题，并向本级党委和政府报告有关情况。
适用语境与履行义务
-/
def check_a83d2f297a4a_4 : Rule :=
  ⟨"各级边防领导机构", "各级边防领导机构", "", "加强统筹指导，实行重要情况综合研判、重大工作统一部署、重大事件联合处置、重点建设统筹推进的工作机制，研究解决相关问题，并向本级党委和政府报告有关情况", .duty⟩
theorem rule_a83d2f297a4a_4 (e : Evidence) :
    review check_a83d2f297a4a_4 e = outcome check_a83d2f297a4a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_4.context = .yes ∧ e.party check_a83d2f297a4a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_4.action = .yes ∧ qualification check_a83d2f297a4a_4 e = .yes :=
  review_iff check_a83d2f297a4a_4 e
example : tests check_a83d2f297a4a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第七条（节选）　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）应当加强护边员队伍建设，探索建立护边员招募、退出机制，落实护边员补助、社会保险等政策，保障必要生活设施，配备装备装具，改善住（执）勤条件。
适用语境与履行义务
-/
def check_a83d2f297a4a_7 : Rule :=
  ⟨"自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）", "自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）", "", "加强护边员队伍建设，探索建立护边员招募、退出机制，落实护边员补助、社会保险等政策，保障必要生活设施，配备装备装具，改善住（执）勤条件", .duty⟩
theorem rule_a83d2f297a4a_7 (e : Evidence) :
    review check_a83d2f297a4a_7 e = outcome check_a83d2f297a4a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_7.context = .yes ∧ e.party check_a83d2f297a4a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_7.action = .yes ∧ qualification check_a83d2f297a4a_7 e = .yes :=
  review_iff check_a83d2f297a4a_7 e
example : tests check_a83d2f297a4a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十四条（节选）　对外开放的口岸，应当划定口岸限定区域。
适用语境与履行义务
-/
def check_a83d2f297a4a_14 : Rule :=
  ⟨"对外开放的口岸", "对外开放的口岸", "", "划定口岸限定区域", .duty⟩
theorem rule_a83d2f297a4a_14 (e : Evidence) :
    review check_a83d2f297a4a_14 e = outcome check_a83d2f297a4a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_14.context = .yes ∧ e.party check_a83d2f297a4a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_14.action = .yes ∧ qualification check_a83d2f297a4a_14 e = .yes :=
  review_iff check_a83d2f297a4a_14 e
example : tests check_a83d2f297a4a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十六条（节选）　未经有管辖权的相关部门批准，不得在边境地带修建建筑物、构筑物或者其他设施。
适用语境与禁止行为
-/
def check_a83d2f297a4a_16 : Rule :=
  ⟨"未经有管辖权的相关部门批准", "未经有管辖权的相关部门批准", "", "在边境地带修建建筑物、构筑物或者其他设施", .ban⟩
theorem rule_a83d2f297a4a_16 (e : Evidence) :
    review check_a83d2f297a4a_16 e = outcome check_a83d2f297a4a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_16.context = .yes ∧ e.party check_a83d2f297a4a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_16.action = .yes ∧ qualification check_a83d2f297a4a_16 e = .yes :=
  review_iff check_a83d2f297a4a_16 e
example : tests check_a83d2f297a4a_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十条（节选）　办理边境管理区通行证不得收取任何费用。
适用语境与禁止行为
-/
def check_a83d2f297a4a_20 : Rule :=
  ⟨"办理边境管理区通行证", "办理边境管理区通行证", "", "收取任何费用", .ban⟩
theorem rule_a83d2f297a4a_20 (e : Evidence) :
    review check_a83d2f297a4a_20 e = outcome check_a83d2f297a4a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a83d2f297a4a_20.context = .yes ∧ e.party check_a83d2f297a4a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a83d2f297a4a_20.action = .yes ∧ qualification check_a83d2f297a4a_20 e = .yes :=
  review_iff check_a83d2f297a4a_20 e
example : tests check_a83d2f297a4a_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四条（节选）　县级以上人民政府应当加强对道路运输管理工作的领导，统筹推进道路运输与其他运输协调发展，加强道路运输安全生产管理，实施道路运输综合治理。
适用语境与履行义务
-/
def check_cf90d061170f_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对道路运输管理工作的领导，统筹推进道路运输与其他运输协调发展，加强道路运输安全生产管理，实施道路运输综合治理", .duty⟩
theorem rule_cf90d061170f_4 (e : Evidence) :
    review check_cf90d061170f_4 e = outcome check_cf90d061170f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_4.context = .yes ∧ e.party check_cf90d061170f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_4.action = .yes ∧ qualification check_cf90d061170f_4 e = .yes :=
  review_iff check_cf90d061170f_4 e
example : tests check_cf90d061170f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十五条（节选）　网络预约出租汽车经营者确定和调整计价规则、收入分配规则时，应当公开征求网络预约出租汽车驾驶人员以及工会、行业协会等有关方面的意见。
适用语境与履行义务
-/
def check_cf90d061170f_15 : Rule :=
  ⟨"网络预约出租汽车经营者确定和调整计价规则、收入分配规则时", "网络预约出租汽车经营者确定和调整计价规则、收入分配规则时", "", "公开征求网络预约出租汽车驾驶人员以及工会、行业协会等有关方面的意见", .duty⟩
theorem rule_cf90d061170f_15 (e : Evidence) :
    review check_cf90d061170f_15 e = outcome check_cf90d061170f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_15.context = .yes ∧ e.party check_cf90d061170f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_15.action = .yes ∧ qualification check_cf90d061170f_15 e = .yes :=
  review_iff check_cf90d061170f_15 e
example : tests check_cf90d061170f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十四条（节选）　道路运输从业人员的从业资格证被依法吊销的，自吊销之日起三年内不得申请参加从业资格考试。
适用语境与禁止行为
-/
def check_cf90d061170f_44 : Rule :=
  ⟨"道路运输从业人员的从业资格证被依法吊销的", "自吊销之日起三年内", "", "申请参加从业资格考试", .ban⟩
theorem rule_cf90d061170f_44 (e : Evidence) :
    review check_cf90d061170f_44 e = outcome check_cf90d061170f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_44.context = .yes ∧ e.party check_cf90d061170f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_44.action = .yes ∧ qualification check_cf90d061170f_44 e = .yes :=
  review_iff check_cf90d061170f_44 e
example : tests check_cf90d061170f_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十五条（节选）　邮政企业按照城乡规划设置邮筒（箱）、邮政报刊亭、报刊橱窗等服务设施，有关部门应当提供便利条件，并免收城市道路占用费和其他相关费用。
适用语境与履行义务
-/
def check_2a37d639f7de_15 : Rule :=
  ⟨"邮政企业按照城乡规划设置邮筒（箱）、邮政报刊亭、报刊橱窗等服务设施", "有关部门", "", "提供便利条件，并免收城市道路占用费和其他相关费用", .duty⟩
theorem rule_2a37d639f7de_15 (e : Evidence) :
    review check_2a37d639f7de_15 e = outcome check_2a37d639f7de_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_15.context = .yes ∧ e.party check_2a37d639f7de_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_15.action = .yes ∧ qualification check_2a37d639f7de_15 e = .yes :=
  review_iff check_2a37d639f7de_15 e
example : tests check_2a37d639f7de_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十七条（节选）　机关、团体、企业事业单位、高等院校、商业区及住宅小区的物业服务企业等应当根据实际情况，采取与经营快递业务的企业签订合同、设置智能快件箱或者快件收寄投递专门场所等方式，为快递服务提供便利。
适用语境与履行义务
-/
def check_2a37d639f7de_17 : Rule :=
  ⟨"机关、团体、企业事业单位、高等院校、商业区及住宅小区的物业服务企业等", "机关、团体、企业事业单位、高等院校、商业区及住宅小区的物业服务企业等", "", "根据实际情况，采取与经营快递业务的企业签订合同、设置智能快件箱或者快件收寄投递专门场所等方式，为快递服务提供便利", .duty⟩
theorem rule_2a37d639f7de_17 (e : Evidence) :
    review check_2a37d639f7de_17 e = outcome check_2a37d639f7de_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_17.context = .yes ∧ e.party check_2a37d639f7de_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_17.action = .yes ∧ qualification check_2a37d639f7de_17 e = .yes :=
  review_iff check_2a37d639f7de_17 e
example : tests check_2a37d639f7de_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十八条（节选）　邮政企业应当对其从业人员加强法制教育、职业道德教育、安全生产教育和业务技能培训。
适用语境与履行义务
-/
def check_2a37d639f7de_28 : Rule :=
  ⟨"邮政企业", "邮政企业", "", "对其从业人员加强法制教育、职业道德教育、安全生产教育和业务技能培训", .duty⟩
theorem rule_2a37d639f7de_28 (e : Evidence) :
    review check_2a37d639f7de_28 e = outcome check_2a37d639f7de_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_28.context = .yes ∧ e.party check_2a37d639f7de_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_28.action = .yes ∧ qualification check_2a37d639f7de_28 e = .yes :=
  review_iff check_2a37d639f7de_28 e
example : tests check_2a37d639f7de_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十九条（节选）　经营快递业务，应当依法取得快递业务经营许可。
限定方式与履行义务
-/
def check_2a37d639f7de_29 : Rule :=
  ⟨"经营快递业务", "经营快递业务", "依法", "取得快递业务经营许可", .duty⟩
theorem rule_2a37d639f7de_29 (e : Evidence) :
    review check_2a37d639f7de_29 e = outcome check_2a37d639f7de_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_29.context = .yes ∧ e.party check_2a37d639f7de_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_29.action = .yes ∧ qualification check_2a37d639f7de_29 e = .yes :=
  review_iff check_2a37d639f7de_29 e
example : tests check_2a37d639f7de_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十一条（节选）　以加盟方式经营快递业务的，被加盟企业与加盟企业应当签订加盟协议，约定双方的权利义务、寄递安全和生产安全职责及用户合法权益发生损害后的赔偿责任。
适用语境与履行义务
-/
def check_2a37d639f7de_31 : Rule :=
  ⟨"以加盟方式经营快递业务的", "被加盟企业与加盟企业", "", "签订加盟协议，约定双方的权利义务、寄递安全和生产安全职责及用户合法权益发生损害后的赔偿责任", .duty⟩
theorem rule_2a37d639f7de_31 (e : Evidence) :
    review check_2a37d639f7de_31 e = outcome check_2a37d639f7de_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_31.context = .yes ∧ e.party check_2a37d639f7de_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_31.action = .yes ∧ qualification check_2a37d639f7de_31 e = .yes :=
  review_iff check_2a37d639f7de_31 e
example : tests check_2a37d639f7de_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十五条（节选）　快递企业应当对其从业人员加强道路交通安全培训。
适用语境与履行义务
-/
def check_2a37d639f7de_35 : Rule :=
  ⟨"快递企业", "快递企业", "", "对其从业人员加强道路交通安全培训", .duty⟩
theorem rule_2a37d639f7de_35 (e : Evidence) :
    review check_2a37d639f7de_35 e = outcome check_2a37d639f7de_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_35.context = .yes ∧ e.party check_2a37d639f7de_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_35.action = .yes ∧ qualification check_2a37d639f7de_35 e = .yes :=
  review_iff check_2a37d639f7de_35 e
example : tests check_2a37d639f7de_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十九条（节选）　邮政企业、快递企业应当建立快递运单实物及电子数据档案管理制度，采取有效技术措施确保用户信息安全。
适用语境与履行义务
-/
def check_2a37d639f7de_39 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "", "建立快递运单实物及电子数据档案管理制度，采取有效技术措施确保用户信息安全", .duty⟩
theorem rule_2a37d639f7de_39 (e : Evidence) :
    review check_2a37d639f7de_39 e = outcome check_2a37d639f7de_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_39.context = .yes ∧ e.party check_2a37d639f7de_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_39.action = .yes ∧ qualification check_2a37d639f7de_39 e = .yes :=
  review_iff check_2a37d639f7de_39 e
example : tests check_2a37d639f7de_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十条（节选）　对寄件人交寄的物品，经验视符合寄递要求后，应当在包装物上加盖或者粘贴验视标识。
适用语境与履行义务
-/
def check_2a37d639f7de_40 : Rule :=
  ⟨"对寄件人交寄的物品，经验视符合寄递要求后", "对寄件人交寄的物品，经验视符合寄递要求后", "", "在包装物上加盖或者粘贴验视标识", .duty⟩
theorem rule_2a37d639f7de_40 (e : Evidence) :
    review check_2a37d639f7de_40 e = outcome check_2a37d639f7de_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_40.context = .yes ∧ e.party check_2a37d639f7de_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_40.action = .yes ∧ qualification check_2a37d639f7de_40 e = .yes :=
  review_iff check_2a37d639f7de_40 e
example : tests check_2a37d639f7de_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十五条（节选）　发生重大服务阻断时，邮政企业、快递企业应当在二十四小时内向所在地邮政管理机构报告，并向社会公告。
适用语境与履行义务
-/
def check_2a37d639f7de_45 : Rule :=
  ⟨"发生重大服务阻断时", "邮政企业、快递企业", "", "在二十四小时内向所在地邮政管理机构报告，并向社会公告", .duty⟩
theorem rule_2a37d639f7de_45 (e : Evidence) :
    review check_2a37d639f7de_45 e = outcome check_2a37d639f7de_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a37d639f7de_45.context = .yes ∧ e.party check_2a37d639f7de_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a37d639f7de_45.action = .yes ∧ qualification check_2a37d639f7de_45 e = .yes :=
  review_iff check_2a37d639f7de_45 e
example : tests check_2a37d639f7de_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十二条（节选）　出售、收购自治区重点保护野生植物的批准文件应当载明野生植物的物种名称或者亚种名、数量、期限、地点以及获取方式、来源等内容。
适用语境与履行义务
-/
def check_e2f21b789202_22 : Rule :=
  ⟨"出售、收购自治区重点保护野生植物的批准文件", "出售、收购自治区重点保护野生植物的批准文件", "", "载明野生植物的物种名称或者亚种名、数量、期限、地点以及获取方式、来源等内容", .duty⟩
theorem rule_e2f21b789202_22 (e : Evidence) :
    review check_e2f21b789202_22 e = outcome check_e2f21b789202_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f21b789202_22.context = .yes ∧ e.party check_e2f21b789202_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f21b789202_22.action = .yes ∧ qualification check_e2f21b789202_22 e = .yes :=
  review_iff check_e2f21b789202_22 e
example : tests check_e2f21b789202_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十三条（节选）　县级以上人民政府野生植物行政主管部门，应当对采集、出售、收购国家和自治区重点保护野生植物的活动加强监督检查。
适用语境与履行义务
-/
def check_e2f21b789202_23 : Rule :=
  ⟨"县级以上人民政府野生植物行政主管部门", "县级以上人民政府野生植物行政主管部门", "", "对采集、出售、收购国家和自治区重点保护野生植物的活动加强监督检查", .duty⟩
theorem rule_e2f21b789202_23 (e : Evidence) :
    review check_e2f21b789202_23 e = outcome check_e2f21b789202_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f21b789202_23.context = .yes ∧ e.party check_e2f21b789202_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f21b789202_23.action = .yes ∧ qualification check_e2f21b789202_23 e = .yes :=
  review_iff check_e2f21b789202_23 e
example : tests check_e2f21b789202_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第六条（节选）　铁路建设、运输、设备制造维修单位应当加强安全管理，落实安全生产主体责任，建立健全全员安全生产责任制和安全生产规章制度，保障铁路安全。
适用语境与履行义务
-/
def check_4dbc59060259_6 : Rule :=
  ⟨"铁路建设、运输、设备制造维修单位", "铁路建设、运输、设备制造维修单位", "", "加强安全管理，落实安全生产主体责任，建立健全全员安全生产责任制和安全生产规章制度，保障铁路安全", .duty⟩
theorem rule_4dbc59060259_6 (e : Evidence) :
    review check_4dbc59060259_6 e = outcome check_4dbc59060259_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_6.context = .yes ∧ e.party check_4dbc59060259_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_6.action = .yes ∧ qualification check_4dbc59060259_6 e = .yes :=
  review_iff check_4dbc59060259_6 e
example : tests check_4dbc59060259_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十一条（节选）　铁路线路两侧各500米范围内的废品收购站、简易房、露天垃圾场、农田等场地，所有权人、管理人或者使用人应当及时采取清理或者加固等措施，防止彩钢瓦、树脂瓦、防尘网、塑料薄膜、滴灌带等飘浮物、轻质物体危及铁路安全。
适用语境与履行义务
-/
def check_4dbc59060259_21 : Rule :=
  ⟨"铁路线路两侧各500米范围内的废品收购站、简易房、露天垃圾场、农田等场地", "所有权人、管理人或者使用人", "", "及时采取清理或者加固等措施，防止彩钢瓦、树脂瓦、防尘网、塑料薄膜、滴灌带等飘浮物、轻质物体危及铁路安全", .duty⟩
theorem rule_4dbc59060259_21 (e : Evidence) :
    review check_4dbc59060259_21 e = outcome check_4dbc59060259_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_21.context = .yes ∧ e.party check_4dbc59060259_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_21.action = .yes ∧ qualification check_4dbc59060259_21 e = .yes :=
  review_iff check_4dbc59060259_21 e
example : tests check_4dbc59060259_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十五条（节选）　铁路运输企业应当对铁路沿线易发生大风、极寒、洪涝、泥石流、地震等自然灾害的区段进行风险研判，采取减速、停运等避险措施，确保铁路运输安全，并做好滞留旅客安抚等工作，及时报告所在地人民政府。
适用语境与履行义务
-/
def check_4dbc59060259_35 : Rule :=
  ⟨"铁路运输企业", "铁路运输企业", "", "对铁路沿线易发生大风、极寒、洪涝、泥石流、地震等自然灾害的区段进行风险研判，采取减速、停运等避险措施，确保铁路运输安全，并做好滞留旅客安抚等工作，及时报告所在地人民政府", .duty⟩
theorem rule_4dbc59060259_35 (e : Evidence) :
    review check_4dbc59060259_35 e = outcome check_4dbc59060259_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_35.context = .yes ∧ e.party check_4dbc59060259_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_35.action = .yes ∧ qualification check_4dbc59060259_35 e = .yes :=
  review_iff check_4dbc59060259_35 e
example : tests check_4dbc59060259_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第五条（节选）　自治区人民政府应当加强网络信息安全工作。
适用语境与履行义务
-/
def check_9f36dea8153e_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "加强网络信息安全工作", .duty⟩
theorem rule_9f36dea8153e_5 (e : Evidence) :
    review check_9f36dea8153e_5 e = outcome check_9f36dea8153e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f36dea8153e_5.context = .yes ∧ e.party check_9f36dea8153e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f36dea8153e_5.action = .yes ∧ qualification check_9f36dea8153e_5 e = .yes :=
  review_iff check_9f36dea8153e_5 e
example : tests check_9f36dea8153e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第九条（节选）　信息网络服务提供者应当健全内容审核制度、落实安全技术保护措施，接受社会监督，畅通网络举报受理渠道，及时处理公众举报的违法和不良信息。
适用语境与履行义务
-/
def check_9f36dea8153e_9 : Rule :=
  ⟨"信息网络服务提供者", "信息网络服务提供者", "", "健全内容审核制度、落实安全技术保护措施，接受社会监督，畅通网络举报受理渠道，及时处理公众举报的违法和不良信息", .duty⟩
theorem rule_9f36dea8153e_9 (e : Evidence) :
    review check_9f36dea8153e_9 e = outcome check_9f36dea8153e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f36dea8153e_9.context = .yes ∧ e.party check_9f36dea8153e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f36dea8153e_9.action = .yes ∧ qualification check_9f36dea8153e_9 e = .yes :=
  review_iff check_9f36dea8153e_9 e
example : tests check_9f36dea8153e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第六条（节选）　县级以上人民政府应当加强劳动关系协调工作，将用人单位建立集体协商制度情况纳入当地经济社会发展规划和政府及其有关部门目标责任考核体系，采取措施推进用人单位与职工开展集体协商，及时研究解决集体协商中的重大问题，构建新时代和谐劳动关系。
适用语境与履行义务
-/
def check_505ecf508649_6 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强劳动关系协调工作，将用人单位建立集体协商制度情况纳入当地经济社会发展规划和政府及其有关部门目标责任考核体系，采取措施推进用人单位与职工开展集体协商，及时研究解决集体协商中的重大问题，构建新时代和谐劳动关系", .duty⟩
theorem rule_505ecf508649_6 (e : Evidence) :
    review check_505ecf508649_6 e = outcome check_505ecf508649_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_505ecf508649_6.context = .yes ∧ e.party check_505ecf508649_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_505ecf508649_6.action = .yes ∧ qualification check_505ecf508649_6 e = .yes :=
  review_iff check_505ecf508649_6 e
example : tests check_505ecf508649_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十五条（节选）　职工方和用人单位协商代表应当共同确定一名非协商代表人员担任协商会议记录员。
限定方式与履行义务
-/
def check_505ecf508649_15 : Rule :=
  ⟨"职工方和用人单位协商代表", "职工方和用人单位协商代表", "共同", "确定一名非协商代表人员担任协商会议记录员", .duty⟩
theorem rule_505ecf508649_15 (e : Evidence) :
    review check_505ecf508649_15 e = outcome check_505ecf508649_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_505ecf508649_15.context = .yes ∧ e.party check_505ecf508649_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_505ecf508649_15.action = .yes ∧ qualification check_505ecf508649_15 e = .yes :=
  review_iff check_505ecf508649_15 e
example : tests check_505ecf508649_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十六条（节选）　集体合同期满前三个月内，双方应当依照本条例规定的程序重新启动集体协商。
适用语境与履行义务
-/
def check_505ecf508649_36 : Rule :=
  ⟨"集体合同期满前三个月内", "双方", "", "依照本条例规定的程序重新启动集体协商", .duty⟩
theorem rule_505ecf508649_36 (e : Evidence) :
    review check_505ecf508649_36 e = outcome check_505ecf508649_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_505ecf508649_36.context = .yes ∧ e.party check_505ecf508649_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_505ecf508649_36.action = .yes ∧ qualification check_505ecf508649_36 e = .yes :=
  review_iff check_505ecf508649_36 e
example : tests check_505ecf508649_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第四条（节选）　企业劳动者有权依照《工会法》和《中国工会章程》的规定，组建和参加工会，开展工会活动。
适用语境与行使权利
-/
def check_f13fb516ab1d_4 : Rule :=
  ⟨"企业劳动者", "企业劳动者", "", "依照《工会法》和《中国工会章程》的规定，组建和参加工会，开展工会活动", .right⟩
theorem rule_f13fb516ab1d_4 (e : Evidence) :
    review check_f13fb516ab1d_4 e = outcome check_f13fb516ab1d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_4.context = .yes ∧ e.party check_f13fb516ab1d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_4.action = .yes ∧ qualification check_f13fb516ab1d_4 e = .yes :=
  review_iff check_f13fb516ab1d_4 e
example : tests check_f13fb516ab1d_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十二条（节选）　劳动者因合法权益受到侵害依法申请调解、仲裁或提起诉讼时，工会应当支持和帮助。
适用语境与履行义务
-/
def check_f13fb516ab1d_12 : Rule :=
  ⟨"劳动者因合法权益受到侵害依法申请调解、仲裁或提起诉讼时", "工会", "", "支持和帮助", .duty⟩
theorem rule_f13fb516ab1d_12 (e : Evidence) :
    review check_f13fb516ab1d_12 e = outcome check_f13fb516ab1d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_12.context = .yes ∧ e.party check_f13fb516ab1d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_12.action = .yes ∧ qualification check_f13fb516ab1d_12 e = .yes :=
  review_iff check_f13fb516ab1d_12 e
example : tests check_f13fb516ab1d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十三条（节选）　集体合同草案应当提交劳动者代表大会或全体劳动者大会讨论决定。
适用语境与履行义务
-/
def check_f13fb516ab1d_13 : Rule :=
  ⟨"集体合同草案", "集体合同草案", "", "提交劳动者代表大会或全体劳动者大会讨论决定", .duty⟩
theorem rule_f13fb516ab1d_13 (e : Evidence) :
    review check_f13fb516ab1d_13 e = outcome check_f13fb516ab1d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_13.context = .yes ∧ e.party check_f13fb516ab1d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_13.action = .yes ∧ qualification check_f13fb516ab1d_13 e = .yes :=
  review_iff check_f13fb516ab1d_13 e
example : tests check_f13fb516ab1d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十五条（节选）　企业在研究决定劳动者工资调整、奖金分配、安全生产、劳动保护措施、奖惩办法、生活福利等方案时，应当通知工会和劳动者代表列席，听取工会的意见，取得工会合作。
适用语境与履行义务
-/
def check_f13fb516ab1d_15 : Rule :=
  ⟨"企业在研究决定劳动者工资调整、奖金分配、安全生产、劳动保护措施、奖惩办法、生活福利等方案时", "企业在研究决定劳动者工资调整、奖金分配、安全生产、劳动保护措施、奖惩办法、生活福利等方案时", "", "通知工会和劳动者代表列席，听取工会的意见，取得工会合作", .duty⟩
theorem rule_f13fb516ab1d_15 (e : Evidence) :
    review check_f13fb516ab1d_15 e = outcome check_f13fb516ab1d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_15.context = .yes ∧ e.party check_f13fb516ab1d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_15.action = .yes ∧ qualification check_f13fb516ab1d_15 e = .yes :=
  review_iff check_f13fb516ab1d_15 e
example : tests check_f13fb516ab1d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十一条（节选）　企业发生停工、怠工事件时，工会应当及时了解情况，会同有关部门与企业协商解决出现的问题，协助企业尽快恢复正常生产秩序。
适用语境与履行义务
-/
def check_f13fb516ab1d_21 : Rule :=
  ⟨"企业发生停工、怠工事件时", "工会", "", "及时了解情况，会同有关部门与企业协商解决出现的问题，协助企业尽快恢复正常生产秩序", .duty⟩
theorem rule_f13fb516ab1d_21 (e : Evidence) :
    review check_f13fb516ab1d_21 e = outcome check_f13fb516ab1d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_21.context = .yes ∧ e.party check_f13fb516ab1d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_21.action = .yes ∧ qualification check_f13fb516ab1d_21 e = .yes :=
  review_iff check_f13fb516ab1d_21 e
example : tests check_f13fb516ab1d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十二条（节选）　企业应当为工会提供必要的办公条件和活动场所。
适用语境与履行义务
-/
def check_f13fb516ab1d_22 : Rule :=
  ⟨"企业", "企业", "", "为工会提供必要的办公条件和活动场所", .duty⟩
theorem rule_f13fb516ab1d_22 (e : Evidence) :
    review check_f13fb516ab1d_22 e = outcome check_f13fb516ab1d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_22.context = .yes ∧ e.party check_f13fb516ab1d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_22.action = .yes ∧ qualification check_f13fb516ab1d_22 e = .yes :=
  review_iff check_f13fb516ab1d_22 e
example : tests check_f13fb516ab1d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十三条（节选）　企业应当按照本企业上月全部员工工资总额的２％向本企业工会拨交工会经费。
适用语境与履行义务
-/
def check_f13fb516ab1d_23 : Rule :=
  ⟨"企业", "企业", "", "按照本企业上月全部员工工资总额的２％向本企业工会拨交工会经费", .duty⟩
theorem rule_f13fb516ab1d_23 (e : Evidence) :
    review check_f13fb516ab1d_23 e = outcome check_f13fb516ab1d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_23.context = .yes ∧ e.party check_f13fb516ab1d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_23.action = .yes ∧ qualification check_f13fb516ab1d_23 e = .yes :=
  review_iff check_f13fb516ab1d_23 e
example : tests check_f13fb516ab1d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十四条（节选）　企业工会的财产和经费受法律保护，任何单位和个人不得侵占或挪用。
适用语境与禁止行为
-/
def check_f13fb516ab1d_24 : Rule :=
  ⟨"企业工会的财产和经费受法律保护", "任何单位和个人", "", "侵占或挪用", .ban⟩
theorem rule_f13fb516ab1d_24 (e : Evidence) :
    review check_f13fb516ab1d_24 e = outcome check_f13fb516ab1d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_24.context = .yes ∧ e.party check_f13fb516ab1d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_24.action = .yes ∧ qualification check_f13fb516ab1d_24 e = .yes :=
  review_iff check_f13fb516ab1d_24 e
example : tests check_f13fb516ab1d_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十七条（节选）　企业监事会应当有工会代表参加。
适用语境与履行义务
-/
def check_f13fb516ab1d_27 : Rule :=
  ⟨"企业监事会", "企业监事会", "", "有工会代表参加", .duty⟩
theorem rule_f13fb516ab1d_27 (e : Evidence) :
    review check_f13fb516ab1d_27 e = outcome check_f13fb516ab1d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_27.context = .yes ∧ e.party check_f13fb516ab1d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_27.action = .yes ∧ qualification check_f13fb516ab1d_27 e = .yes :=
  review_iff check_f13fb516ab1d_27 e
example : tests check_f13fb516ab1d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第二条（节选）　县级以上人民政府应当建立健全预防中小学生溺水部门协同机制和监测网络体系，明确行政区域内开放水域的责任单位与责任人，协调解决预防中小学生溺水工作的有关问题。
适用语境与履行义务
-/
def check_298db472d5aa_2 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全预防中小学生溺水部门协同机制和监测网络体系，明确行政区域内开放水域的责任单位与责任人，协调解决预防中小学生溺水工作的有关问题", .duty⟩
theorem rule_298db472d5aa_2 (e : Evidence) :
    review check_298db472d5aa_2 e = outcome check_298db472d5aa_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_298db472d5aa_2.context = .yes ∧ e.party check_298db472d5aa_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298db472d5aa_2.action = .yes ∧ qualification check_298db472d5aa_2 e = .yes :=
  review_iff check_298db472d5aa_2 e
example : tests check_298db472d5aa_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第三条（节选）　教育行政部门应当健全中小学生安全教育管理制度，指导督促中小学校落实在校期间预防溺水主体责任，普及预防溺水安全知识，完善预防中小学生溺水家校安全联系机制。
适用语境与履行义务
-/
def check_298db472d5aa_3 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "健全中小学生安全教育管理制度，指导督促中小学校落实在校期间预防溺水主体责任，普及预防溺水安全知识，完善预防中小学生溺水家校安全联系机制", .duty⟩
theorem rule_298db472d5aa_3 (e : Evidence) :
    review check_298db472d5aa_3 e = outcome check_298db472d5aa_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_298db472d5aa_3.context = .yes ∧ e.party check_298db472d5aa_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298db472d5aa_3.action = .yes ∧ qualification check_298db472d5aa_3 e = .yes :=
  review_iff check_298db472d5aa_3 e
example : tests check_298db472d5aa_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十五条（节选）　网信、教育、新闻出版、共产主义青年团等有关单位和组织应当定期开展未成年人文明用网和防止网络沉迷的宣传教育。
适用语境与履行义务
-/
def check_6ebf0ceac28a_15 : Rule :=
  ⟨"网信、教育、新闻出版、共产主义青年团等有关单位和组织", "网信、教育、新闻出版、共产主义青年团等有关单位和组织", "", "定期开展未成年人文明用网和防止网络沉迷的宣传教育", .duty⟩
theorem rule_6ebf0ceac28a_15 (e : Evidence) :
    review check_6ebf0ceac28a_15 e = outcome check_6ebf0ceac28a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_15.context = .yes ∧ e.party check_6ebf0ceac28a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_15.action = .yes ∧ qualification check_6ebf0ceac28a_15 e = .yes :=
  review_iff check_6ebf0ceac28a_15 e
example : tests check_6ebf0ceac28a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十九条（节选）　经营者应当在显著位置设置不向未成年人销售烟、酒、彩票的标志，并注明举报方式。
适用语境与履行义务
-/
def check_6ebf0ceac28a_29 : Rule :=
  ⟨"经营者", "经营者", "", "在显著位置设置不向未成年人销售烟、酒、彩票的标志，并注明举报方式", .duty⟩
theorem rule_6ebf0ceac28a_29 (e : Evidence) :
    review check_6ebf0ceac28a_29 e = outcome check_6ebf0ceac28a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_29.context = .yes ∧ e.party check_6ebf0ceac28a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_29.action = .yes ∧ qualification check_6ebf0ceac28a_29 e = .yes :=
  review_iff check_6ebf0ceac28a_29 e
example : tests check_6ebf0ceac28a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十条（节选）　教育行政部门应当会同有关部门建立学生欺凌防控制度，并纳入学校年度考核评价。
适用语境与履行义务
-/
def check_6ebf0ceac28a_30 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "", "会同有关部门建立学生欺凌防控制度，并纳入学校年度考核评价", .duty⟩
theorem rule_6ebf0ceac28a_30 (e : Evidence) :
    review check_6ebf0ceac28a_30 e = outcome check_6ebf0ceac28a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_30.context = .yes ∧ e.party check_6ebf0ceac28a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_30.action = .yes ∧ qualification check_6ebf0ceac28a_30 e = .yes :=
  review_iff check_6ebf0ceac28a_30 e
example : tests check_6ebf0ceac28a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十五条（节选）　自治区人民政府应当至少确定一所专门学校按照分校区、分班级等方式设置专门场所，实施专门矫治教育。
适用语境与履行义务
-/
def check_6ebf0ceac28a_35 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "至少确定一所专门学校按照分校区、分班级等方式设置专门场所，实施专门矫治教育", .duty⟩
theorem rule_6ebf0ceac28a_35 (e : Evidence) :
    review check_6ebf0ceac28a_35 e = outcome check_6ebf0ceac28a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_35.context = .yes ∧ e.party check_6ebf0ceac28a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_35.action = .yes ∧ qualification check_6ebf0ceac28a_35 e = .yes :=
  review_iff check_6ebf0ceac28a_35 e
example : tests check_6ebf0ceac28a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十九条（节选）　专门学校（班级）应当与接受专门教育的未成年人的父母或者其他监护人加强联系，定期向其反馈未成年人的矫治和教育情况。
适用语境与履行义务
-/
def check_6ebf0ceac28a_39 : Rule :=
  ⟨"专门学校（班级）", "专门学校（班级）", "", "与接受专门教育的未成年人的父母或者其他监护人加强联系，定期向其反馈未成年人的矫治和教育情况", .duty⟩
theorem rule_6ebf0ceac28a_39 (e : Evidence) :
    review check_6ebf0ceac28a_39 e = outcome check_6ebf0ceac28a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_39.context = .yes ∧ e.party check_6ebf0ceac28a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_39.action = .yes ∧ qualification check_6ebf0ceac28a_39 e = .yes :=
  review_iff check_6ebf0ceac28a_39 e
example : tests check_6ebf0ceac28a_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十四条（节选）　接受专门教育、专门矫治教育、社区矫正、社会观护以及刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利，任何单位和个人不得歧视。
适用语境与禁止行为
-/
def check_6ebf0ceac28a_44 : Rule :=
  ⟨"接受专门教育、专门矫治教育、社区矫正、社会观护以及刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_6ebf0ceac28a_44 (e : Evidence) :
    review check_6ebf0ceac28a_44 e = outcome check_6ebf0ceac28a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ebf0ceac28a_44.context = .yes ∧ e.party check_6ebf0ceac28a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ebf0ceac28a_44.action = .yes ∧ qualification check_6ebf0ceac28a_44 e = .yes :=
  review_iff check_6ebf0ceac28a_44 e
example : tests check_6ebf0ceac28a_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第九条（节选）　任何组织或者个人有权举报食品小作坊、小餐饮店、小食杂店和食品摊贩的违法行为，依法向有关部门了解食品安全信息，对政府有关部门提出意见和建议。
适用语境与行使权利
-/
def check_60dd0b435128_9 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "举报食品小作坊、小餐饮店、小食杂店和食品摊贩的违法行为，依法向有关部门了解食品安全信息，对政府有关部门提出意见和建议", .right⟩
theorem rule_60dd0b435128_9 (e : Evidence) :
    review check_60dd0b435128_9 e = outcome check_60dd0b435128_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_9.context = .yes ∧ e.party check_60dd0b435128_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_9.action = .yes ∧ qualification check_60dd0b435128_9 e = .yes :=
  review_iff check_60dd0b435128_9 e
example : tests check_60dd0b435128_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十五条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩应当在其生产经营场所显著位置张贴、悬挂营业执照、登记证或者备案卡、从业人员健康证明，接受社会监督。
适用语境与履行义务
-/
def check_60dd0b435128_15 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩", "食品小作坊、小餐饮店、小食杂店和食品摊贩", "", "在其生产经营场所显著位置张贴、悬挂营业执照、登记证或者备案卡、从业人员健康证明，接受社会监督", .duty⟩
theorem rule_60dd0b435128_15 (e : Evidence) :
    review check_60dd0b435128_15 e = outcome check_60dd0b435128_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_15.context = .yes ∧ e.party check_60dd0b435128_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_15.action = .yes ∧ qualification check_60dd0b435128_15 e = .yes :=
  review_iff check_60dd0b435128_15 e
example : tests check_60dd0b435128_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十六条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩采购食品原料、食品添加剂或者食品相关产品时，应当查验供货方许可证、产品合格证明或者其他合格证明，并索要票据或者相关凭证。
适用语境与履行义务
-/
def check_60dd0b435128_16 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩采购食品原料、食品添加剂或者食品相关产品时", "食品小作坊、小餐饮店、小食杂店和食品摊贩采购食品原料、食品添加剂或者食品相关产品时", "", "查验供货方许可证、产品合格证明或者其他合格证明，并索要票据或者相关凭证", .duty⟩
theorem rule_60dd0b435128_16 (e : Evidence) :
    review check_60dd0b435128_16 e = outcome check_60dd0b435128_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_16.context = .yes ∧ e.party check_60dd0b435128_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_16.action = .yes ∧ qualification check_60dd0b435128_16 e = .yes :=
  review_iff check_60dd0b435128_16 e
example : tests check_60dd0b435128_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十五条（节选）　食品小作坊生产的预包装食品应当标注产品名称、配料、食品小作坊名称、生产地址、生产日期、保质期、净含量规格、登记证编号、保存条件、联系方式等基本信息。
适用语境与履行义务
-/
def check_60dd0b435128_25 : Rule :=
  ⟨"食品小作坊生产的预包装食品", "食品小作坊生产的预包装食品", "", "标注产品名称、配料、食品小作坊名称、生产地址、生产日期、保质期、净含量规格、登记证编号、保存条件、联系方式等基本信息", .duty⟩
theorem rule_60dd0b435128_25 (e : Evidence) :
    review check_60dd0b435128_25 e = outcome check_60dd0b435128_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_25.context = .yes ∧ e.party check_60dd0b435128_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_25.action = .yes ∧ qualification check_60dd0b435128_25 e = .yes :=
  review_iff check_60dd0b435128_25 e
example : tests check_60dd0b435128_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十六条（节选）　高速公路附属设施应当按照高速公路基本建设程序以及相关技术规范，与高速公路项目主体工程同步设计、同步建设、同步投入使用。
适用语境与履行义务
-/
def check_da3c012ad40b_16 : Rule :=
  ⟨"高速公路附属设施", "高速公路附属设施", "", "按照高速公路基本建设程序以及相关技术规范，与高速公路项目主体工程同步设计、同步建设、同步投入使用", .duty⟩
theorem rule_da3c012ad40b_16 (e : Evidence) :
    review check_da3c012ad40b_16 e = outcome check_da3c012ad40b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_16.context = .yes ∧ e.party check_da3c012ad40b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_16.action = .yes ∧ qualification check_da3c012ad40b_16 e = .yes :=
  review_iff check_da3c012ad40b_16 e
example : tests check_da3c012ad40b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十一条（节选）　自治区交通运输综合行政执法机构应当按照有关规定在高速公路收费站区、服务区等场所对未经许可从事道路运输经营、违反道路运输或者机动车维修经营管理有关规定等违法行为，以及营运车辆和相关从业人员进行监督检查。
适用语境与履行义务
-/
def check_da3c012ad40b_41 : Rule :=
  ⟨"自治区交通运输综合行政执法机构", "自治区交通运输综合行政执法机构", "", "按照有关规定在高速公路收费站区、服务区等场所对未经许可从事道路运输经营、违反道路运输或者机动车维修经营管理有关规定等违法行为，以及营运车辆和相关从业人员进行监督检查", .duty⟩
theorem rule_da3c012ad40b_41 (e : Evidence) :
    review check_da3c012ad40b_41 e = outcome check_da3c012ad40b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_41.context = .yes ∧ e.party check_da3c012ad40b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_41.action = .yes ∧ qualification check_da3c012ad40b_41 e = .yes :=
  review_iff check_da3c012ad40b_41 e
example : tests check_da3c012ad40b_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十三条（节选）　对高速公路及其附属设施造成损坏的单位和个人，应当及时报告自治区交通运输综合行政执法机构并接受调查处理。
限定方式与履行义务
-/
def check_da3c012ad40b_43 : Rule :=
  ⟨"对高速公路及其附属设施造成损坏的单位和个人", "对高速公路及其附属设施造成损坏的单位和个人", "及时", "报告自治区交通运输综合行政执法机构并接受调查处理", .duty⟩
theorem rule_da3c012ad40b_43 (e : Evidence) :
    review check_da3c012ad40b_43 e = outcome check_da3c012ad40b_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_43.context = .yes ∧ e.party check_da3c012ad40b_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_43.action = .yes ∧ qualification check_da3c012ad40b_43 e = .yes :=
  review_iff check_da3c012ad40b_43 e
example : tests check_da3c012ad40b_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十一条（节选）　任何单位和个人不得擅自关停高速公路服务区、互通出入口。
适用语境与禁止行为
-/
def check_da3c012ad40b_51 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "擅自关停高速公路服务区、互通出入口", .ban⟩
theorem rule_da3c012ad40b_51 (e : Evidence) :
    review check_da3c012ad40b_51 e = outcome check_da3c012ad40b_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_51.context = .yes ∧ e.party check_da3c012ad40b_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_51.action = .yes ∧ qualification check_da3c012ad40b_51 e = .yes :=
  review_iff check_da3c012ad40b_51 e
example : tests check_da3c012ad40b_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十三条（节选）　高速公路监测系统以及设施设备应当符合国家标准和行业技术要求，并遵循科学布局、全面覆盖、智能高效的原则。
适用语境与履行义务
-/
def check_da3c012ad40b_53 : Rule :=
  ⟨"高速公路监测系统以及设施设备", "高速公路监测系统以及设施设备", "", "符合国家标准和行业技术要求，并遵循科学布局、全面覆盖、智能高效的原则", .duty⟩
theorem rule_da3c012ad40b_53 (e : Evidence) :
    review check_da3c012ad40b_53 e = outcome check_da3c012ad40b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_53.context = .yes ∧ e.party check_da3c012ad40b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_53.action = .yes ∧ qualification check_da3c012ad40b_53 e = .yes :=
  review_iff check_da3c012ad40b_53 e
example : tests check_da3c012ad40b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十一条（节选）　管委会应当建立健全知识产权应用和保护机制，设立专利资助资金，用于资助开发区内企业事业单位及个人开展科技创新、申请专利及实施专利。
适用语境与履行义务
-/
def check_5e04ada246c0_21 : Rule :=
  ⟨"管委会", "管委会", "", "建立健全知识产权应用和保护机制，设立专利资助资金，用于资助开发区内企业事业单位及个人开展科技创新、申请专利及实施专利", .duty⟩
theorem rule_5e04ada246c0_21 (e : Evidence) :
    review check_5e04ada246c0_21 e = outcome check_5e04ada246c0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e04ada246c0_21.context = .yes ∧ e.party check_5e04ada246c0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e04ada246c0_21.action = .yes ∧ qualification check_5e04ada246c0_21 e = .yes :=
  review_iff check_5e04ada246c0_21 e
example : tests check_5e04ada246c0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
