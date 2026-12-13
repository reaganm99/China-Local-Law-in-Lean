import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第十条（节选）　地区人大工委在省人大常委会领导下，根据省人大常委会的工作计划和安排部署，结合本地区情况，承担以下具体工作：（一）检查监督宪法、法律、法规以及上级人民代表大会及其常务委员会的决议、决定在本地区的遵守和执行情况；（二）听取和审议本地区政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目的报告；（三）听取和审议本地区国民经济和社会发展规划纲要、计划，预算、决算、政府债务管理情况的报告，监督审计查出问题整改情况；（四）听取和审议地区行政公署、地区中级人民法院、地区检察分院的专项工作报告，组织执法检查，开展专题询问等；受理人民群众对上述机关和国家工作人员的申诉和意见；（五）听取和审议地区行政公署关于国有资产管理情况的报告；（六）听取和审议地区行政公署关于年度环境状况和环境保护目标完成情况的报告；（七）对地区行政公署、地区监察委员会、地区中级人民法院、地区检察分院制定的规范性文件进行备案审查；听取和审议备案审查工作情况报告；（八）对本地区的县级人民代表大会及其常务委员会不适当的决议，对地区行政公署不适当的决定、命令，提出撤销的意见；（九）联系本地区的全国人民代表大会代表和省人民代表大会代表，建立联系人大代表工作机制，支持和保障代表依法履职，扩大代表对各项工作的参与，充分发挥代表作用；（十）依法开展代表建议、批评和意见办理工作；（十一）指导本地区的县、乡两级人民代表大会的选举工作；（十二）指导本地区的县级人民代表大会常务委员会工作，加强联系，交流情况；（十三）办理法律和地方性法规草案征求意见工作；（十四）向省人大常委会提出立法建议；（十五）省人大常委会交办的其他工作。
列举事项的分项归属
-/
def check_4327833460a0_10 : Rule :=
  ⟨"地区人大工委在省人大常委会领导下，根据省人大常委会的工作计划和安排部署，结合本地区情况，承担以下具体工作：", .candidate, ["检查监督宪法、法律、法规以及上级人民代表大会及其常务委员会的决议、决定在本地区的遵守和执行情况", "听取和审议本地区政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目的报告", "听取和审议本地区国民经济和社会发展规划纲要、计划，预算、决算、政府债务管理情况的报告，监督审计查出问题整改情况", "听取和审议地区行政公署、地区中级人民法院、地区检察分院的专项工作报告，组织执法检查，开展专题询问等；受理人民群众对上述机关和国家工作人员的申诉和意见", "听取和审议地区行政公署关于国有资产管理情况的报告", "听取和审议地区行政公署关于年度环境状况和环境保护目标完成情况的报告", "对地区行政公署、地区监察委员会、地区中级人民法院、地区检察分院制定的规范性文件进行备案审查；听取和审议备案审查工作情况报告", "对本地区的县级人民代表大会及其常务委员会不适当的决议，对地区行政公署不适当的决定、命令，提出撤销的意见", "联系本地区的全国人民代表大会代表和省人民代表大会代表，建立联系人大代表工作机制，支持和保障代表依法履职，扩大代表对各项工作的参与，充分发挥代表作用", "依法开展代表建议、批评和意见办理工作", "指导本地区的县、乡两级人民代表大会的选举工作", "指导本地区的县级人民代表大会常务委员会工作，加强联系，交流情况", "办理法律和地方性法规草案征求意见工作", "向省人大常委会提出立法建议", "省人大常委会交办的其他工作"]⟩
theorem rule_4327833460a0_10 (e : Evidence) :
    confirmed check_4327833460a0_10 e = true ↔ e.sameCase = true ∧ e.common check_4327833460a0_10.head = .yes ∧
      (∃ s ∈ check_4327833460a0_10.items, matched check_4327833460a0_10 e s = true) ∧
      (requiresAll check_4327833460a0_10.mode = true → ∀ s ∈ check_4327833460a0_10.items, accounted check_4327833460a0_10 e s = true) :=
  confirmed_iff check_4327833460a0_10 e
