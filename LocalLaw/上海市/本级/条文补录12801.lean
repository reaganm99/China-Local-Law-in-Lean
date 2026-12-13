import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第六条（节选）　符合本规定第五条的下列事项，可以作为代表议案提出，市人民代表大会主席团、专门委员会或者议案审查委员会应当作为代表议案处理：（一）制定、修改、废止以及解释本市地方性法规；（二）由市人民代表大会决定的关于宪法、法律、行政法规和地方性法规在本市实施中的重大问题；（三）由市人民代表大会对本级人民政府、监察委员会、人民法院和人民检察院的工作实施监督的事项；（四）由市人民代表大会作决议、决定的重大事项；（五）市人民代表大会职权范围内的其他事项。
列举事项的分项归属
-/
def check_8b14ba6289a5_6 : Rule :=
  ⟨"符合本规定第五条的下列事项，可以作为代表议案提出，市人民代表大会主席团、专门委员会或者议案审查委员会应当作为代表议案处理：", .candidate, ["制定、修改、废止以及解释本市地方性法规", "由市人民代表大会决定的关于宪法、法律、行政法规和地方性法规在本市实施中的重大问题", "由市人民代表大会对本级人民政府、监察委员会、人民法院和人民检察院的工作实施监督的事项", "由市人民代表大会作决议、决定的重大事项", "市人民代表大会职权范围内的其他事项"]⟩
theorem rule_8b14ba6289a5_6 (e : Evidence) :
    confirmed check_8b14ba6289a5_6 e = true ↔ e.sameCase = true ∧ e.common check_8b14ba6289a5_6.head = .yes ∧
      (∃ s ∈ check_8b14ba6289a5_6.items, matched check_8b14ba6289a5_6 e s = true) ∧
      (requiresAll check_8b14ba6289a5_6.mode = true → ∀ s ∈ check_8b14ba6289a5_6.items, accounted check_8b14ba6289a5_6 e s = true) :=
  confirmed_iff check_8b14ba6289a5_6 e
set_option maxRecDepth 4096 in
example : tests check_8b14ba6289a5_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第六条（节选）　主任会议研究处理常务委员会会议有关事项：（一）决定常务委员会每次会议的会期和日程；拟订会议议程草案，必要时提出调整会议议程的建议和决定暂不公开会议有关议程；（二）向常务委员会提出属于常务委员会职权范围内的议案以及根据工作需要，委托常务委员会的工作机构、办事机构起草议案草案并向常务委员会会议作说明；（三）对向常务委员会提出的议案和质询案，决定交由有关的专门委员会审议或者提请常务委员会全体会议审议；（四）听取有关专门委员会、工作委员会对提请常务委员会审议的议案和报告有关情况的汇报，听取常务委员会工作机构、办事机构对有关工作情况的汇报；（五）决定市人大常委会执法检查组的执法检查报告提请常务委员会审议；决定市人民政府、市监察委员会、市高级人民法院、市人民检察院的有关情况报告提请常务委员会审议；（六）听取市人民代表大会各专门委员会、常务委员会各工作委员会提出的关于下一级人民代表大会及其常务委员会不适当的决议、本级人民政府不适当的决定和命令的初步审查意见，决定提请常务委员会会议审议；（七）讨论市人民政府、市监察委员会、市高级人民法院、市人民检察院及有关专门法院提请常务委员会审议的人事事项，听取人事任免工作委员会的初步审议意见，决定提请常务委员会会议审议；（八）提出应由常务委员会主任、主任会议提请常务委员会审议的人事事项；（九）根据常务委员会会议审议情况，决定是否将议案和报告、决定草案、决议草案提请常务委员会全体会议表决，对暂不交付表决的，提出下一步处理意见；（十）委托专门委员会就有关问题开展调研询问；（十一）遇有特殊情况，决定常务委员会组成人员可以通过网络视频方式出席会议，可以调整会议列席人员范围；（十二）法律、法规规定的其他职责。
列举事项的分项归属
-/
def check_b6d160302ee2_6 : Rule :=
  ⟨"主任会议研究处理常务委员会会议有关事项：", .candidate, ["决定常务委员会每次会议的会期和日程；拟订会议议程草案，必要时提出调整会议议程的建议和决定暂不公开会议有关议程", "向常务委员会提出属于常务委员会职权范围内的议案以及根据工作需要，委托常务委员会的工作机构、办事机构起草议案草案并向常务委员会会议作说明", "对向常务委员会提出的议案和质询案，决定交由有关的专门委员会审议或者提请常务委员会全体会议审议", "听取有关专门委员会、工作委员会对提请常务委员会审议的议案和报告有关情况的汇报，听取常务委员会工作机构、办事机构对有关工作情况的汇报", "决定市人大常委会执法检查组的执法检查报告提请常务委员会审议；决定市人民政府、市监察委员会、市高级人民法院、市人民检察院的有关情况报告提请常务委员会审议", "听取市人民代表大会各专门委员会、常务委员会各工作委员会提出的关于下一级人民代表大会及其常务委员会不适当的决议、本级人民政府不适当的决定和命令的初步审查意见，决定提请常务委员会会议审议", "讨论市人民政府、市监察委员会、市高级人民法院、市人民检察院及有关专门法院提请常务委员会审议的人事事项，听取人事任免工作委员会的初步审议意见，决定提请常务委员会会议审议", "提出应由常务委员会主任、主任会议提请常务委员会审议的人事事项", "根据常务委员会会议审议情况，决定是否将议案和报告、决定草案、决议草案提请常务委员会全体会议表决，对暂不交付表决的，提出下一步处理意见", "委托专门委员会就有关问题开展调研询问", "遇有特殊情况，决定常务委员会组成人员可以通过网络视频方式出席会议，可以调整会议列席人员范围", "法律、法规规定的其他职责"]⟩
theorem rule_b6d160302ee2_6 (e : Evidence) :
    confirmed check_b6d160302ee2_6 e = true ↔ e.sameCase = true ∧ e.common check_b6d160302ee2_6.head = .yes ∧
      (∃ s ∈ check_b6d160302ee2_6.items, matched check_b6d160302ee2_6 e s = true) ∧
      (requiresAll check_b6d160302ee2_6.mode = true → ∀ s ∈ check_b6d160302ee2_6.items, accounted check_b6d160302ee2_6 e s = true) :=
  confirmed_iff check_b6d160302ee2_6 e
set_option maxRecDepth 4096 in
example : tests check_b6d160302ee2_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第七条（节选）　主任会议研究处理常务委员会其他重要日常工作：（一）通过常务委员会年度工作要点、立法计划、监督工作和讨论决定重大事项工作计划、代表工作计划、专项工作规划和工作规范性文件等；（二）指导和协调各专门委员会的日常工作；（三）组织常务委员会任命或者决定任命的部分国家工作人员的宪法宣誓仪式；（四）决定常务委员会办公厅和研究室副主任的任免；（五）法律、法规规定的其他职责和研究处理常务委员会其他重要日常工作。
列举事项的分项归属
-/
def check_b6d160302ee2_7 : Rule :=
  ⟨"主任会议研究处理常务委员会其他重要日常工作：", .candidate, ["通过常务委员会年度工作要点、立法计划、监督工作和讨论决定重大事项工作计划、代表工作计划、专项工作规划和工作规范性文件等", "指导和协调各专门委员会的日常工作", "组织常务委员会任命或者决定任命的部分国家工作人员的宪法宣誓仪式", "决定常务委员会办公厅和研究室副主任的任免", "法律、法规规定的其他职责和研究处理常务委员会其他重要日常工作"]⟩