set_option maxRecDepth 4096 in
example : tests check_4327833460a0_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第二十条（节选）　职工代表的权利：（一）有选举权和被选举权；（二）参加职工代表大会，行使审议和表决、评议和质询等与职工代表大会有关的职权；（三）职工代表因参加职工代表大会或者经本单位同意参加其他与行使职工代表职权有关的活动而占用工作时间的，其工资福利和其他待遇不受影响。
列举事项的分项归属
-/
def check_6093593b1cdf_20 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["有选举权和被选举权", "参加职工代表大会，行使审议和表决、评议和质询等与职工代表大会有关的职权", "职工代表因参加职工代表大会或者经本单位同意参加其他与行使职工代表职权有关的活动而占用工作时间的，其工资福利和其他待遇不受影响"]⟩
theorem rule_6093593b1cdf_20 (e : Evidence) :
    confirmed check_6093593b1cdf_20 e = true ↔ e.sameCase = true ∧ e.common check_6093593b1cdf_20.head = .yes ∧
      (∃ s ∈ check_6093593b1cdf_20.items, matched check_6093593b1cdf_20 e s = true) ∧
      (requiresAll check_6093593b1cdf_20.mode = true → ∀ s ∈ check_6093593b1cdf_20.items, accounted check_6093593b1cdf_20 e s = true) :=
  confirmed_iff check_6093593b1cdf_20 e
set_option maxRecDepth 4096 in
example : tests check_6093593b1cdf_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第十七条（节选）　下列事项由业主共同决定：（一）制定和修改业主大会议事规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会成员，决定每届业主委员会任期；（四）选聘和解聘物业服务人；（五）使用维修资金；（六）筹集维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分的用途或者利用共有部分从事经营活动；（九）确定和调整物业服务方式、服务内容、服务标准以及物业服务收费方案；（十）审查业主委员会工作报告、收支预算决算报告；（十一）业主大会、业主委员会工作经费的筹集、管理和使用，业主委员会成员工作补贴以及聘用专职人员数量和薪酬的来源、支付标准；（十二）改变或者撤销业主委员会不适当的决定；（十三）有关共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_e2ed5c52b1e0_17 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改业主大会议事规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会成员，决定每届业主委员会任期", "选聘和解聘物业服务人", "使用维修资金", "筹集维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "确定和调整物业服务方式、服务内容、服务标准以及物业服务收费方案", "审查业主委员会工作报告、收支预算决算报告", "业主大会、业主委员会工作经费的筹集、管理和使用，业主委员会成员工作补贴以及聘用专职人员数量和薪酬的来源、支付标准", "改变或者撤销业主委员会不适当的决定", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_e2ed5c52b1e0_17 (e : Evidence) :
    confirmed check_e2ed5c52b1e0_17 e = true ↔ e.sameCase = true ∧ e.common check_e2ed5c52b1e0_17.head = .yes ∧
      (∃ s ∈ check_e2ed5c52b1e0_17.items, matched check_e2ed5c52b1e0_17 e s = true) ∧
      (requiresAll check_e2ed5c52b1e0_17.mode = true → ∀ s ∈ check_e2ed5c52b1e0_17.items, accounted check_e2ed5c52b1e0_17 e s = true) :=
  confirmed_iff check_e2ed5c52b1e0_17 e
set_option maxRecDepth 4096 in
example : tests check_e2ed5c52b1e0_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第二十二条（节选）　招标者与投标者不得相互勾结，从事下列排挤竞争对手公平竞争的行为:（一）招标者在公开开标前，开启标书，并将投标情况告知其他投标者，或者协助投标者撤换标书，更改报价;（二）招标者向投标者泄露标底;（三）投标者与招标者商定，在招标投标时压低或者抬高标价，中标后再给投标者或者招标者额外补偿;（四）招标者预先内定中标者，在确定中标者时以此决定取舍;（五）招标者和投标者之间其他相互勾结招标投标行为。
列举禁令的行为命中
-/
def check_edfff2d48ad5_22 : Rule :=
  ⟨"招标者与投标者不得相互勾结，从事下列排挤竞争对手公平竞争的行为:", .prohibited, ["招标者在公开开标前，开启标书，并将投标情况告知其他投标者，或者协助投标者撤换标书，更改报价", "招标者向投标者泄露标底", "投标者与招标者商定，在招标投标时压低或者抬高标价，中标后再给投标者或者招标者额外补偿", "招标者预先内定中标者，在确定中标者时以此决定取舍", "招标者和投标者之间其他相互勾结招标投标行为"]⟩