theorem rule_b6d160302ee2_7 (e : Evidence) :
    confirmed check_b6d160302ee2_7 e = true ↔ e.sameCase = true ∧ e.common check_b6d160302ee2_7.head = .yes ∧
      (∃ s ∈ check_b6d160302ee2_7.items, matched check_b6d160302ee2_7 e s = true) ∧
      (requiresAll check_b6d160302ee2_7.mode = true → ∀ s ∈ check_b6d160302ee2_7.items, accounted check_b6d160302ee2_7 e s = true) :=
  confirmed_iff check_b6d160302ee2_7 e
set_option maxRecDepth 4096 in
example : tests check_b6d160302ee2_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第五条（节选）　人大街道工委根据区人大常委会的安排和交办，在街道辖区内办理以下监督、选举及其他工作：（一）协助组织区人民代表大会代表听取街道办事处和区其他国家机关派驻街道工作机构的工作报告，参加对街道办事处和区其他国家机关派驻街道工作机构工作的评议活动；（二）协助组织区人民代表大会代表对预算草案初步方案提出意见，听取预算执行情况、国有资产管理情况的报告；（三）协助组织区人民代表大会代表参加对法律、法规实施情况的执法检查；（四）协助组织区人民代表大会代表围绕经济社会发展和关系群众切身利益、社会普遍关注的重大问题，以及列入区人大常委会会议审议的议题，开展视察和专题调研，向区人大常委会提出意见和建议；（五）协助组织区人民代表大会代表对街道落实民生实事项目等重点工作情况进行监督；（六）协助做好区人民代表大会代表的选举、罢免和补选等工作；（七）区人大常委会安排和交办的其他工作。
列举事项的分项归属
-/
def check_6922a75821e5_5 : Rule :=
  ⟨"人大街道工委根据区人大常委会的安排和交办，在街道辖区内办理以下监督、选举及其他工作：", .candidate, ["协助组织区人民代表大会代表听取街道办事处和区其他国家机关派驻街道工作机构的工作报告，参加对街道办事处和区其他国家机关派驻街道工作机构工作的评议活动", "协助组织区人民代表大会代表对预算草案初步方案提出意见，听取预算执行情况、国有资产管理情况的报告", "协助组织区人民代表大会代表参加对法律、法规实施情况的执法检查", "协助组织区人民代表大会代表围绕经济社会发展和关系群众切身利益、社会普遍关注的重大问题，以及列入区人大常委会会议审议的议题，开展视察和专题调研，向区人大常委会提出意见和建议", "协助组织区人民代表大会代表对街道落实民生实事项目等重点工作情况进行监督", "协助做好区人民代表大会代表的选举、罢免和补选等工作", "区人大常委会安排和交办的其他工作"]⟩
theorem rule_6922a75821e5_5 (e : Evidence) :
    confirmed check_6922a75821e5_5 e = true ↔ e.sameCase = true ∧ e.common check_6922a75821e5_5.head = .yes ∧
      (∃ s ∈ check_6922a75821e5_5.items, matched check_6922a75821e5_5 e s = true) ∧
      (requiresAll check_6922a75821e5_5.mode = true → ∀ s ∈ check_6922a75821e5_5.items, accounted check_6922a75821e5_5 e s = true) :=
  confirmed_iff check_6922a75821e5_5 e
set_option maxRecDepth 4096 in
example : tests check_6922a75821e5_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十六条（节选）　常务委员会依法对下列财政经济工作事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展计划（以下简称计划）执行情况；（三）预算执行情况；（四）审查和批准规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_c63def2813fc_26 : Rule :=
  ⟨"常务委员会依法对下列财政经济工作事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展计划（以下简称计划）执行情况", "预算执行情况", "审查和批准规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_c63def2813fc_26 (e : Evidence) :
    confirmed check_c63def2813fc_26 e = true ↔ e.sameCase = true ∧ e.common check_c63def2813fc_26.head = .yes ∧
      (∃ s ∈ check_c63def2813fc_26.items, matched check_c63def2813fc_26 e s = true) ∧
      (requiresAll check_c63def2813fc_26.mode = true → ∀ s ∈ check_c63def2813fc_26.items, accounted check_c63def2813fc_26 e s = true) :=
  confirmed_iff check_c63def2813fc_26 e