theorem rule_edfff2d48ad5_22 (e : Evidence) :
    confirmed check_edfff2d48ad5_22 e = true ↔ e.sameCase = true ∧ e.common check_edfff2d48ad5_22.head = .yes ∧
      (∃ s ∈ check_edfff2d48ad5_22.items, matched check_edfff2d48ad5_22 e s = true) ∧
      (requiresAll check_edfff2d48ad5_22.mode = true → ∀ s ∈ check_edfff2d48ad5_22.items, accounted check_edfff2d48ad5_22 e s = true) :=
  confirmed_iff check_edfff2d48ad5_22 e
set_option maxRecDepth 4096 in
example : tests check_edfff2d48ad5_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十九条（节选）　申请《供热许可证》的基本条件：（一）具备法人资格；（二）具备建设单位或者产权单位提供的热源及供热设施、设备的建设审批手续和委托管理手续；（三）具有相应从业资格的供热技术人员和安全管理人员；（四）具有与其经营规模相适应的资金；（五）没有擅自停热或者弃管记录；（六）具备法律、法规规定的其他条件。
列举事项的分项归属
-/
def check_4e963ceef32e_19 : Rule :=
  ⟨"申请《供热许可证》的基本条件：", .candidate, ["具备法人资格", "具备建设单位或者产权单位提供的热源及供热设施、设备的建设审批手续和委托管理手续", "具有相应从业资格的供热技术人员和安全管理人员", "具有与其经营规模相适应的资金", "没有擅自停热或者弃管记录", "具备法律、法规规定的其他条件"]⟩
theorem rule_4e963ceef32e_19 (e : Evidence) :
    confirmed check_4e963ceef32e_19 e = true ↔ e.sameCase = true ∧ e.common check_4e963ceef32e_19.head = .yes ∧
      (∃ s ∈ check_4e963ceef32e_19.items, matched check_4e963ceef32e_19 e s = true) ∧
      (requiresAll check_4e963ceef32e_19.mode = true → ∀ s ∈ check_4e963ceef32e_19.items, accounted check_4e963ceef32e_19 e s = true) :=
  confirmed_iff check_4e963ceef32e_19 e
set_option maxRecDepth 4096 in
example : tests check_4e963ceef32e_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第七条（节选）　工程质量监督机构履行监督管理职责时，有权采取下列措施：（一）要求被检查单位提供有关建设工程质量的文件和资料；（二）进入被检查单位的施工现场进行检查；（三）发现有影响建设工程质量的问题时，责令改正；（四）依法查处违反有关建设工程质量法律、法规和规章的行为。
列举事项的分项归属
-/
def check_751d72f078e2_7 : Rule :=
  ⟨"工程质量监督机构履行监督管理职责时，有权采取下列措施：", .candidate, ["要求被检查单位提供有关建设工程质量的文件和资料", "进入被检查单位的施工现场进行检查", "发现有影响建设工程质量的问题时，责令改正", "依法查处违反有关建设工程质量法律、法规和规章的行为"]⟩
theorem rule_751d72f078e2_7 (e : Evidence) :
    confirmed check_751d72f078e2_7 e = true ↔ e.sameCase = true ∧ e.common check_751d72f078e2_7.head = .yes ∧
      (∃ s ∈ check_751d72f078e2_7.items, matched check_751d72f078e2_7 e s = true) ∧
      (requiresAll check_751d72f078e2_7.mode = true → ∀ s ∈ check_751d72f078e2_7.items, accounted check_751d72f078e2_7 e s = true) :=
  confirmed_iff check_751d72f078e2_7 e
set_option maxRecDepth 4096 in
example : tests check_751d72f078e2_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第十六条（节选）　县级以上人民政府可以委托本级教育督导机构对下一级人民政府实施教育督导，包括下列事项：（一）贯彻执行教育法律、法规、规章以及党和国家教育方针、政策，落实教育优先发展、依法治理情况；（二）制定和实施教育发展规划，统筹推进各级各类教育协调发展情况；（三）统筹职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇情况；（四）促进教育公平，推进义务教育优质均衡发展，缩小城乡、区域、校际教育水平差距情况；（五）树立正确的教育政绩观，推行学校评价工作，纠正片面追求升学率倾向情况；（六）重视学校思想政治教育，加强共青团和少先队工作，坚持教育与生产劳动、社会实践相结合情况；（七）确保不同群体适龄儿童平等接受义务教育，加强教育扶贫和控辍保学，保障随迁子女、留守儿童、无人抚养儿童受教育情况；（八）教育经费的投入、管理与使用情况；（九）教学和生活设施设备的配备、使用以及校舍、设施的安全和维护等教育条件的保障情况；（十）开展校外培训机构治理，减轻义务教育阶段学生校外培训负担情况；（十一）安全、卫生、食品监督管理工作落实情况；（十二）重大教育工程项目实施情况；（十三）解决教育突出问题，处置教育群体性事件，建立风险防控体系情况；（十四）校长、教师队伍建设以及待遇保障情况；（十五）协调推进学校教育、社会教育、家庭教育情况；（十六）法律、法规、规章以及党和国家教育方针、政策规定的其他事项。
列举事项的分项归属
-/
def check_48947e66ee34_16 : Rule :=
  ⟨"县级以上人民政府可以委托本级教育督导机构对下一级人民政府实施教育督导，包括下列事项：", .candidate, ["贯彻执行教育法律、法规、规章以及党和国家教育方针、政策，落实教育优先发展、依法治理情况", "制定和实施教育发展规划，统筹推进各级各类教育协调发展情况", "统筹职业教育、高等教育、继续教育协同创新，推进职普融通、产教融合、科教融汇情况", "促进教育公平，推进义务教育优质均衡发展，缩小城乡、区域、校际教育水平差距情况", "树立正确的教育政绩观，推行学校评价工作，纠正片面追求升学率倾向情况", "重视学校思想政治教育，加强共青团和少先队工作，坚持教育与生产劳动、社会实践相结合情况", "确保不同群体适龄儿童平等接受义务教育，加强教育扶贫和控辍保学，保障随迁子女、留守儿童、无人抚养儿童受教育情况", "教育经费的投入、管理与使用情况", "教学和生活设施设备的配备、使用以及校舍、设施的安全和维护等教育条件的保障情况", "开展校外培训机构治理，减轻义务教育阶段学生校外培训负担情况", "安全、卫生、食品监督管理工作落实情况", "重大教育工程项目实施情况", "解决教育突出问题，处置教育群体性事件，建立风险防控体系情况", "校长、教师队伍建设以及待遇保障情况", "协调推进学校教育、社会教育、家庭教育情况", "法律、法规、规章以及党和国家教育方针、政策规定的其他事项"]⟩
theorem rule_48947e66ee34_16 (e : Evidence) :
    confirmed check_48947e66ee34_16 e = true ↔ e.sameCase = true ∧ e.common check_48947e66ee34_16.head = .yes ∧
      (∃ s ∈ check_48947e66ee34_16.items, matched check_48947e66ee34_16 e s = true) ∧
      (requiresAll check_48947e66ee34_16.mode = true → ∀ s ∈ check_48947e66ee34_16.items, accounted check_48947e66ee34_16 e s = true) :=
  confirmed_iff check_48947e66ee34_16 e
set_option maxRecDepth 4096 in
example : tests check_48947e66ee34_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十一条（节选）　爱国卫生监督员的职责:（一）开展本辖区爱国卫生的监督、检查和指导工作;（二）依法调查和参与处理违反本条例的行为。
职责清单中适用项目的记录
-/
def check_7ef417de5629_21 : Rule :=
  ⟨"爱国卫生监督员的职责:", .role, ["开展本辖区爱国卫生的监督、检查和指导工作", "依法调查和参与处理违反本条例的行为"]⟩