set_option maxRecDepth 4096 in
example : tests check_c63def2813fc_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第九条（节选）　农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：（一）农业生产资料购买、使用；（二）种植、养殖、捕捞生产；（三）农产品生产、销售、加工、运输、贮藏及其他相关服务；（四）农业机械作业及维修服务；（五）农村民间工艺及制品、休闲农业和乡村旅游资源的开发运营；（六）与农业生产经营有关的技术、信息、设施建设运营等服务。
列举事项的分项归属
-/
def check_e04cbaf9dbe2_9 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：", .candidate, ["农业生产资料购买、使用", "种植、养殖、捕捞生产", "农产品生产、销售、加工、运输、贮藏及其他相关服务", "农业机械作业及维修服务", "农村民间工艺及制品、休闲农业和乡村旅游资源的开发运营", "与农业生产经营有关的技术、信息、设施建设运营等服务"]⟩
theorem rule_e04cbaf9dbe2_9 (e : Evidence) :
    confirmed check_e04cbaf9dbe2_9 e = true ↔ e.sameCase = true ∧ e.common check_e04cbaf9dbe2_9.head = .yes ∧
      (∃ s ∈ check_e04cbaf9dbe2_9.items, matched check_e04cbaf9dbe2_9 e s = true) ∧
      (requiresAll check_e04cbaf9dbe2_9.mode = true → ∀ s ∈ check_e04cbaf9dbe2_9.items, accounted check_e04cbaf9dbe2_9 e s = true) :=
  confirmed_iff check_e04cbaf9dbe2_9 e
set_option maxRecDepth 4096 in
example : tests check_e04cbaf9dbe2_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第三条（节选）　开发区是新兴技术的研究、开发、中试、生产、经营、培训的综合性基地，其主要任务是：（一）引进国外及国内新兴技术和资金，兴办新兴技术企业；（二）将国内及国外新兴技术成果转化为工业化产品并推广应用；（三）促使新兴技术企业运用开发区的条件不断研究、开发、更新技术和产品，在技术进步的基础上扩大再生产；（四）跟踪国际新兴技术发展进程；（五）培训中、高级专门人才。
职责清单中适用项目的记录
-/
def check_572b20767c6d_3 : Rule :=
  ⟨"开发区是新兴技术的研究、开发、中试、生产、经营、培训的综合性基地，其主要任务是：", .role, ["引进国外及国内新兴技术和资金，兴办新兴技术企业", "将国内及国外新兴技术成果转化为工业化产品并推广应用", "促使新兴技术企业运用开发区的条件不断研究、开发、更新技术和产品，在技术进步的基础上扩大再生产", "跟踪国际新兴技术发展进程", "培训中、高级专门人才"]⟩
theorem rule_572b20767c6d_3 (e : Evidence) :
    confirmed check_572b20767c6d_3 e = true ↔ e.sameCase = true ∧ e.common check_572b20767c6d_3.head = .yes ∧
      (∃ s ∈ check_572b20767c6d_3.items, matched check_572b20767c6d_3 e s = true) ∧
      (requiresAll check_572b20767c6d_3.mode = true → ∀ s ∈ check_572b20767c6d_3.items, accounted check_572b20767c6d_3 e s = true) :=
  confirmed_iff check_572b20767c6d_3 e