theorem rule_7ef417de5629_21 (e : Evidence) :
    confirmed check_7ef417de5629_21 e = true ↔ e.sameCase = true ∧ e.common check_7ef417de5629_21.head = .yes ∧
      (∃ s ∈ check_7ef417de5629_21.items, matched check_7ef417de5629_21 e s = true) ∧
      (requiresAll check_7ef417de5629_21.mode = true → ∀ s ∈ check_7ef417de5629_21.items, accounted check_7ef417de5629_21 e s = true) :=
  confirmed_iff check_7ef417de5629_21 e
set_option maxRecDepth 4096 in
example : tests check_7ef417de5629_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十二条（节选）　任何单位和个人与电力设施所有人或者其委托的管理人达成协议并采取安全措施后，方可实施下列行为：（一）在电力设施附属的输水、输油、输煤、供热、排灰、送气等管道保护区内取土、挖掘、堆放杂物；（二）利用架空电力线路杆塔架设通讯、广播、电视线路以及放置其他设施。
列举事项的分项归属
-/
def check_6609f2a8cf6b_32 : Rule :=
  ⟨"任何单位和个人与电力设施所有人或者其委托的管理人达成协议并采取安全措施后，方可实施下列行为：", .candidate, ["在电力设施附属的输水、输油、输煤、供热、排灰、送气等管道保护区内取土、挖掘、堆放杂物", "利用架空电力线路杆塔架设通讯、广播、电视线路以及放置其他设施"]⟩
theorem rule_6609f2a8cf6b_32 (e : Evidence) :
    confirmed check_6609f2a8cf6b_32 e = true ↔ e.sameCase = true ∧ e.common check_6609f2a8cf6b_32.head = .yes ∧
      (∃ s ∈ check_6609f2a8cf6b_32.items, matched check_6609f2a8cf6b_32 e s = true) ∧
      (requiresAll check_6609f2a8cf6b_32.mode = true → ∀ s ∈ check_6609f2a8cf6b_32.items, accounted check_6609f2a8cf6b_32 e s = true) :=
  confirmed_iff check_6609f2a8cf6b_32 e
set_option maxRecDepth 4096 in
example : tests check_6609f2a8cf6b_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第二十四条（节选）　行政执法人员不得以任何方式，有下列侵害企业合法权益或者影响公正执法的行为：（一）干涉企业的招投标；（二）干涉企业工程建设过程；（三）干涉企业采购；（四）干涉企业对各类合作者的自由选择；（五）以参股分红、合伙合作等方式向企业谋取利益；（六）向企业索取钱物、报销费用；（七）强制企业捐赠、赞助，购买指定商品、订阅报刊、刊登广告或者接受指定服务；（八）强制企业参加学会、协会、研究会等组织；（九）强制企业参加各类收费性质的会议、培训、考察、检查、评比等活动；（十）接受企业礼金、有价证券和支付凭证等各种形式的馈赠以及影响公正执法的有关活动安排；（十一）其他侵害企业合法权益或者影响公正执法的行为。
列举禁令的行为命中
-/
def check_ab04127999c6_24 : Rule :=
  ⟨"行政执法人员不得以任何方式，有下列侵害企业合法权益或者影响公正执法的行为：", .prohibited, ["干涉企业的招投标", "干涉企业工程建设过程", "干涉企业采购", "干涉企业对各类合作者的自由选择", "以参股分红、合伙合作等方式向企业谋取利益", "向企业索取钱物、报销费用", "强制企业捐赠、赞助，购买指定商品、订阅报刊、刊登广告或者接受指定服务", "强制企业参加学会、协会、研究会等组织", "强制企业参加各类收费性质的会议、培训、考察、检查、评比等活动", "接受企业礼金、有价证券和支付凭证等各种形式的馈赠以及影响公正执法的有关活动安排", "其他侵害企业合法权益或者影响公正执法的行为"]⟩