set_option maxRecDepth 4096 in
example : tests check_572b20767c6d_3 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十七条（节选）　职工代表的权利：（一）在职工代表大会上，有选举权、被选举权、审议权和表决权；（二）对涉及本单位发展和职工权益的重要事项有知情权、建议权、参与权和监督权；（三）参加与职工代表履职相关的培训、检查等活动；（四）因履职活动而占用生产、工作时间，按照正常出勤享受应得的待遇。
列举事项的分项归属
-/
def check_2e3e8cbd58a1_17 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["在职工代表大会上，有选举权、被选举权、审议权和表决权", "对涉及本单位发展和职工权益的重要事项有知情权、建议权、参与权和监督权", "参加与职工代表履职相关的培训、检查等活动", "因履职活动而占用生产、工作时间，按照正常出勤享受应得的待遇"]⟩
theorem rule_2e3e8cbd58a1_17 (e : Evidence) :
    confirmed check_2e3e8cbd58a1_17 e = true ↔ e.sameCase = true ∧ e.common check_2e3e8cbd58a1_17.head = .yes ∧
      (∃ s ∈ check_2e3e8cbd58a1_17.items, matched check_2e3e8cbd58a1_17 e s = true) ∧
      (requiresAll check_2e3e8cbd58a1_17.mode = true → ∀ s ∈ check_2e3e8cbd58a1_17.items, accounted check_2e3e8cbd58a1_17 e s = true) :=
  confirmed_iff check_2e3e8cbd58a1_17 e
set_option maxRecDepth 4096 in
example : tests check_2e3e8cbd58a1_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十七条（节选）　下列涉及本行业职工切身利益的事项可以进行行业性集体协商：（一）本行业的最低工资标准；（二）本行业工资调整的最低幅度；（三）本行业同类工种的定额标准；（四）本行业各工种、岗位的劳动安全和卫生标准；（五）本行业各工种、岗位的职工培训制度；（六）其他需要进行行业性集体协商的事项。
列举事项的分项归属
-/
def check_1a6e6038a7bd_27 : Rule :=
  ⟨"下列涉及本行业职工切身利益的事项可以进行行业性集体协商：", .candidate, ["本行业的最低工资标准", "本行业工资调整的最低幅度", "本行业同类工种的定额标准", "本行业各工种、岗位的劳动安全和卫生标准", "本行业各工种、岗位的职工培训制度", "其他需要进行行业性集体协商的事项"]⟩
theorem rule_1a6e6038a7bd_27 (e : Evidence) :
    confirmed check_1a6e6038a7bd_27 e = true ↔ e.sameCase = true ∧ e.common check_1a6e6038a7bd_27.head = .yes ∧
      (∃ s ∈ check_1a6e6038a7bd_27.items, matched check_1a6e6038a7bd_27 e s = true) ∧
      (requiresAll check_1a6e6038a7bd_27.mode = true → ∀ s ∈ check_1a6e6038a7bd_27.items, accounted check_1a6e6038a7bd_27 e s = true) :=
  confirmed_iff check_1a6e6038a7bd_27 e
set_option maxRecDepth 4096 in
example : tests check_1a6e6038a7bd_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十九条（节选）　下列涉及本区域职工切身利益的事项可以进行区域性集体协商：（一）本区域的最低工资标准；（二）本区域工资调整的最低幅度；（三）其他需要进行区域性集体协商的事项。
列举事项的分项归属
-/
def check_1a6e6038a7bd_29 : Rule :=
  ⟨"下列涉及本区域职工切身利益的事项可以进行区域性集体协商：", .candidate, ["本区域的最低工资标准", "本区域工资调整的最低幅度", "其他需要进行区域性集体协商的事项"]⟩
theorem rule_1a6e6038a7bd_29 (e : Evidence) :
    confirmed check_1a6e6038a7bd_29 e = true ↔ e.sameCase = true ∧ e.common check_1a6e6038a7bd_29.head = .yes ∧
      (∃ s ∈ check_1a6e6038a7bd_29.items, matched check_1a6e6038a7bd_29 e s = true) ∧
      (requiresAll check_1a6e6038a7bd_29.mode = true → ∀ s ∈ check_1a6e6038a7bd_29.items, accounted check_1a6e6038a7bd_29 e s = true) :=
  confirmed_iff check_1a6e6038a7bd_29 e
set_option maxRecDepth 4096 in
example : tests check_1a6e6038a7bd_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十七条（节选）　对预算草案初步方案及上一年预算执行情况的初步审查，重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会的预算决议的要求；（二）预算安排是否合法，是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行；（三）政府确定的重点支出和重大投资项目的预算安排是否合理、可行；（四）预算草案编制是否完整，按功能分类的一般公共预算支出是否编列到项，按经济性质分类的一般公共预算基本支出是否编列到款;政府性基金预算、国有资本经营预算、社会保险基金预算支出，按其功能分类的，是否编列到项；（五）对下级政府的转移性支出预算是否规范、适当；（六）预算安排举借的债务是否合法、合理，是否有可行的偿还计划和稳定、可靠的偿还资金来源；（七）上一年预算执行情况和本年度预算草案说明是否全面、清楚；（八）与预算有关重要事项的说明是否清晰。
列举事项的分项归属
-/
def check_9b22b1f1488f_27 : Rule :=
  ⟨"对预算草案初步方案及上一年预算执行情况的初步审查，重点审查下列内容：", .candidate, ["上一年预算执行情况是否符合本级人民代表大会的预算决议的要求", "预算安排是否合法，是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行", "政府确定的重点支出和重大投资项目的预算安排是否合理、可行", "预算草案编制是否完整，按功能分类的一般公共预算支出是否编列到项，按经济性质分类的一般公共预算基本支出是否编列到款;政府性基金预算、国有资本经营预算、社会保险基金预算支出，按其功能分类的，是否编列到项", "对下级政府的转移性支出预算是否规范、适当", "预算安排举借的债务是否合法、合理，是否有可行的偿还计划和稳定、可靠的偿还资金来源", "上一年预算执行情况和本年度预算草案说明是否全面、清楚", "与预算有关重要事项的说明是否清晰"]⟩
theorem rule_9b22b1f1488f_27 (e : Evidence) :
    confirmed check_9b22b1f1488f_27 e = true ↔ e.sameCase = true ∧ e.common check_9b22b1f1488f_27.head = .yes ∧
      (∃ s ∈ check_9b22b1f1488f_27.items, matched check_9b22b1f1488f_27 e s = true) ∧
      (requiresAll check_9b22b1f1488f_27.mode = true → ∀ s ∈ check_9b22b1f1488f_27.items, accounted check_9b22b1f1488f_27 e s = true) :=
  confirmed_iff check_9b22b1f1488f_27 e
set_option maxRecDepth 4096 in
example : tests check_9b22b1f1488f_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十一条（节选）　市和区人民代表大会、人大常委会推动各级政府完善预算草案、预算调整方案、决算草案编报有关债务的内容：（一）在上一年度政府债务执行和决算情况表中，应当反映一般债务和专项债务的限额和余额、债务年限、还本付息等情况；（二）在本年度政府债务预算收支安排情况表中，应当反映政府债务限额和预计余额情况，年度新增债务安排等情况；（三）在政府债务指标情况表中，应当反映债务率等债务风险评估指标情况；（四）在专项债务表中，应当反映上一年度本级政府专项债券收入、支出、还本付息等情况；（五）政府因举借债务而提请人大常委会审查和批准的预算调整方案，应当反映政府债务限额和余额、新增债务规模和限额分配等情况。
列举事项的分项归属
-/
def check_9b22b1f1488f_51 : Rule :=
  ⟨"市和区人民代表大会、人大常委会推动各级政府完善预算草案、预算调整方案、决算草案编报有关债务的内容：", .candidate, ["在上一年度政府债务执行和决算情况表中，应当反映一般债务和专项债务的限额和余额、债务年限、还本付息等情况", "在本年度政府债务预算收支安排情况表中，应当反映政府债务限额和预计余额情况，年度新增债务安排等情况", "在政府债务指标情况表中，应当反映债务率等债务风险评估指标情况", "在专项债务表中，应当反映上一年度本级政府专项债券收入、支出、还本付息等情况", "政府因举借债务而提请人大常委会审查和批准的预算调整方案，应当反映政府债务限额和余额、新增债务规模和限额分配等情况"]⟩