theorem rule_ab04127999c6_24 (e : Evidence) :
    confirmed check_ab04127999c6_24 e = true ↔ e.sameCase = true ∧ e.common check_ab04127999c6_24.head = .yes ∧
      (∃ s ∈ check_ab04127999c6_24.items, matched check_ab04127999c6_24 e s = true) ∧
      (requiresAll check_ab04127999c6_24.mode = true → ∀ s ∈ check_ab04127999c6_24.items, accounted check_ab04127999c6_24 e s = true) :=
  confirmed_iff check_ab04127999c6_24 e
set_option maxRecDepth 4096 in
example : tests check_ab04127999c6_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七条（节选）　下列事项不得设定行政许可：（一）法律、行政法规已经规定具体管理措施，但未设定行政许可的事项；（二）未使用政府性资金且依法不需要核准的企业投资事项；（三）企业或者其他组织的设立登记及其前置性许可事项；（四）应当由国家统一确定的公民、法人和其他组织的资格、资质事项；（五）公民、法人和其他组织能够自主决定，市场竞争机制能够有效调节，行业协会或者中介机构能够自律管理，以及行政机关采用技术标准、管理规范、事后监督等其他行政管理方式能够解决的事项；（六）法律、行政法规和国务院有关决定规定不得设定行政许可的其他事项。
列举禁令的行为命中
-/
def check_5c0b07f7e66c_7 : Rule :=
  ⟨"下列事项不得设定行政许可：", .prohibited, ["法律、行政法规已经规定具体管理措施，但未设定行政许可的事项", "未使用政府性资金且依法不需要核准的企业投资事项", "企业或者其他组织的设立登记及其前置性许可事项", "应当由国家统一确定的公民、法人和其他组织的资格、资质事项", "公民、法人和其他组织能够自主决定，市场竞争机制能够有效调节，行业协会或者中介机构能够自律管理，以及行政机关采用技术标准、管理规范、事后监督等其他行政管理方式能够解决的事项", "法律、行政法规和国务院有关决定规定不得设定行政许可的其他事项"]⟩
theorem rule_5c0b07f7e66c_7 (e : Evidence) :
    confirmed check_5c0b07f7e66c_7 e = true ↔ e.sameCase = true ∧ e.common check_5c0b07f7e66c_7.head = .yes ∧
      (∃ s ∈ check_5c0b07f7e66c_7.items, matched check_5c0b07f7e66c_7 e s = true) ∧
      (requiresAll check_5c0b07f7e66c_7.mode = true → ∀ s ∈ check_5c0b07f7e66c_7.items, accounted check_5c0b07f7e66c_7 e s = true) :=
  confirmed_iff check_5c0b07f7e66c_7 e
set_option maxRecDepth 4096 in
example : tests check_5c0b07f7e66c_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第十条（节选）　对依法设定的行政许可作出实施性规定的，不得规定下列内容：（一）改变上位法规定的实施范围；（二）增设违反上位法的办理条件；（三）增设违反上位法或者与申请事项无关的申报材料；（四）增设违反上位法的实施程序；（五）延长上位法规定的办理期限；（六）缩短上位法规定的有效期。
列举禁令的行为命中
-/
def check_5c0b07f7e66c_10 : Rule :=
  ⟨"对依法设定的行政许可作出实施性规定的，不得规定下列内容：", .prohibited, ["改变上位法规定的实施范围", "增设违反上位法的办理条件", "增设违反上位法或者与申请事项无关的申报材料", "增设违反上位法的实施程序", "延长上位法规定的办理期限", "缩短上位法规定的有效期"]⟩
theorem rule_5c0b07f7e66c_10 (e : Evidence) :
    confirmed check_5c0b07f7e66c_10 e = true ↔ e.sameCase = true ∧ e.common check_5c0b07f7e66c_10.head = .yes ∧
      (∃ s ∈ check_5c0b07f7e66c_10.items, matched check_5c0b07f7e66c_10 e s = true) ∧
      (requiresAll check_5c0b07f7e66c_10.mode = true → ∀ s ∈ check_5c0b07f7e66c_10.items, accounted check_5c0b07f7e66c_10 e s = true) :=
  confirmed_iff check_5c0b07f7e66c_10 e
set_option maxRecDepth 4096 in
example : tests check_5c0b07f7e66c_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