theorem rule_9b22b1f1488f_51 (e : Evidence) :
    confirmed check_9b22b1f1488f_51 e = true ↔ e.sameCase = true ∧ e.common check_9b22b1f1488f_51.head = .yes ∧
      (∃ s ∈ check_9b22b1f1488f_51.items, matched check_9b22b1f1488f_51 e s = true) ∧
      (requiresAll check_9b22b1f1488f_51.mode = true → ∀ s ∈ check_9b22b1f1488f_51.items, accounted check_9b22b1f1488f_51 e s = true) :=
  confirmed_iff check_9b22b1f1488f_51 e
set_option maxRecDepth 4096 in
example : tests check_9b22b1f1488f_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十二条（节选）　市和区人民代表大会、人大常委会推动各级政府细化预算报告、预算调整方案报告、决算报告中有关债务的内容：（一）预算报告应当包括上一年度政府债券发行、资金使用和偿还、债务风险情况，本年度举借债务的主要用途、偿债计划等情况；（二）预算调整方案内容应当包括本级政府举借债务的必要性和合法性，本地区及本级政府债务总体规模、结构和风险情况，本级政府债务资金主要使用方向、项目安排等情况；（三）决算报告应当包括本级政府债务规模、结构、使用、偿还、项目实施绩效情况，重大建设项目资金到位等情况。
列举事项的分项归属
-/
def check_9b22b1f1488f_52 : Rule :=
  ⟨"市和区人民代表大会、人大常委会推动各级政府细化预算报告、预算调整方案报告、决算报告中有关债务的内容：", .candidate, ["预算报告应当包括上一年度政府债券发行、资金使用和偿还、债务风险情况，本年度举借债务的主要用途、偿债计划等情况", "预算调整方案内容应当包括本级政府举借债务的必要性和合法性，本地区及本级政府债务总体规模、结构和风险情况，本级政府债务资金主要使用方向、项目安排等情况", "决算报告应当包括本级政府债务规模、结构、使用、偿还、项目实施绩效情况，重大建设项目资金到位等情况"]⟩
theorem rule_9b22b1f1488f_52 (e : Evidence) :
    confirmed check_9b22b1f1488f_52 e = true ↔ e.sameCase = true ∧ e.common check_9b22b1f1488f_52.head = .yes ∧
      (∃ s ∈ check_9b22b1f1488f_52.items, matched check_9b22b1f1488f_52 e s = true) ∧
      (requiresAll check_9b22b1f1488f_52.mode = true → ∀ s ∈ check_9b22b1f1488f_52.items, accounted check_9b22b1f1488f_52 e s = true) :=
  confirmed_iff check_9b22b1f1488f_52 e
set_option maxRecDepth 4096 in
example : tests check_9b22b1f1488f_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十七条（节选）　企业在本市建立吸收与创新的下列机构，可以向市经济行政管理部门申请启动经费的补贴：（一）国家级或者市级的企业技术开发中心；（二）国家级或者市级的吸收与创新基地；（三）与科研单位、高等院校联合建立的市级技术开发机构。
列举事项的分项归属
-/
def check_c7d5c65f8696_17 : Rule :=
  ⟨"企业在本市建立吸收与创新的下列机构，可以向市经济行政管理部门申请启动经费的补贴：", .candidate, ["国家级或者市级的企业技术开发中心", "国家级或者市级的吸收与创新基地", "与科研单位、高等院校联合建立的市级技术开发机构"]⟩
theorem rule_c7d5c65f8696_17 (e : Evidence) :
    confirmed check_c7d5c65f8696_17 e = true ↔ e.sameCase = true ∧ e.common check_c7d5c65f8696_17.head = .yes ∧
      (∃ s ∈ check_c7d5c65f8696_17.items, matched check_c7d5c65f8696_17 e s = true) ∧
      (requiresAll check_c7d5c65f8696_17.mode = true → ∀ s ∈ check_c7d5c65f8696_17.items, accounted check_c7d5c65f8696_17 e s = true) :=
  confirmed_iff check_c7d5c65f8696_17 e
set_option maxRecDepth 4096 in
example : tests check_c7d5c65f8696_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
