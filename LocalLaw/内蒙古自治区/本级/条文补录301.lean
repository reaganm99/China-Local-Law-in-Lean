import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第四十一条　国有专利资产占有单位有下列情形之一的，应当按照国家有关规定进行专利资产评估：
（一）转让专利申请权、专利权的；
（二）以专利权质押的；
（三）以专利技术作价出资的；
（四）合并、分立、改制、重组、变更、上市、清算、破产等涉及专利资产的；
（五）引进、输出专利技术或者产品的；
（六）法律、法规规定的其他情形。
鼓励非国有专利资产占有单位发生变更、终止、产权变动等涉及专利以及专利权转让、质押的，进行专利资产评估。
列举情形之一 · 「国有专利资产占有单位有下列情形之一的，应当按照国家有关规定进行专利资产评估：」
-/
def check_732d5ae21aba_41 := review .alternative 6
theorem rule_732d5ae21aba_41 (xs : List Item) :
    check_732d5ae21aba_41 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_732d5ae21aba_41 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_732d5ae21aba_41 (List.replicate 6 .no) = .clear := by decide
example : check_732d5ae21aba_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_732d5ae21aba_41 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文
第三十二条　任何组织和个人不得实施下列行为：
（一）侵占人工影响天气作业场地的；
（二）侵占、损毁、擅自移动人工影响天气设施、设备的；
（三）扰乱实施人工影响天气作业秩序的；
（四）其他对人工影响天气作业有不利影响的行为。
分项禁止 · 「任何组织和个人不得实施下列行为：」
-/
def check_7472505594c4_32 := review .prohibition 4
theorem rule_7472505594c4_32 (xs : List Item) :
    check_7472505594c4_32 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_7472505594c4_32 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_7472505594c4_32 (List.replicate 4 .no) = .clear := by decide
example : check_7472505594c4_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_7472505594c4_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文
第八条　盟工作委员会履行下列职责：
（一）检查监督盟行政公署、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院对法律、行政法规、地方性法规和全国人民代表大会及其常务委员会、自治区人民代表大会及其常务委员会的决议、决定在本盟的实施情况，并听取和审议相关报告；
（二）听取和审查本盟国民经济和社会发展计划、财政预、决算及相关报告，提出建议和意见，并检查监督其执行情况；必要时，向自治区人民代表大会常务委员会报告；
（三）听取和审议盟行政公署及其工作部门、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院的工作报告，提出建议和意见；
对于重要的情况和问题，应当向自治区人民代表大会常务委员会报告；
（四）对盟行政公署作出的不适当的决定，对本盟旗、县、市人民代表大会及其常务委员会作出的不适当的决议、决定，提出纠正的建议和意见，并向自治区人民代表大会常务委员会报告；
（五）联系在本盟的全国人民代表大会代表和自治区人民代表大会代表，组织代表进行视察，检查法律、法规的实施情况，评议盟行政公署及其工作部门、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院的工作；接待和受理代表的来信来访，反映代表的意见和要求；督促有关机关认真办理代表提出的建议、批评和意见，为代表执行职务提供服务；
（六）受理人民群众对盟行政公署、盟监察委员会、盟中级人民法院和自治区人民检察院盟分院及其工作人员的申诉、控告、批评和意见，交有关部门办理，并检查办理情况；必要时可以对重大问题和案件组织专门调查，向有关部门提出处理建议和意见，并向自治区人民代表大会常务委员会报告；
（七）提出制定涉及本盟经济社会发展或者其他事项的地方性法规的建议；
（八）办理法律草案、地方性法规草案的征求意见工作；
（九）指导旗、县、市和苏木、乡、镇人民代表大会的换届选举工作；
（十）联系和指导本盟的旗、县、市人民代表大会及其常务委员会的工作；根据工作需要，可以召开全盟人大工作会议，研究、总结、交流人大工作经验；
（十一）办理自治区人民代表大会常务委员会及其主任会议交办的其他事项。
分项义务 · 「盟工作委员会履行下列职责：」
-/
def check_74bbc57e69f8_8 := review .obligation 11
theorem rule_74bbc57e69f8_8 (xs : List Item) :
    check_74bbc57e69f8_8 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_74bbc57e69f8_8 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_74bbc57e69f8_8 (List.replicate 11 .yes) = .clear := by decide
example : check_74bbc57e69f8_8 (List.replicate 11 .unknown) = .pending := by decide
example : check_74bbc57e69f8_8 (List.replicate 10 .no) = .wrongCount := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第十五条　工资集体协商代表应当履行下列职责：
（一）收集工资集体协商有关情况和资料；
（二）参加工资集体协商，提出协商意见；
（三）接受本方人员询问，及时向本方人员公布协商情况并征求意见；
（四）提供与工资集体协商有关的情况和资料；
（五）代表本方参加工资集体协商争议的处理；
（六）监督工资集体合同的履行；
（七）法律、法规规定的其他职责。
分项义务 · 「工资集体协商代表应当履行下列职责：」
-/
def check_4a1dbb6d9782_15 := review .obligation 7
theorem rule_4a1dbb6d9782_15 (xs : List Item) :
    check_4a1dbb6d9782_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4a1dbb6d9782_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4a1dbb6d9782_15 (List.replicate 7 .yes) = .clear := by decide
example : check_4a1dbb6d9782_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_4a1dbb6d9782_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文
第二十三条　企业工会负责职工参与民主管理的日常工作，并依法组织职工参与企业的民主管理，履行下列职责：
（一）负责组织选举职工代表的工作和征集职工或者职工代表提案工作，负责职工参与民主管理有关会议的筹备和组织工作，提出会议建议议题；
（二）组织职工代表监督有关职工参与民主管理决议的执行情况，职工代表提案和职工合理化建议的落实情况；
（三）监督厂务公开情况和集体合同履行情况；
（四）组织职工学习法律法规、政策、业务和科学知识，增强职工参与民主管理的意识，提高职工议事能力；
（五）完成职工代表大会交办的其他有关职工参与民主管理的工作。
分项义务 · 「企业工会负责职工参与民主管理的日常工作，并依法组织职工参与企业的民主管理，履行下列职责：」
-/
def check_29dc5e47fe27_23 := review .obligation 5
theorem rule_29dc5e47fe27_23 (xs : List Item) :
    check_29dc5e47fe27_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_29dc5e47fe27_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_29dc5e47fe27_23 (List.replicate 5 .yes) = .clear := by decide
example : check_29dc5e47fe27_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_29dc5e47fe27_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文
第六条　体育行政部门履行下列职责：
（一）宣传、执行体育市场管理法律法规；
（二）制定体育市场发展规划和管理制度；
（三）审批高危险性体育项目的体育经营活动，核发高危险性体育项目经营许可证；
（四）监督检查体育市场经营活动，依法查处违法行为；
（五）法律法规规定的其他职责。
分项义务 · 「体育行政部门履行下列职责：」
-/
def check_89fee36667d9_6 := review .obligation 5
theorem rule_89fee36667d9_6 (xs : List Item) :
    check_89fee36667d9_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_89fee36667d9_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_89fee36667d9_6 (List.replicate 5 .yes) = .clear := by decide
example : check_89fee36667d9_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_89fee36667d9_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文
第十五条　从事体育市场活动的经营者，应当遵守下列规定：
（一）不得涂改、转让、出借高危险性体育项目经营许可证；
（二）定期检查、维护体育场地、设施，建立安全制度和应急机制；
（三）不得利用体育市场进行违法活动。
分项义务 · 「从事体育市场活动的经营者，应当遵守下列规定：」
-/
def check_89fee36667d9_15 := review .obligation 3
theorem rule_89fee36667d9_15 (xs : List Item) :
    check_89fee36667d9_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_89fee36667d9_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_89fee36667d9_15 (List.replicate 3 .yes) = .clear := by decide
example : check_89fee36667d9_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_89fee36667d9_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文
第三十八条　国家机关应当提高贯彻党的民族政策和宪法法律法规的执行力，提高依法治理民族事务的能力，在推动民族团结进步创建工作中，履行下列职责：
（一）坚定政治立场，从大局上谋划和推进民族工作，制定政策或者开展工作时，充分考虑民族团结进步因素，确保党的民族政策全面正确贯彻执行；
（二）加快经济社会发展，改善基础设施和生活条件，推动自治区与全国同步实现社会主义现代化；
（三）创新工作机制，推进民族团结进步教育基地建设，组织各族群众开展类型多样的主题教育和社会实践活动，推动各民族文化交融发展与创新。
国家机关工作人员应当严格执行党的民族政策，在民族团结进步事业中发挥模范带头作用。
分项义务 · 「国家机关应当提高贯彻党的民族政策和宪法法律法规的执行力，提高依法治理民族事务的能力，在推动民族团结进步创建工作中，履行下列职责：」
-/
def check_097263a8fa0a_38 := review .obligation 3
theorem rule_097263a8fa0a_38 (xs : List Item) :
    check_097263a8fa0a_38 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_097263a8fa0a_38 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_097263a8fa0a_38 (List.replicate 3 .yes) = .clear := by decide
example : check_097263a8fa0a_38 (List.replicate 3 .unknown) = .pending := by decide
example : check_097263a8fa0a_38 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文
第四十一条　苏木乡镇应当健全民族团结进步创建工作组织机构，落实创建工作党政领导班子和领导干部政绩考核责任制，履行下列职责：
（一）将民族团结进步创建融入乡村振兴工作中，推动实现农村牧区产业兴旺、生态宜居、乡风文明、治理有效、生活富裕；
（二）加大对辖区内发展相对落后的少数民族聚居嘎查村的支持力度，大力发展优势特色产业；
（三）加强基础设施建设，推进公共服务均等化，满足各族群众就业、教育、医疗、住房、养老、社保等需求；
（四）加强辖区内居民和流动人口的民族团结进步工作，推动各族群众共学共事、共同发展；
（五）积极开展纠纷排查化解，预防和依法妥善处置各种矛盾纠纷。
分项义务 · 「苏木乡镇应当健全民族团结进步创建工作组织机构，落实创建工作党政领导班子和领导干部政绩考核责任制，履行下列职责：」
-/
def check_097263a8fa0a_41 := review .obligation 5
theorem rule_097263a8fa0a_41 (xs : List Item) :
    check_097263a8fa0a_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_097263a8fa0a_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_097263a8fa0a_41 (List.replicate 5 .yes) = .clear := by decide
example : check_097263a8fa0a_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_097263a8fa0a_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第十七条　施工总承包单位应当在工程项目部配备劳资专管员，劳资专管员应当履行下列职责：
（一）负责进场农民工的实名制考勤管理，动态更新农民工实名制管理信息；
（二）审核分包单位编制的经农民工本人签字确认后的工资支付表，并将其上传至农民工工资支付监控预警平台；
（三）及时处置农民工工资支付监控预警平台预警信息，向所在地旗县级人民政府人力资源社会保障行政部门和行业主管部门报告拖欠农民工工资情况；
（四）对分包单位劳动用工和劳动合同签订等实施监督管理，掌握施工现场用工、考勤、工资支付等情况。
分项义务 · 「施工总承包单位应当在工程项目部配备劳资专管员，劳资专管员应当履行下列职责：」
-/
def check_fc13c1e6f29c_17 := review .obligation 4
theorem rule_fc13c1e6f29c_17 (xs : List Item) :
    check_fc13c1e6f29c_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fc13c1e6f29c_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fc13c1e6f29c_17 (List.replicate 4 .yes) = .clear := by decide
example : check_fc13c1e6f29c_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_fc13c1e6f29c_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文
第六条　旗县级以上人民政府体育行政部门负责本行政区域内的全民健身工作，履行下列职责：
（一）宣传执行全民健身的法律、法规和规章；
（二）编制全民健身中长期发展规划和年度工作计划；
（三）组织和指导体育健身活动，实施国家体育锻炼标准，研究和推广科学的体育健身方法；
（四）按照国家标准组织实施国民体质监测，定期公布国民体质状况；
（五）管理、培训、考核、评定社会体育指导员；
（六）对全民健身活动和场所实施监督管理；
（七）对居民住宅区体育设施的建设进行指导和监督；
（八）法律、法规规定的其他职责。
旗县级以上人民政府其他有关部门应当在各自职责范围内做好全民健身工作。
分项义务 · 「旗县级以上人民政府体育行政部门负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_1ed447b22618_6 := review .obligation 8
theorem rule_1ed447b22618_6 (xs : List Item) :
    check_1ed447b22618_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1ed447b22618_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1ed447b22618_6 (List.replicate 8 .yes) = .clear := by decide
example : check_1ed447b22618_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_1ed447b22618_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文
第二十五条　经营或者开展体育健身活动，涉及安全保护难度大、专业性强和技术要求高、直接关系人身安全活动项目的，应当具备下列条件：
（一）有与开展活动项目相适应的场所；
（二）使用的体育器材和设备符合相应的国家标准；
（三）配备符合国家或者自治区规定的从业人员；
（四）有必要的安全保护措施。
涉及国家强制性体育服务标准的项目应当符合国家强制性体育服务标准。
分项义务 · 「经营或者开展体育健身活动，涉及安全保护难度大、专业性强和技术要求高、直接关系人身安全活动项目的，应当具备下列条件：」
-/
def check_1ed447b22618_25 := review .obligation 4
theorem rule_1ed447b22618_25 (xs : List Item) :
    check_1ed447b22618_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1ed447b22618_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1ed447b22618_25 (List.replicate 4 .yes) = .clear := by decide
example : check_1ed447b22618_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_1ed447b22618_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第三十一条　国家机关、法律法规授权的具有管理公共事务职能的组织及其工作人员不得实施下列行为：
（一）越权查询公共信用信息；
（二）出售、虚构、篡改、违规获取或者违规删除公共信用信息；
（三）泄露未经授权公开的公共信用信息；
（四）泄露涉及国家秘密、商业秘密、个人隐私的公共信用信息；
（五）法律、法规规定不得实施的其他行为。
分项禁止 · 「国家机关、法律法规授权的具有管理公共事务职能的组织及其工作人员不得实施下列行为：」
-/
def check_d3c87271b1e8_31 := review .prohibition 5
theorem rule_d3c87271b1e8_31 (xs : List Item) :
    check_d3c87271b1e8_31 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_d3c87271b1e8_31 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_d3c87271b1e8_31 (List.replicate 5 .no) = .clear := by decide
example : check_d3c87271b1e8_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_d3c87271b1e8_31 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文
第十六条　职工董事和职工监事应当履行下列义务：
（一）熟悉法律法规和公司生产经营状况，不断提高依法履行职责的能力；
（二）经常或者定期听取职工意见、建议，为董事会、监事会提供决策依据；
（三）维护公司和职工的利益，在董事会和监事会讨论涉及职工切身利益的重大问题和事项时，提出明确的意见和主张；
（四）参加职工代表大会的有关活动，执行职工代表大会的有关决议，在董事会会议上、监事会会议上按照职工代表大会的相关决定精神发表意见；
（五）定期向职工代表大会述职，接受职工代表的询问，接受职工代表大会和职工的监督；
（六）《中华人民共和国公司法》和公司章程规定的其他义务。
分项义务 · 「职工董事和职工监事应当履行下列义务：」
-/
def check_71d722be9832_16 := review .obligation 6
theorem rule_71d722be9832_16 (xs : List Item) :
    check_71d722be9832_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_71d722be9832_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_71d722be9832_16 (List.replicate 6 .yes) = .clear := by decide
example : check_71d722be9832_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_71d722be9832_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文
第二十六条　辅警应当履行下列义务：
（一）严守工作纪律，依法文明履行职责；
（二）服从公安机关管理；
（三）保守国家秘密和工作秘密；
（四）法律、法规规定的其他义务。
分项义务 · 「辅警应当履行下列义务：」
-/
def check_44d81e1be872_26 := review .obligation 4
theorem rule_44d81e1be872_26 (xs : List Item) :
    check_44d81e1be872_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_44d81e1be872_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_44d81e1be872_26 (List.replicate 4 .yes) = .clear := by decide
example : check_44d81e1be872_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_44d81e1be872_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文
第十三条　公证员执业，应当遵守法律、法规，遵守执业纪律和职业道德，为当事人保守秘密，不得有下列行为：
（一）同时在二个以上公证机构执业；
（二）从事有报酬的其他职业；
（三）为本人及近亲属办理公证或者办理与本人及近亲属有利害关系的公证；
（四）私自出具公证书；
（五）为不真实、不合法的事项出具公证书；
（六）侵占、挪用公证费或者侵占、盗窃公证专用物品；
（七）毁损、篡改公证文书；
（八）在出具公证书后或者作出不予办理公证、终止公证的决定后，未建立公证档案或者毁损、篡改公证档案；
（九）泄露在执业活动中知悉的国家秘密、商业秘密或者个人隐私；
（十）违反规定程序进行公证；
（十一）索贿、受贿或者谋取不正当利益；
（十二）侵吞、挪用提存款物；
（十三）法律、法规规定禁止的其他行为。
分项禁止 · 「公证员执业，应当遵守法律、法规，遵守执业纪律和职业道德，为当事人保守秘密，不得有下列行为：」
-/
def check_72f411ea4910_13 := review .prohibition 13
theorem rule_72f411ea4910_13 (xs : List Item) :
    check_72f411ea4910_13 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_72f411ea4910_13 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_72f411ea4910_13 (List.replicate 13 .no) = .clear := by decide
example : check_72f411ea4910_13 (List.replicate 13 .unknown) = .pending := by decide
example : check_72f411ea4910_13 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文
第三十四条　收费公路收费站的设置除符合国家规定外，还应当符合下列规定：
（一）互联的高速公路应当实行计算机联网收费；
（二）收费站的车道上不得设立停车验票站；
（三）新批准设立的收费站必须按照相关规定设超宽车道，以方便超宽或者特种机动车通过。
分项义务 · 「收费公路收费站的设置除符合国家规定外，还应当符合下列规定：」
-/
def check_4efbf2d4673e_34 := review .obligation 3
theorem rule_4efbf2d4673e_34 (xs : List Item) :
    check_4efbf2d4673e_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4efbf2d4673e_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4efbf2d4673e_34 (List.replicate 3 .yes) = .clear := by decide
example : check_4efbf2d4673e_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_4efbf2d4673e_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文
第三十八条　收费公路经营管理者应当遵守下列规定：
（一）按照规定的收费标准和收费方式收取机动车通行费；
（二）按照规定开具收费票据；
（三）按照公示规范设置公示牌；
（四）及时提供路况、通行和预警信息；
（五）按照标准规范加强服务区的建设和管理。
遇到交通流量过大影响机动车通行的情形时，收费公路经营管理者应当及时采取提高机动车通行效率的措施。
分项义务 · 「收费公路经营管理者应当遵守下列规定：」
-/
def check_4efbf2d4673e_38 := review .obligation 5
theorem rule_4efbf2d4673e_38 (xs : List Item) :
    check_4efbf2d4673e_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4efbf2d4673e_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4efbf2d4673e_38 (List.replicate 5 .yes) = .clear := by decide
example : check_4efbf2d4673e_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_4efbf2d4673e_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文
第二十四条　有下列情形之一的，不需要办理种子生产经营许可证：
（一）只从事非主要农作物种子生产的；
（二）农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换的；
（三）种子生产经营者在种子生产经营许可证载明的有效区域设立分支机构的；
（四）专门经营不再分装的包装种子的；
（五）受具有种子生产经营许可证的种子生产经营者书面委托生产、代销其种子的。
符合前款第三项、第四项、第五项规定情形的，应当按照国家有关规定向所在地旗县级人民政府农牧主管部门备案。
列举情形之一 · 「有下列情形之一的，不需要办理种子生产经营许可证：」
-/
def check_f5708e579131_24 := review .alternative 5
theorem rule_f5708e579131_24 (xs : List Item) :
    check_f5708e579131_24 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f5708e579131_24 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f5708e579131_24 (List.replicate 5 .no) = .clear := by decide
example : check_f5708e579131_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_f5708e579131_24 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文
第十五条　实施劳动保障监察应当遵循下列规定：
(一)由两名以上监察人员共同进行；
(二)佩戴劳动保障监察标志、出示行政执法证件；
(三)告知被检查单位监察的内容、要求和方式；
(四)就调查事项制作笔录，应当由劳动保障监察员和被调查人(或者其委托代理人)签名或者盖章。被调查人拒不签名、盖章的，应当注明拒签情况。
分项义务 · 「实施劳动保障监察应当遵循下列规定：」
-/
def check_84d842b52e57_15 := review .obligation 4
theorem rule_84d842b52e57_15 (xs : List Item) :
    check_84d842b52e57_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_84d842b52e57_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_84d842b52e57_15 (List.replicate 4 .yes) = .clear := by decide
example : check_84d842b52e57_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_84d842b52e57_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文
第十七条　劳动保障行政部门调查劳动保障违法案件期间有下列情形之一的，经劳动保障行政部门负责人批准，可以中止案件调查：
(一)涉及法律适用问题需要作出解释或者确认的；
(二)因不可抗力不能调查取证的；
(三)案情需要进行鉴定的；
(四)其他需要中止调查的情形。
中止调查的情形消除后，应当恢复调查。调查期限自恢复调查之日起继续计算。
列举情形之一 · 「劳动保障行政部门调查劳动保障违法案件期间有下列情形之一的，经劳动保障行政部门负责人批准，可以中止案件调查：」
-/
def check_84d842b52e57_17 := review .alternative 4
theorem rule_84d842b52e57_17 (xs : List Item) :
    check_84d842b52e57_17 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_84d842b52e57_17 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_84d842b52e57_17 (List.replicate 4 .no) = .clear := by decide
example : check_84d842b52e57_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_84d842b52e57_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文
第七条　旗县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，具体履行下列职责：
（一）组织开展反家庭暴力法律、法规、规章、政策宣传和实施工作；
（二）协调、指导、督促有关部门依法履行职责，推动反家庭暴力多部门合作；
（三）组织召开联席会议，研究反家庭暴力工作中的重大问题；
（四）对在反家庭暴力工作中作出显著成绩的组织和个人给予表彰或者奖励；
（五）向本级人民政府报告有关部门反家庭暴力工作履职情况；
（六）开展反家庭暴力的其他相关工作。
分项义务 · 「旗县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，具体履行下列职责：」
-/
def check_ac0b4c0a419e_7 := review .obligation 6
theorem rule_ac0b4c0a419e_7 (xs : List Item) :
    check_ac0b4c0a419e_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ac0b4c0a419e_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ac0b4c0a419e_7 (List.replicate 6 .yes) = .clear := by decide
example : check_ac0b4c0a419e_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_ac0b4c0a419e_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第十三条　申请司法鉴定人登记，应当具备下列条件：
（一）拥护中华人民共和国宪法，遵守法律、法规和社会公德，品行良好的公民；
（二）具有与所申请从事的司法鉴定业务相关的高级专业技术职称；或者具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；或者具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能；
（三）身体健康，能够适应司法鉴定工作需要；
（四）拟执业的司法鉴定机构已经取得或者正在申请《司法鉴定许可证》。
申请从事的司法鉴定业务涉及行业特殊要求的，除具备前款规定条件外，还应当符合法律、法规的规定和行业规定。
申请司法鉴定人登记不得提供虚假证明文件或者采取其他欺诈手段，骗取登记。
分项义务 · 「申请司法鉴定人登记，应当具备下列条件：」
-/
def check_0db48b5bed72_13 := review .obligation 4
theorem rule_0db48b5bed72_13 (xs : List Item) :
    check_0db48b5bed72_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0db48b5bed72_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0db48b5bed72_13 (List.replicate 4 .yes) = .clear := by decide
example : check_0db48b5bed72_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_0db48b5bed72_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第二十一条　司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记并向社会公告：
（一）依法申请终止司法鉴定活动的；
（二）从事司法鉴定业务的法人或者非法人组织终止的；
（三）自愿解散或者无正当理由停止执业超过一年的；
（四）司法鉴定许可证有效期届满未申请延续或者未通过延续审核的；
（五）被依法撤销登记的；
（六）法律、法规规定的其他情形。
司法鉴定机构登记事项发生变化不符合登记条件的，应当在六个月内补足；逾期未补足的，依法办理注销登记。未补足之前不得开展执业活动。
列举情形之一 · 「司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记并向社会公告：」
-/
def check_0db48b5bed72_21 := review .alternative 6
theorem rule_0db48b5bed72_21 (xs : List Item) :
    check_0db48b5bed72_21 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_0db48b5bed72_21 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_0db48b5bed72_21 (List.replicate 6 .no) = .clear := by decide
example : check_0db48b5bed72_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_0db48b5bed72_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第二十二条　司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记并向社会公告：
（一）依法申请终止司法鉴定活动的；
（二）无正当理由停止执业超过一年的；
（三）司法鉴定人执业证有效期届满未申请延续或者未通过延续审核的；
（四）死亡或者丧失行为能力的；
（五）因故意犯罪或者职务过失犯罪受到刑事处罚的；
（六）受到开除公职处分的；
（七）被依法撤销登记的；
（八）相关专业执业资格被行政管理部门撤销或者注销的；
（九）所在单位不同意其兼职从事司法鉴定业务的；
（十）法律、法规规定的其他情形。
司法鉴定机构被注销登记，司法鉴定人无正当理由六个月内未转入其他司法鉴定机构的，自治区人民政府司法行政部门应当依法办理注销登记。
列举情形之一 · 「司法鉴定人有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记并向社会公告：」
-/
def check_0db48b5bed72_22 := review .alternative 10
theorem rule_0db48b5bed72_22 (xs : List Item) :
    check_0db48b5bed72_22 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_0db48b5bed72_22 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_0db48b5bed72_22 (List.replicate 10 .no) = .clear := by decide
example : check_0db48b5bed72_22 (List.replicate 10 .unknown) = .pending := by decide
example : check_0db48b5bed72_22 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第二十九条　司法鉴定人具有下列情形之一的，应当回避：
（一）是当事人或者当事人、辩护人、诉讼代理人近亲属的；
（二）本人或者其近亲属与当事人、辩护人、诉讼代理人、司法鉴定事项涉及的案件有利害关系的；
（三）担任过司法鉴定事项涉及案件的陪审员、辩护人、诉讼代理人、证人、翻译人员的；
（四）对同一鉴定事项提供过咨询意见、参加过同一鉴定事项的鉴定或者质证的；
（五）法律、法规规定的其他情形。
司法鉴定人的回避，由其所在司法鉴定机构决定。
委托人对司法鉴定机构作出的司法鉴定人是否回避的决定有异议的，可以撤销司法鉴定委托。
列举情形之一 · 「司法鉴定人具有下列情形之一的，应当回避：」
-/
def check_0db48b5bed72_29 := review .alternative 5
theorem rule_0db48b5bed72_29 (xs : List Item) :
    check_0db48b5bed72_29 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_0db48b5bed72_29 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_0db48b5bed72_29 (List.replicate 5 .no) = .clear := by decide
example : check_0db48b5bed72_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_0db48b5bed72_29 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第三十五条　有下列情形之一的，司法鉴定机构可以中止鉴定，并书面通知委托人：
（一）需要补充或者重新提取鉴定材料的；
（二）需要当事人到场配合鉴定或者接受检验、检查，当事人未到场的；
（三）因不可抗力暂时无法继续进行的；
（四）其他需要中止鉴定的情形。
前款规定情形消失后，司法鉴定机构应当恢复鉴定，并书面通知委托人。中止鉴定的时间不计入鉴定时限。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以中止鉴定，并书面通知委托人：」
-/
def check_0db48b5bed72_35 := review .alternative 4
theorem rule_0db48b5bed72_35 (xs : List Item) :
    check_0db48b5bed72_35 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0db48b5bed72_35 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0db48b5bed72_35 (List.replicate 4 .no) = .clear := by decide
example : check_0db48b5bed72_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_0db48b5bed72_35 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第三十六条　有下列情形之一的，司法鉴定机构可以终止鉴定：
（一）委托人不能补充提供鉴定材料，致使鉴定无法继续进行的；
（二）委托人拒不履行委托协议约定的义务、当事人拒不配合、鉴定活动受到严重干扰，致使鉴定无法继续进行的；
（三）委托人撤销鉴定委托或者拒绝支付鉴定费用的；
（四）因不可抗力致使鉴定无法继续进行的；
（五）其他需要终止鉴定的情形。
有本条例第二十六条规定情形之一的，司法鉴定机构应当终止鉴定。
终止鉴定的，司法鉴定机构应当书面通知委托人，说明理由并退回鉴定材料。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以终止鉴定：」
-/
def check_0db48b5bed72_36 := review .alternative 5
theorem rule_0db48b5bed72_36 (xs : List Item) :
    check_0db48b5bed72_36 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_0db48b5bed72_36 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_0db48b5bed72_36 (List.replicate 5 .no) = .clear := by decide
example : check_0db48b5bed72_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_0db48b5bed72_36 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第四十条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏的；
（二）委托人就原委托鉴定事项提供新的鉴定材料的；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。原司法鉴定人无法进行的，由司法鉴定机构书面说明情况，并另行指定符合条件的司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_0db48b5bed72_40 := review .alternative 3
theorem rule_0db48b5bed72_40 (xs : List Item) :
    check_0db48b5bed72_40 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_0db48b5bed72_40 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_0db48b5bed72_40 (List.replicate 3 .no) = .clear := by decide
example : check_0db48b5bed72_40 (List.replicate 3 .unknown) = .pending := by decide
example : check_0db48b5bed72_40 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文
第十一条　选举委员会履行下列职责：
（一）制定本级人民代表大会选举工作方案，划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；
（二）进行选民登记，审查选民资格，公布选民名单；受理对于选民名单不同意见的申诉，并作出决定；
（三）确定选举日期；
（四）了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（五）主持投票选举；
（六）确定选举结果是否有效，公布当选代表名单，登记当选代表，颁发代表当选证书；
（七）总结选举工作并向上级选举机构报告；
（八）法律规定的其他职责。
选举委员会应当及时公布选举信息。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_7af522fa468a_11 := review .obligation 8
theorem rule_7af522fa468a_11 (xs : List Item) :
    check_7af522fa468a_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7af522fa468a_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7af522fa468a_11 (List.replicate 8 .yes) = .clear := by decide
example : check_7af522fa468a_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_7af522fa468a_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文
第十条　国防动员委员会履行下列职责：
（一）贯彻执行国防动员法律、法规和方针、政策，建立健全国防动员工作制度；
（二）组织编制并组织实施国防动员计划和国防动员实施预案；
（三）组织协调国防动员成员单位贯彻落实军民融合发展要求；
（四）组织协调军事、经济、科技、社会等方面的国防动员工作；
（五）组织协调国防动员需求对接和国防动员潜力统计调查工作；
（六）组织协调国防动员专业保障队伍建设；
（七）检查评估国防动员计划和国防动员实施预案的执行情况；
（八）法律、法规和上级国防动员委员会赋予的其他职责。
分项义务 · 「国防动员委员会履行下列职责：」
-/
def check_12c85ed2d521_10 := review .obligation 8
theorem rule_12c85ed2d521_10 (xs : List Item) :
    check_12c85ed2d521_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_12c85ed2d521_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_12c85ed2d521_10 (List.replicate 8 .yes) = .clear := by decide
example : check_12c85ed2d521_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_12c85ed2d521_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文
第十一条　盟行政公署、设区的市以上人民政府生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定本行政区域土壤污染重点监管单位名录，向社会公开并适时更新。
土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向所在地盟行政公署、设区的市人民政府生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，并将监测数据报送所在地盟行政公署、设区的市人民政府生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送所在地盟行政公署、设区的市人民政府生态环境主管部门。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_9e57b1f6a8cd_11 := review .obligation 4
theorem rule_9e57b1f6a8cd_11 (xs : List Item) :
    check_9e57b1f6a8cd_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9e57b1f6a8cd_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9e57b1f6a8cd_11 (List.replicate 4 .yes) = .clear := by decide
example : check_9e57b1f6a8cd_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_9e57b1f6a8cd_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文
第三十一条　对安全利用类农用地地块，旗县级以上人民政府农牧、林业草原主管部门应当在各自职责范围内结合主要作物品种、水资源条件和种植习惯等情况，制定并实施安全利用方案。
安全利用方案应当包括下列内容：
（一）农艺调控、替代种植；
（二）定期开展土壤和农产品协同监测与评价；
（三）加强对农牧民、农牧民专业合作社及其他农牧业生产经营主体的技术指导和培训；
（四）法律法规规定的其他风险管控措施。
分项义务 · 「安全利用方案应当包括下列内容：」
-/
def check_9e57b1f6a8cd_31 := review .obligation 4
theorem rule_9e57b1f6a8cd_31 (xs : List Item) :
    check_9e57b1f6a8cd_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9e57b1f6a8cd_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9e57b1f6a8cd_31 (List.replicate 4 .yes) = .clear := by decide
example : check_9e57b1f6a8cd_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_9e57b1f6a8cd_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文
第三十六条　建设用地地块有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查，并编制土壤污染状况调查报告：
（一）土壤污染状况普查、详查、监测和现场检查表明有土壤污染风险的；
（二）用途拟变更为居住、公共管理与公共服务用地的；
（三）土壤污染重点监管单位生产经营用地用途拟变更或者其土地使用权拟收回、转让的；
（四）从事有毒有害物质生产、使用、贮存、回收、处置的单位或者个人其生产经营用地用途拟变更或者其土地使用权拟收回、转让的；
（五）法律法规规定的其他情形。
前款规定的土壤污染状况调查报告应当报盟行政公署、设区的市人民政府生态环境主管部门，由生态环境主管部门会同自然资源主管部门根据国家和自治区有关规定组织评审。
列举情形之一 · 「建设用地地块有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查，并编制土壤污染状况调查报告：」
-/
def check_9e57b1f6a8cd_36 := review .alternative 5
theorem rule_9e57b1f6a8cd_36 (xs : List Item) :
    check_9e57b1f6a8cd_36 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_9e57b1f6a8cd_36 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_9e57b1f6a8cd_36 (List.replicate 5 .no) = .clear := by decide
example : check_9e57b1f6a8cd_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_9e57b1f6a8cd_36 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文
第十四条　建立旗县、苏木乡镇、嘎查村、机电井管理人员四级地下水保护与管理责任体系，明确工作责任。旗县、苏木乡镇、嘎查村的地下水保护与管理责任人由旗县级人民政府组织确定。
嘎查村应当根据需要配备专职或者兼职机电井管理人员，划定地下水管护责任区，对所辖农业机电井实行网格化管理。
机电井管理人员应当履行下列职责：
（一）巡查管护农业机电井，确保机电井以及计量监测设施正常运转；
（二）督促落实地下水保护和管理制度措施；
（三）制止、举报违反地下水保护和管理制度措施及其他破坏地下水的违法行为；
（四）配合有关部门开展地下水保护、管理具体工作。
分项义务 · 「机电井管理人员应当履行下列职责：」
-/
def check_68fb8c479f28_14 := review .obligation 4
theorem rule_68fb8c479f28_14 (xs : List Item) :
    check_68fb8c479f28_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_68fb8c479f28_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_68fb8c479f28_14 (List.replicate 4 .yes) = .clear := by decide
example : check_68fb8c479f28_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_68fb8c479f28_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第十三条　地方金融组织从事金融活动，应当遵守下列规定：
（一）按照许可或者批准的经营范围、区域提供金融产品与服务；
（二）建立健全内部控制、风险管理、资产质量、损失准备等制度规则，依法履行反洗钱、反恐怖融资义务；
（三）推介金融产品与服务应当如实履行告知义务，提示风险，及时充分披露相关信息；
（四）签订合法规范的金融服务合同，加强消费者和投资者个人金融信息保护；
（五）完善投诉受理、处理程序，及时妥善解决与消费者和投资者的争议；
（六）国家和自治区有关金融活动的其他规定。
分项义务 · 「地方金融组织从事金融活动，应当遵守下列规定：」
-/
def check_a9879d8c88d0_13 := review .obligation 6
theorem rule_a9879d8c88d0_13 (xs : List Item) :
    check_a9879d8c88d0_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a9879d8c88d0_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a9879d8c88d0_13 (List.replicate 6 .yes) = .clear := by decide
example : check_a9879d8c88d0_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_a9879d8c88d0_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第二十五条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放日常管理制度，并公告不同类别生活垃圾的投放时间、地点、方式等；
（二）开展生活垃圾分类知识宣传，普及分类投放知识；
（三）按照分类标准和实际需要设置生活垃圾分类收集点位、收集容器、设施，并保持分类收集容器、设施完好、整洁、美观，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（四）引导、监督单位和个人分类投放生活垃圾；
（五）对不按照规定分类投放生活垃圾，劝阻或者制止无效的，及时向当地生活垃圾管理部门或者苏木乡镇人民政府、街道办事处报告；
（六）将分类投放的生活垃圾交由符合规定的单位分类收集、运输。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_e14b1fca1121_25 := review .obligation 6
theorem rule_e14b1fca1121_25 (xs : List Item) :
    check_e14b1fca1121_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e14b1fca1121_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e14b1fca1121_25 (List.replicate 6 .yes) = .clear := by decide
example : check_e14b1fca1121_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_e14b1fca1121_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第二十八条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备专用车辆和人员，车辆应当密闭、整洁、完好、有明显的生活垃圾类别标识；
（二）按时分类收集生活垃圾并分类运输至规定的转运站或者处理场所；
（三）清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（四）建立台账记录生活垃圾的来源、种类、数量、去向等信息，并定期向所在地的旗县级人民政府生活垃圾管理部门备案；
（五）不得将已分类投放的生活垃圾混合收集、混合运输；
（六）运输过程中不得沿途丢弃、遗撒生活垃圾或者滴漏渗滤液。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_e14b1fca1121_28 := review .obligation 6
theorem rule_e14b1fca1121_28 (xs : List Item) :
    check_e14b1fca1121_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e14b1fca1121_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e14b1fca1121_28 (List.replicate 6 .yes) = .clear := by decide
example : check_e14b1fca1121_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_e14b1fca1121_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第三十条　生活垃圾处理单位应当遵守下列规定：
（一）按照有关规定接收生活垃圾；
（二）建立应急保障措施，保持生活垃圾处理设施安全运行；
（三）按照技术规范、操作规程和污染控制标准处理生活垃圾；
（四）按照规定及时治理生活垃圾处理过程中产生的污水、废气、废渣、噪声、粉尘等，防止次生污染；
（五）按照国家有关规定，安装使用监测设备，并与所在地生态环境主管部门的监控设备联网，实时监测污染物的排放情况，将污染排放数据实时公开；
（六）建立台账记录所处理生活垃圾的运输单位、种类、时间、数量等信息，并定期向所在地生活垃圾管理部门备案。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_e14b1fca1121_30 := review .obligation 6
theorem rule_e14b1fca1121_30 (xs : List Item) :
    check_e14b1fca1121_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e14b1fca1121_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e14b1fca1121_30 (List.replicate 6 .yes) = .clear := by decide
example : check_e14b1fca1121_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_e14b1fca1121_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第十五条　城镇体系规划应当包括下列内容：
（一）区域城乡统筹发展总体要求；
（二）资源利用与资源生态环境保护的目标、要求和措施；
（三）城乡空间和规模控制要求；
（四）与城乡空间布局相协调的区域综合交通体系；
（五）城乡基础设施支撑体系；
（六）空间开发管制要求；
（七）对下层次城乡规划编制的要求；
（八）保障规划实施的政策措施。
限制建设区和禁止建设区的管制要求、重要资源和生态环境保护目标、区域性重大基础设施布局等应当作为城镇体系规划的强制性内容。
分项义务 · 「城镇体系规划应当包括下列内容：」
-/
def check_cb61adabdd67_15 := review .obligation 8
theorem rule_cb61adabdd67_15 (xs : List Item) :
    check_cb61adabdd67_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_cb61adabdd67_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_cb61adabdd67_15 (List.replicate 8 .yes) = .clear := by decide
example : check_cb61adabdd67_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_cb61adabdd67_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第二十条　控制性详细规划应当包括下列内容：
（一）土地使用性质及其兼容性等用地功能控制要求；
（二）容积率、建筑高度、建筑密度、绿地率等用地指标；
（三）基础设施、公共服务设施、公共安全设施的用地规模、范围及具体控制要求，地下管线控制要求；
（四）基础设施用地的控制界限、各类绿地范围的控制线、历史文化街区和历史建筑的保护范围界线、地表水体保护和控制的地域界线及控制要求。
地块的主要用途，建筑密度、建筑高度、容积率、绿地率、基础设施和公共服务设施配套规定应当作为控制性详细规划的强制性内容。
分项义务 · 「控制性详细规划应当包括下列内容：」
-/
def check_cb61adabdd67_20 := review .obligation 4
theorem rule_cb61adabdd67_20 (xs : List Item) :
    check_cb61adabdd67_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cb61adabdd67_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cb61adabdd67_20 (List.replicate 4 .yes) = .clear := by decide
example : check_cb61adabdd67_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_cb61adabdd67_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第三十二条　申请核发选址意见书，建设单位应当提交下列材料：
（一）选址申请文件；
（二）有关部门同意建设项目开展前期工作的文件或者项目建议书批复文件；
（三）具有相应资质等级的城乡规划编制单位编制的建设项目选址研究报告；
（四）选址位置图、平面布置图；
（五）法律、法规规定的其他材料。
分项义务 · 「申请核发选址意见书，建设单位应当提交下列材料：」
-/
def check_cb61adabdd67_32 := review .obligation 5
theorem rule_cb61adabdd67_32 (xs : List Item) :
    check_cb61adabdd67_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cb61adabdd67_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cb61adabdd67_32 (List.replicate 5 .yes) = .clear := by decide
example : check_cb61adabdd67_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb61adabdd67_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第五十一条　有下列情形之一的，组织编制机关方可按照规定权限和程序修改城镇体系规划、城市总体规划、镇总体规划：
（一）上级人民政府制定的城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）因国务院批准重大建设工程确需修改规划的；
（四）经评估确需修改规划的；
（五）城乡规划的审批机关认为应当修改规划的其他情形。
修改城镇体系规划、城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；修改涉及城市总体规划、镇总体规划强制性内容的，应当先向原审批机关提出专题报告，经同意后，方可编制修改方案。
盟辖旗县人民政府所在地镇的总体规划需要修改的，应当经盟行政公署审查同意后，向原审批机关报告。
修改后的城镇体系规划、城市总体规划、镇总体规划，应当依照本条例第十四条、第十六条、第十七条规定的审批程序报批。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定权限和程序修改城镇体系规划、城市总体规划、镇总体规划：」
-/
def check_cb61adabdd67_51 := review .alternative 5
theorem rule_cb61adabdd67_51 (xs : List Item) :
    check_cb61adabdd67_51 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_cb61adabdd67_51 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_cb61adabdd67_51 (List.replicate 5 .no) = .clear := by decide
example : check_cb61adabdd67_51 (List.replicate 5 .unknown) = .pending := by decide
example : check_cb61adabdd67_51 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第三十九条　热用户不得实施下列行为：
（一）从供热设施中取用供热循环水；
（二）未经供热单位同意，擅自增加供热面积或者改变用热性质；
（三）在供热管道上安装管道泵等改变供热运行方式；
（四）其他妨碍供热设施正常运行的行为。
分项禁止 · 「热用户不得实施下列行为：」
-/
def check_bf8296c44935_39 := review .prohibition 4
theorem rule_bf8296c44935_39 (xs : List Item) :
    check_bf8296c44935_39 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_bf8296c44935_39 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_bf8296c44935_39 (List.replicate 4 .no) = .clear := by decide
example : check_bf8296c44935_39 (List.replicate 4 .unknown) = .pending := by decide
example : check_bf8296c44935_39 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第四十一条　医疗保险经办机构应当建立健全医疗保险各项规章制度，具体履行下列职责：
（一）承办医疗保险参保登记、关系转移接续工作；
（二）核定缴费基数、编制基金预算、决算报表，负责基金的收支核算工作；
（三）负责转诊转院、门诊特殊慢性病、异地就医管理的经办工作；
（四）负责与统筹区内有资质的医疗机构、零售药店签订服务协议，开展定点服务管理工作；
（五）按照规定审核、支付医疗保险费用，负责基本医疗保险制度运行情况的统计分析等业务工作；
（六）法律法规规定的其他职责。
分项义务 · 「医疗保险经办机构应当建立健全医疗保险各项规章制度，具体履行下列职责：」
-/
def check_0900a18a86fb_41 := review .obligation 6
theorem rule_0900a18a86fb_41 (xs : List Item) :
    check_0900a18a86fb_41 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0900a18a86fb_41 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0900a18a86fb_41 (List.replicate 6 .yes) = .clear := by decide
example : check_0900a18a86fb_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_0900a18a86fb_41 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第四十二条　定点医疗机构应当履行下列职责：
（一）核实城镇基本医疗保险就诊患者的真实身份；
（二）为参保患者提供健康教育、政策咨询、诊疗项目的解答；
（三）按照国家和自治区制定的医疗技术标准和操作规范为参保患者提供诊治服务；
（四）执行城镇基本医疗保险药品目录、诊疗项目、医疗服务设施标准；
（五）基本医疗保险制度和服务协议规定的其他职责。
分项义务 · 「定点医疗机构应当履行下列职责：」
-/
def check_0900a18a86fb_42 := review .obligation 5
theorem rule_0900a18a86fb_42 (xs : List Item) :
    check_0900a18a86fb_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0900a18a86fb_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0900a18a86fb_42 (List.replicate 5 .yes) = .clear := by decide
example : check_0900a18a86fb_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_0900a18a86fb_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第四十三条　定点零售药店应当履行下列职责：
（一）执行国家和自治区城镇基本医疗保险和药品营销政策，配合做好业务咨询；
（二）指定专人、开设窗口，配合医疗保险经办机构开展医疗保险服务；
（三）营业期间至少有一名药剂师在岗，做到供药安全有效；
（四）基本医疗保险制度和服务协议规定的其他职责。
分项义务 · 「定点零售药店应当履行下列职责：」
-/
def check_0900a18a86fb_43 := review .obligation 4
theorem rule_0900a18a86fb_43 (xs : List Item) :
    check_0900a18a86fb_43 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0900a18a86fb_43 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0900a18a86fb_43 (List.replicate 4 .yes) = .clear := by decide
example : check_0900a18a86fb_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_0900a18a86fb_43 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第三十三条　存在粉尘爆炸危险的作业场所，应当符合下列规定：
（一）作业场所应当符合标准要求，禁止将作业场所设置在居民区、不符合规定的多层房、安全距离不符合规定的厂房内；
（二）按照标准设计、安装、使用和维护通风除尘系统，按照规定检测和清理粉尘，在除尘系统停运期间或者粉尘超标时，应当立即停止作业并撤出作业人员；
（三）按照标准使用防爆电气设备，落实防雷、防静电等措施，禁止在作业场所使用各类明火和违规使用作业工具；
（四）执行安全操作规程和劳动防护制度。
存在铝、镁等金属粉尘的作业场所，应当配备铝、镁等金属粉尘生产、收集、贮存的防水防潮设施，防止粉尘遇湿自燃。
分项义务 · 「存在粉尘爆炸危险的作业场所，应当符合下列规定：」
-/
def check_fafc701849f9_33 := review .obligation 4
theorem rule_fafc701849f9_33 (xs : List Item) :
    check_fafc701849f9_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fafc701849f9_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fafc701849f9_33 (List.replicate 4 .yes) = .clear := by decide
example : check_fafc701849f9_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_fafc701849f9_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第三十七条　人员密集场所应当符合下列规定：
（一）重点安全防范部位设置明显的安全警示标志，配置安全设施、设备，并保障正常使用；
（二）配备检测报警装置以及应急广播、指挥系统和应急照明、消防等设施、设备，并保障正常使用；
（三）按照标准设置备用电源，选用、安装电气设备、设施，规范敷设电气线路；
（四）辨识危险有害因素，规范危险物品使用和管理；
（五）容纳人数符合核定数量；
（六）法律、法规规定的其他情形。
分项义务 · 「人员密集场所应当符合下列规定：」
-/
def check_fafc701849f9_37 := review .obligation 6
theorem rule_fafc701849f9_37 (xs : List Item) :
    check_fafc701849f9_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fafc701849f9_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fafc701849f9_37 (List.replicate 6 .yes) = .clear := by decide
example : check_fafc701849f9_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_fafc701849f9_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第十五条　宗教院校应当履行下列职责：
（一）加强宗教人才队伍建设，做好宗教教职人员教育培养工作；
（二）对在校学生进行教育管理，建立学生档案；
（三）开展爱国主义教育、法治教育和宗教教育，加强宗教思想建设和宗教文化研究，保持基本信仰、核心教义和礼仪制度，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化、符合民族团结进步要求的阐释；
（四）对宗教团体、宗教活动场所工作人员进行培训。
分项义务 · 「宗教院校应当履行下列职责：」
-/
def check_2e018201071f_15 := review .obligation 4
theorem rule_2e018201071f_15 (xs : List Item) :
    check_2e018201071f_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2e018201071f_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2e018201071f_15 (List.replicate 4 .yes) = .clear := by decide
example : check_2e018201071f_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_2e018201071f_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第五十八条　苏木乡镇人民政府、街道办事处在旗县级人民政府宗教事务部门的指导下，做好本辖区内的宗教事务管理工作，履行下列职责：
（一）宣传贯彻宗教政策和法律法规，积极引导宗教与社会主义社会相适应；
（二）将宗教工作纳入社会治安综合治理和评价考核体系；
（三）配合相关部门做好宗教活动场所的消防、食品、基建房屋、重大宗教活动等安全检查，开展突发事件应急演练，排查宗教领域不稳定因素；
（四）对乱建宗教活动场所、滥塑宗教造像和擅自设立宗教活动点等违法行为进行排查治理，维护辖区正常的宗教活动秩序；
（五）对临时活动点进行监督管理。
苏木乡镇人民政府、街道办事处发现违法宗教活动，应当及时报告所在地旗县级人民政府宗教事务部门。
分项义务 · 「苏木乡镇人民政府、街道办事处在旗县级人民政府宗教事务部门的指导下，做好本辖区内的宗教事务管理工作，履行下列职责：」
-/
def check_2e018201071f_58 := review .obligation 5
theorem rule_2e018201071f_58 (xs : List Item) :
    check_2e018201071f_58 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e018201071f_58 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e018201071f_58 (List.replicate 5 .yes) = .clear := by decide
example : check_2e018201071f_58 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e018201071f_58 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第五十九条　嘎查村民委员会、居民委员会应当依法协助人民政府管理宗教事务，履行下列职责：
（一）开展宗教政策与法律法规宣传，教育引导群众自觉抵制封建迷信、邪教和非法宗教活动；
（二）协助处理好与宗教活动场所、信教公民有关的矛盾纠纷，维护信教公民与不信教公民之间的团结；
（三）及时反映非法宗教活动情况，协助有关部门依法查处涉及宗教事务的违法行为。
分项义务 · 「嘎查村民委员会、居民委员会应当依法协助人民政府管理宗教事务，履行下列职责：」
-/
def check_2e018201071f_59 := review .obligation 3
theorem rule_2e018201071f_59 (xs : List Item) :
    check_2e018201071f_59 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2e018201071f_59 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2e018201071f_59 (List.replicate 3 .yes) = .clear := by decide
example : check_2e018201071f_59 (List.replicate 3 .unknown) = .pending := by decide
example : check_2e018201071f_59 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文
第九条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_527de15b9cc5_9 := review .obligation 8
theorem rule_527de15b9cc5_9 (xs : List Item) :
    check_527de15b9cc5_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_527de15b9cc5_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_527de15b9cc5_9 (List.replicate 8 .yes) = .clear := by decide
example : check_527de15b9cc5_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_527de15b9cc5_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文
第六十五条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者苏木、乡、民族乡、镇的人民代表大会报告：」
-/
def check_527de15b9cc5_65 := review .alternative 2
theorem rule_527de15b9cc5_65 (xs : List Item) :
    check_527de15b9cc5_65 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_527de15b9cc5_65 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_527de15b9cc5_65 (List.replicate 2 .no) = .clear := by decide
example : check_527de15b9cc5_65 (List.replicate 2 .unknown) = .pending := by decide
example : check_527de15b9cc5_65 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文
第六十六条　代表有下列情形之一的，其代表资格终止：
（一）自治区各级人民代表大会代表迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_527de15b9cc5_66 := review .alternative 7
theorem rule_527de15b9cc5_66 (xs : List Item) :
    check_527de15b9cc5_66 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_527de15b9cc5_66 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_527de15b9cc5_66 (List.replicate 7 .no) = .clear := by decide
example : check_527de15b9cc5_66 (List.replicate 7 .unknown) = .pending := by decide
example : check_527de15b9cc5_66 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第十九条　承包期内，发包方不得调整承包地。
承包期内有下列情形之一，对个别农牧户之间承包的耕地或者草地需要适当调整的，应当经本集体经济组织成员的嘎查村民会议三分之二以上成员或者三分之二以上嘎查村民代表同意，并报苏木乡镇人民政府和旗县级人民政府农牧、林业和草原等主管部门批准：
（一）因自然灾害严重毁损承包地的；
（二）因土地被依法征收、征用，失去土地的农牧户自愿放弃补偿费和安置费，要求继续承包土地，且本集体经济组织有条件给予调整的；
（三）国家法律、法规规定的其他情形。
土地承包合同约定不得调整承包地的，按照其约定。
列举情形之一 · 「承包期内有下列情形之一，对个别农牧户之间承包的耕地或者草地需要适当调整的，应当经本集体经济组织成员的嘎查村民会议三分之二以上成员或者三分之二以上嘎查村民代表同意，并报苏木乡镇人民政府和旗县级人民政府农牧、林业和草原等主管部门批准：」
-/
def check_b4e427d19eb2_19 := review .alternative 3
theorem rule_b4e427d19eb2_19 (xs : List Item) :
    check_b4e427d19eb2_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b4e427d19eb2_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b4e427d19eb2_19 (List.replicate 3 .no) = .clear := by decide
example : check_b4e427d19eb2_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_b4e427d19eb2_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第三十三条　有下列情形之一的，应当解除或者终止土地承包合同，并由登记机构依法收回土地承包经营权证：
（一）承包方书面通知发包方，自愿交回全部承包土地的；
（二）承包地依法被全部征收的；
（三）承包耕地或者草地的农牧户消亡的；
（四）发包方依法收回的；
（五）国家法律、法规规定的其他情形。
承包方无正当理由拒绝交回土地承包经营权证的，由原登记机构注销土地承包经营权证，并予以公告。
列举情形之一 · 「有下列情形之一的，应当解除或者终止土地承包合同，并由登记机构依法收回土地承包经营权证：」
-/
def check_b4e427d19eb2_33 := review .alternative 5
theorem rule_b4e427d19eb2_33 (xs : List Item) :
    check_b4e427d19eb2_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b4e427d19eb2_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b4e427d19eb2_33 (List.replicate 5 .no) = .clear := by decide
example : check_b4e427d19eb2_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_b4e427d19eb2_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第九条　反恐怖主义工作领导机构应当履行下列职责：
（一）制定和组织实施反恐怖主义工作规划、计划、方案、预案；
（二）建立和落实反恐怖主义工作责任制，明确反恐怖主义工作领导机构成员单位、工作联系单位及其职责；
（三）组织和督促成员单位、工作联系单位建立反恐怖主义工作联动配合机制，开展反恐怖主义情报侦察、安全防范、应对处置、边境管控等工作；
（四）组织和指挥本地区反恐怖主义专项行动和恐怖事件的应对处置工作；
（五）组织开展反恐怖主义法律、法规、政策等宣传教育和防范技能培训；
（六）建立反恐怖主义工作奖励、监督和责任追究制度，监督、检查有关部门和单位落实反恐怖主义工作情况；
（七）法律、法规规定的其他职责。
分项义务 · 「反恐怖主义工作领导机构应当履行下列职责：」
-/
def check_54f2369f4c56_9 := review .obligation 7
theorem rule_54f2369f4c56_9 (xs : List Item) :
    check_54f2369f4c56_9 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_54f2369f4c56_9 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_54f2369f4c56_9 (List.replicate 7 .yes) = .clear := by decide
example : check_54f2369f4c56_9 (List.replicate 7 .unknown) = .pending := by decide
example : check_54f2369f4c56_9 (List.replicate 6 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第十条　反恐怖主义工作领导机构成员单位、工作联系单位应当履行下列职责：
（一）落实反恐怖主义工作责任制，将反恐怖主义工作列入本行业、本系统、本单位工作规划，建立健全工作机制和责任体系，明确责任部门和人员；
（二）制定反恐怖主义安全防范规范和恐怖事件应对处置预案，开展反恐怖主义宣传教育、防范技能培训和应对处置演练；
（三）开展反恐怖主义安全隐患排查和风险评估；
（四）指导和监督本行业、本系统重点目标管理单位落实反恐怖主义工作安全防范措施和防范标准；
（五）在反恐怖主义预警与响应、重大活动和重要时间节点等实施应对处置预案；
（六）根据反恐怖主义工作领导机构部署，参与恐怖事件防范和应对处置；
（七）定期向同级反恐怖主义工作领导机构和上级行业主管部门报告反恐怖主义工作情况；
（八）法律、法规规定的其他职责。
分项义务 · 「反恐怖主义工作领导机构成员单位、工作联系单位应当履行下列职责：」
-/
def check_54f2369f4c56_10 := review .obligation 8
theorem rule_54f2369f4c56_10 (xs : List Item) :
    check_54f2369f4c56_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_54f2369f4c56_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_54f2369f4c56_10 (List.replicate 8 .yes) = .clear := by decide
example : check_54f2369f4c56_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_54f2369f4c56_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第十一条　公安机关作为反恐怖主义工作领导机构成员单位，同时履行下列职责：
（一）落实反恐怖主义工作领导机构部署和要求，统筹组织反恐怖主义基础工作；
（二）开展反恐怖主义情报信息的搜集研判、核查监测，通报、预警恐怖事件风险；
（三）预防、制止恐怖主义违法犯罪活动，开展涉嫌恐怖活动调查、开展恐怖事件立案侦查以及应对处置；
（四）开展日常巡逻防控，加强对重点目标的巡逻、检查；
（五）指导、监督有关单位做好反恐怖主义安全防范工作；
（六）法律、法规规定的其他职责。
分项义务 · 「公安机关作为反恐怖主义工作领导机构成员单位，同时履行下列职责：」
-/
def check_54f2369f4c56_11 := review .obligation 6
theorem rule_54f2369f4c56_11 (xs : List Item) :
    check_54f2369f4c56_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_54f2369f4c56_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_54f2369f4c56_11 (List.replicate 6 .yes) = .clear := by decide
example : check_54f2369f4c56_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_54f2369f4c56_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文
第二十二条　妇女的人格尊严不受侵犯。禁止实施下列行为：
（一）通过广播、电视、报刊、网络等传播贬低损害妇女人格尊严的内容；
（二）在广告宣传、商业经营等活动中贬低损害妇女人格尊严；
（三）捏造、歪曲事实对妇女进行侮辱、诽谤；
（四）以刺探、侵扰、泄露、公开、传播等方式侵害妇女隐私；
（五）对妇女进行猥亵或者性骚扰；
（六）其他侵害妇女人格尊严的行为。
妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护。
分项禁止 · 「禁止实施下列行为：」
-/
def check_f4b089e6a679_22 := review .prohibition 6
theorem rule_f4b089e6a679_22 (xs : List Item) :
    check_f4b089e6a679_22 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_f4b089e6a679_22 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_f4b089e6a679_22 (List.replicate 6 .no) = .clear := by decide
example : check_f4b089e6a679_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_f4b089e6a679_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第十四条　嘎查村民选举委员会履行下列职责：
（一）组织嘎查村民学习有关选举方面的法律、法规和政策；
（二）依法制订嘎查村选举工作实施方案；
（三）确定和培训选举工作人员；
（四）组织登记参加选举的嘎查村民，审查登记参加选举的嘎查村民资格，公布登记参加选举的嘎查村民名单，发放参选证；
（五）组织登记参加选举的嘎查村民提名推荐、协商候选人，审查确定并公布正式候选人名单；
（六）确定并公布选举日期、投票时间、投票地点、投票方式；
（七）准备嘎查村民委员会候选人预选票、选票、委托书和票箱；
（八）主持召开选举大会，组织投票选举，公布并上报选举结果；
（九）处理选举中出现的问题；
（十）确认选举无效和当选无效；
（十一）总结选举工作，建立选举工作档案；
（十二）办理选举工作中的其他事项。
分项义务 · 「嘎查村民选举委员会履行下列职责：」
-/
def check_701d4899eb57_14 := review .obligation 12
theorem rule_701d4899eb57_14 (xs : List Item) :
    check_701d4899eb57_14 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_701d4899eb57_14 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_701d4899eb57_14 (List.replicate 12 .yes) = .clear := by decide
example : check_701d4899eb57_14 (List.replicate 12 .unknown) = .pending := by decide
example : check_701d4899eb57_14 (List.replicate 11 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第二十三条　从事修理、加工业的经营者，应当事先告知消费者修理、加工所需要的零部件、材料、期限、费用等真实情况，经消费者同意后，再作修理、加工，并保证修理、加工质量。
经营者在履行前款规定的义务时，不得有下列行为：
（一）故意损坏或者更换不需要更换的零配件和整件；
（二）偷换加工、修理的物品或者原材料、零配件；
（三）虚列加工、修理项目或者谎称更换零配件；
（四）使用以假充真、以次充好的零配件；
（五）擅自提高收费标准。
经营者对修理、加工项目的质量，应当达到其承诺的标准；没有承诺的，应当达到同行业的相关标准。
分项禁止 · 「经营者在履行前款规定的义务时，不得有下列行为：」
-/
def check_ea70e8b522a3_23 := review .prohibition 5
theorem rule_ea70e8b522a3_23 (xs : List Item) :
    check_ea70e8b522a3_23 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ea70e8b522a3_23 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ea70e8b522a3_23 (List.replicate 5 .no) = .clear := by decide
example : check_ea70e8b522a3_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_ea70e8b522a3_23 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第十三条　公民、法人或者其他组织申请行政复议应当提交下列材料：
（一）行政复议申请书；
（二）申请人的身份证明材料；
（三）申请人与被复议的行政行为具有利害关系的材料；
（四）法律法规规定的其他材料。
公民、法人或者其他组织委托他人代为申请的，应当提交申请人与受托人的身份证明和授权委托书。
分项义务 · 「公民、法人或者其他组织申请行政复议应当提交下列材料：」
-/
def check_87f5d04844de_13 := review .obligation 4
theorem rule_87f5d04844de_13 (xs : List Item) :
    check_87f5d04844de_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_87f5d04844de_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_87f5d04844de_13 (List.replicate 4 .yes) = .clear := by decide
example : check_87f5d04844de_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_87f5d04844de_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第十四条　行政复议申请书应当载明下列事项：
（一）申请人姓名或者名称、住址或者住所、联系方式；
（二）被申请人的名称；
（三）行政复议请求、申请行政复议的主要事实和理由；
（四）申请人的签名或者盖章；
（五）申请行政复议的日期。
分项义务 · 「行政复议申请书应当载明下列事项：」
-/
def check_87f5d04844de_14 := review .obligation 5
theorem rule_87f5d04844de_14 (xs : List Item) :
    check_87f5d04844de_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87f5d04844de_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87f5d04844de_14 (List.replicate 5 .yes) = .clear := by decide
example : check_87f5d04844de_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_87f5d04844de_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第十七条　行政复议答复书应当载明下列事项：
（一）被申请人名称、住所、法定代表人姓名以及职务；
（二）被申请人作出行政行为的事实、证据、理由以及法律依据；
（三）对申请人的行政复议请求的意见和理由；
（四）被申请人印章；
（五）作出答复的日期。
分项义务 · 「行政复议答复书应当载明下列事项：」
-/
def check_87f5d04844de_17 := review .obligation 5
theorem rule_87f5d04844de_17 (xs : List Item) :
    check_87f5d04844de_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_87f5d04844de_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_87f5d04844de_17 (List.replicate 5 .yes) = .clear := by decide
example : check_87f5d04844de_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_87f5d04844de_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第二十六条　行政复议决定书应当载明下列事项：
（一）当事人的基本情况；
（二）当事人主张的事实、理由、依据、请求等；
（三）行政复议机关认定的事实、理由和适用的法律、法规、规章；
（四）行政复议结论；
（五）申请人不服行政复议决定的救济途径和期限；
（六）作出行政复议决定的日期。
分项义务 · 「行政复议决定书应当载明下列事项：」
-/
def check_87f5d04844de_26 := review .obligation 6
theorem rule_87f5d04844de_26 (xs : List Item) :
    check_87f5d04844de_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_87f5d04844de_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_87f5d04844de_26 (List.replicate 6 .yes) = .clear := by decide
example : check_87f5d04844de_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_87f5d04844de_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第八条　上道路行驶的机动车，除应当遵守道路交通安全法律、法规有关规定外，还应当符合下列规定：
（一）不得在机动车和机动车号牌上安装、喷涂、粘贴影响号牌识别、影响交通技术监控信息接收的装置，机动车号牌应当使用专用固封装置，不得使用可翻转、拆卸的号牌架；
（二）车身两侧的车窗和前后窗不得粘贴、喷涂妨碍驾驶视线的文字、图案，不得使用镜面反光遮阳膜，车体不得粘贴、喷涂影响机动车特征及号牌识别的文字、图案；
（三）重型中型载货汽车、爆炸品和剧毒化学品运输车、三轮汽车、低速载货汽车、拖拉机、联合收割机上道路行驶，应当在车辆尾部和侧面粘贴、悬挂能够显示车辆轮廓及所载物品轮廓等特征的发光、反光标识或者灯具，并且在车辆行驶过程中保持清晰、完整，不得遮挡、污损；
（四）校车、公路客车和旅游客车、危险货物运输车、半挂牵引车和总质量大于等于12吨的货车应当安装使用符合国家标准的行驶记录设备，机动车所有人或者驾驶人应当保持行驶记录设备的正常运行；
（五）婴幼儿乘坐家庭乘用车时应当使用儿童安全座椅。
分项义务 · 「上道路行驶的机动车，除应当遵守道路交通安全法律、法规有关规定外，还应当符合下列规定：」
-/
def check_01492ff1935c_8 := review .obligation 5
theorem rule_01492ff1935c_8 (xs : List Item) :
    check_01492ff1935c_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_01492ff1935c_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_01492ff1935c_8 (List.replicate 5 .yes) = .clear := by decide
example : check_01492ff1935c_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_01492ff1935c_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第三十五条　机动车变更车道时，应当遵守下列规定：
（一）在普通道路上提前100米至50米开启转向灯，在高速公路上提前150米至100米开启转向灯；
（二）不得一次变更两条以上机动车道；
（三）同方向行驶左右两侧车道的车辆向中间车道变更时，右侧车道的车辆让左侧车道的车辆先行。
分项义务 · 「机动车变更车道时，应当遵守下列规定：」
-/
def check_01492ff1935c_35 := review .obligation 3
theorem rule_01492ff1935c_35 (xs : List Item) :
    check_01492ff1935c_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_01492ff1935c_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_01492ff1935c_35 (List.replicate 3 .yes) = .clear := by decide
example : check_01492ff1935c_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_01492ff1935c_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第三十六条　车辆通过没有交通信号控制的交叉路口时，应当遵守下列规定：
（一）右方道路的来车直行，本道车直行或者转弯时，本道车让右道车先行；
（二）右方道路的来车转弯，本道车也转弯时，本道车让右道车先行；
（三）右方道路的来车转弯，本道车直行时，右道车让本道车先行。
分项义务 · 「车辆通过没有交通信号控制的交叉路口时，应当遵守下列规定：」
-/
def check_01492ff1935c_36 := review .obligation 3
theorem rule_01492ff1935c_36 (xs : List Item) :
    check_01492ff1935c_36 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_01492ff1935c_36 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_01492ff1935c_36 (List.replicate 3 .yes) = .clear := by decide
example : check_01492ff1935c_36 (List.replicate 3 .unknown) = .pending := by decide
example : check_01492ff1935c_36 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第三十七条　车辆通过交叉路口，相对方向同时被放行时应当遵守下列规定：
（一）右转弯的机动车应当让相对方向左转弯的车辆、同向直行的非机动车、行人先行；
（二）左转弯的车辆让相对方向直行的车辆、行人先行。
分项义务 · 「车辆通过交叉路口，相对方向同时被放行时应当遵守下列规定：」
-/
def check_01492ff1935c_37 := review .obligation 2
theorem rule_01492ff1935c_37 (xs : List Item) :
    check_01492ff1935c_37 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_01492ff1935c_37 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_01492ff1935c_37 (List.replicate 2 .yes) = .clear := by decide
example : check_01492ff1935c_37 (List.replicate 2 .unknown) = .pending := by decide
example : check_01492ff1935c_37 (List.replicate 1 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第三十九条　机动车在道路上临时停车，应当遵守下列规定：
（一）按照顺行方向，车身右侧紧靠道路边缘停靠；
（二）机动车驾驶人不得离车，机动车应当开启危险报警闪光灯。
分项义务 · 「机动车在道路上临时停车，应当遵守下列规定：」
-/
def check_01492ff1935c_39 := review .obligation 2
theorem rule_01492ff1935c_39 (xs : List Item) :
    check_01492ff1935c_39 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_01492ff1935c_39 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_01492ff1935c_39 (List.replicate 2 .yes) = .clear := by decide
example : check_01492ff1935c_39 (List.replicate 2 .unknown) = .pending := by decide
example : check_01492ff1935c_39 (List.replicate 1 .no) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第五十八条　机动车驾驶人有下列行为之一的，处警告或者50元罚款：
（一）在设有乘降站点的道路上，驾驶客运机动车在乘降站点以外的地点停车上下乘客的；
（二）驾驶拖拉机驶入禁止通行的道路的；
（三）驾驶摩托车时手离开车把或者在车把上悬挂物品的；
（四）驾驶两轮摩托车、轻便摩托车时不戴安全头盔的；
（五）驾驶摩托车违反载人规定的；
（六）机动车行驶时，不使用安全带的；
（七）上道路行驶的机动车未悬挂、放置检验合格标志、保险标志的；
（八）未随车携带行驶证、驾驶证的；
（九）违反规定使用喇叭的；
（十）在同车道行驶中，违反规定不与前车保持必要的安全距离的；
（十一）违反机动车停放、临时停车规定且驾驶人不在现场或者驾驶人虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的；
（十二）机动车在单位院内、居民区内不低速行驶、不避让行人的；
（十三）向车外抛洒物品的。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处警告或者50元罚款：」
-/
def check_01492ff1935c_58 := review .alternative 13
theorem rule_01492ff1935c_58 (xs : List Item) :
    check_01492ff1935c_58 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_01492ff1935c_58 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_01492ff1935c_58 (List.replicate 13 .no) = .clear := by decide
example : check_01492ff1935c_58 (List.replicate 13 .unknown) = .pending := by decide
example : check_01492ff1935c_58 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第五十九条　机动车驾驶人有下列行为之一的，处警告或者100元罚款：
（一）驾驶机动车违反路口通行规定的；
（二）遇有前方机动车停车排队等候或者缓慢行驶时，在人行横道、网状线区域内停车的；
（三）违反机动车载物或者载人规定的；
（四）机动车行经积水路面、漫水路或者漫水桥时未低速通过的；
（五）驾驶安全设施不全、机件不符合技术标准的机动车的；
（六）在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶人视线的物品的；
（七）行经人行横道未减速行驶，或者行经没有交通信号的道路时，遇行人横过道路未避让的；
（八）在机动车未停稳时上下人或者车门、车厢没有关好时行车的；
（九）驾驶机动车下陡坡时熄火、空挡滑行的；
（十）驾驶不按照规定安装、使用行驶记录设备的机动车的；
（十一）遇前方机动车停车排队等候或者缓慢行驶时，未依次交替驶入车道减少后的路口、路段的；
（十二）驾驶机动车不按照规定车道行驶或者违反规定使用专用车道的；
（十三）驾驶机动车时使用手持电话、观看电视或者有其他妨碍安全行车行为的；
（十四）车辆进出道路没有让已在道路内正常通行的车辆、行人优先通行的。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处警告或者100元罚款：」
-/
def check_01492ff1935c_59 := review .alternative 14
theorem rule_01492ff1935c_59 (xs : List Item) :
    check_01492ff1935c_59 xs = .matched ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 14 xs
example : check_01492ff1935c_59 (.yes :: List.replicate 13 .unknown) = .matched := by decide
example : check_01492ff1935c_59 (List.replicate 14 .no) = .clear := by decide
example : check_01492ff1935c_59 (List.replicate 14 .unknown) = .pending := by decide
example : check_01492ff1935c_59 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第六十一条　机动车驾驶人有下列行为之一的，处200元罚款：
（一）驾驶证超过有效期仍驾驶机动车或者驾驶证丢失、损毁、被依法扣留期间、违法记分达到12分仍驾驶机动车的；
（二）使用他人机动车驾驶证驾驶机动车的；
（三）驾驶无机动车行驶证、车辆号牌、保险标志、检验合格标志机动车的；
（四）驾驶机动车逆向行驶的；
（五）违反规定超车、会车、让行、掉头、倒车、变更车道、使用灯光的；
（六）违反铁路道口、渡口通行规定的；
（七）服用国家管制的精神药品或者麻醉药品、患有妨碍安全驾驶机动车的疾病，或者过度疲劳仍驾驶机动车的；
（八）驾驶机动车遇行人正在通过人行横道时未停车让行的；
（九）实习期内驾驶公共汽车、营运客车、执行任务的特种车辆、载有危险物品的机动车、牵引挂车的机动车的；
（十）驾驶机动车突然变更车道、急停、急转弯，妨碍其他机动车正常行驶的；
（十一）机动车在道路上发生故障或者事故，不按照规定设置警告标志、使用警示灯光的；
（十二）运载危险物品、超限物品违反规定的时间、路线、速度行驶，或者未采取必要的安全措施、未悬挂警示标志的；
（十三）故意遮挡、污损、不按照规定安装机动车号牌，或者在机动车和机动车号牌上安装、喷涂、粘贴影响号牌识别或者交通技术监控信息接收材料的；
（十四）未按照规定喷涂放大的牌号，或者未按照规定粘贴、安装车身反光标识或者灯具的；
（十五）加装压缩天然气或者液化天然气燃料装置，未在规定时限办理变更登记的；
（十六）发生轻微道路交通事故，未将车辆移至不妨碍交通的地点造成拥堵的。
有前款第三项行为的，公安机关交通管理部门应当扣留机动车；当事人提供相应的合法证明或者补办相应的手续后，应当及时退还机动车。
列举情形之一 · 「机动车驾驶人有下列行为之一的，处200元罚款：」
-/
def check_01492ff1935c_61 := review .alternative 16
theorem rule_01492ff1935c_61 (xs : List Item) :
    check_01492ff1935c_61 xs = .matched ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 16 xs
example : check_01492ff1935c_61 (.yes :: List.replicate 15 .unknown) = .matched := by decide
example : check_01492ff1935c_61 (List.replicate 16 .no) = .clear := by decide
example : check_01492ff1935c_61 (List.replicate 16 .unknown) = .pending := by decide
example : check_01492ff1935c_61 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第六十九条　有下列行为之一的，处1000元罚款：
（一）驾驶与驾驶证载明的准驾车型不符的机动车上道路行驶的；
（二）非法安装警报器、标志灯具的；
（三）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（四）违反交通管制的规定强行通行，不听劝阻的；
（五）驾驶拼装或者已达到报废标准的机动车上道路行驶的。
有前款第二项行为的，由公安机关交通管理部门强制拆除、收缴警报器和标志灯具。
有前款第五项行为的，由公安机关交通管理部门予以收缴，强制报废。
列举情形之一 · 「有下列行为之一的，处1000元罚款：」
-/
def check_01492ff1935c_69 := review .alternative 5
theorem rule_01492ff1935c_69 (xs : List Item) :
    check_01492ff1935c_69 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_01492ff1935c_69 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_01492ff1935c_69 (List.replicate 5 .no) = .clear := by decide
example : check_01492ff1935c_69 (List.replicate 5 .unknown) = .pending := by decide
example : check_01492ff1935c_69 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第七十条　有下列行为之一的，处1500元罚款：
（一）造成交通事故后逃逸，尚不构成犯罪的；
（二）故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的；
（三）非法拦截、扣留机动车，不听劝阻，造成交通严重阻塞或者较大财产损失的；
（四）在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，经公安机关交通管理部门责令排除妨碍，拒不执行的。
有前款第四项行为的，由公安机关交通管理部门强制排除妨碍，所需费用由行为人承担。
列举情形之一 · 「有下列行为之一的，处1500元罚款：」
-/
def check_01492ff1935c_70 := review .alternative 4
theorem rule_01492ff1935c_70 (xs : List Item) :
    check_01492ff1935c_70 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_01492ff1935c_70 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_01492ff1935c_70 (List.replicate 4 .no) = .clear := by decide
example : check_01492ff1935c_70 (List.replicate 4 .unknown) = .pending := by decide
example : check_01492ff1935c_70 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第十一条　旗县级以上地方工会、产业工会劳动法律监督委员会应当履行下列职责：
（一）宣传劳动法律、法规、规章和政策；
（二）指导或者参与本地区、本产业所属基层工会的劳动法律监督工作；
（三）对本地区、本产业用人单位遵守劳动法律法规情况实施监督；
（四）受理、交办用人单位违反劳动法律法规的投诉举报，根据情况及时组织调查、协商和处理；
（五）向本级工会和上级工会劳动法律监督委员会报告用人单位违反劳动法律法规的重大情况；
（六）根据本条例规定，提请本级工会发出劳动法律监督提示函、意见书或者建议书；
（七）组织实施工会劳动法律监督员劳动法律知识、安全生产业务等培训，并负责其考核及管理；
（八）办理上级工会劳动法律监督委员会交办的其他事项。
分项义务 · 「旗县级以上地方工会、产业工会劳动法律监督委员会应当履行下列职责：」
-/
def check_2def0354ec73_11 := review .obligation 8
theorem rule_2def0354ec73_11 (xs : List Item) :
    check_2def0354ec73_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2def0354ec73_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2def0354ec73_11 (List.replicate 8 .yes) = .clear := by decide
example : check_2def0354ec73_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_2def0354ec73_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第十二条　基层工会劳动法律监督委员会应当履行下列职责：
（一）对本单位、本区域用人单位遵守劳动法律法规情况实施监督；
（二）受理用人单位违反劳动法律法规的投诉举报，根据情况及时组织调查、协商和处理；
（三）根据本条例规定，提请本级工会向用人单位发出劳动法律监督提示函、意见书；
（四）向本级工会和上级工会劳动法律监督委员会报告用人单位违反劳动法律法规的情况；
（五）办理上级工会劳动法律监督委员会交办的其他事项。
分项义务 · 「基层工会劳动法律监督委员会应当履行下列职责：」
-/
def check_2def0354ec73_12 := review .obligation 5
theorem rule_2def0354ec73_12 (xs : List Item) :
    check_2def0354ec73_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2def0354ec73_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2def0354ec73_12 (List.replicate 5 .yes) = .clear := by decide
example : check_2def0354ec73_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_2def0354ec73_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第十三条　工会劳动法律监督员应当具备下列条件：
（一）拥护中国共产党领导和中国特色社会主义制度；
（二）熟悉劳动法律、法规、规章和政策；
（三）热心维护职工合法权益；
（四）具有履行职责所需的业务能力；
（五）忠于职守、清正廉洁、公道正派；
（六）实施工会劳动法律监督应当具备的其他条件。
工会劳动法律监督员应当经过旗县级以上地方工会培训考核，并取得《工会劳动法律监督员证》。工会劳动法律监督员因任职期满、工作岗位变动、退休等原因，不再担任工会劳动法律监督员的，所在工会或者发证单位应当及时收回其《工会劳动法律监督员证》。
《工会劳动法律监督员证》实行统一编号，证书发放工作由旗县级以上地方工会具体实施。
分项义务 · 「工会劳动法律监督员应当具备下列条件：」
-/
def check_2def0354ec73_13 := review .obligation 6
theorem rule_2def0354ec73_13 (xs : List Item) :
    check_2def0354ec73_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2def0354ec73_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2def0354ec73_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2def0354ec73_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2def0354ec73_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第十四条　工会劳动法律监督员应当履行下列职责：
（一）监督用人单位遵守劳动法律法规，发现侵害职工合法权益的行为及时向本级工会劳动法律监督委员会报告，未设立工会劳动法律监督委员会的向本级工会报告；
（二）参与用人单位劳动违法事件的调查处理及劳动争议调处工作；
（三）办理工会劳动法律监督其他事项。
分项义务 · 「工会劳动法律监督员应当履行下列职责：」
-/
def check_2def0354ec73_14 := review .obligation 3
theorem rule_2def0354ec73_14 (xs : List Item) :
    check_2def0354ec73_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2def0354ec73_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2def0354ec73_14 (List.replicate 3 .yes) = .clear := by decide
example : check_2def0354ec73_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_2def0354ec73_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文
第十四条　志愿者应当履行下列义务：
（一）履行志愿服务承诺或者协议；
（二）维护志愿者和志愿服务组织的形象和声誉；
（三）参与志愿服务组织安排志愿服务活动的，服从志愿服务组织管理，接受必要的培训；
（四）保守志愿服务中知悉的国家秘密、商业秘密，不得泄露志愿服务对象个人隐私和其他依法受保护的信息；
（五）法律、法规和志愿服务组织章程规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_14c79919037a_14 := review .obligation 5
theorem rule_14c79919037a_14 (xs : List Item) :
    check_14c79919037a_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_14c79919037a_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_14c79919037a_14 (List.replicate 5 .yes) = .clear := by decide
example : check_14c79919037a_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_14c79919037a_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文
第十九条　志愿服务组织应当履行下列职责：
（一）建立完善志愿服务工作制度；
（二）负责志愿者招募、注册、考核评价和管理等工作；
（三）为志愿者提供志愿服务所需知识、技能培训和安全教育培训；
（四）为志愿者提供志愿服务必要的物质条件和安全保障，维护志愿者的合法权益；
（五）建立志愿服务档案，如实记录志愿服务信息，无偿出具志愿服务记录证明；
（六）保护志愿者和志愿服务对象的个人信息和隐私；
（七）依法筹集、管理和使用志愿服务活动经费、物资，定期向社会公开使用情况，并接受监督；
（八）组织开展志愿服务的宣传、交流与合作；
（九）法律、法规和志愿服务组织章程规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_14c79919037a_19 := review .obligation 9
theorem rule_14c79919037a_19 (xs : List Item) :
    check_14c79919037a_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_14c79919037a_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_14c79919037a_19 (List.replicate 9 .yes) = .clear := by decide
example : check_14c79919037a_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_14c79919037a_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文
第三十条　志愿者、志愿服务组织、志愿服务对象可以根据需要签订协议，明确当事人的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等。
志愿服务有下列情形之一的，鼓励志愿者、志愿服务组织、志愿服务对象签订书面协议：
（一）对人身安全和身心健康有较大风险的；
（二）在自治区行政区域外开展志愿服务活动的；
（三）连续一个月以上专门从事志愿服务的；
（四）为大型社会活动提供志愿服务的；
（五）开展涉外志愿服务活动的。
自治区人民政府民政部门应当制定书面协议示范文本，为志愿服务协议签订提供指导。
列举情形之一 · 「志愿服务有下列情形之一的，鼓励志愿者、志愿服务组织、志愿服务对象签订书面协议：」
-/
def check_14c79919037a_30 := review .alternative 5
theorem rule_14c79919037a_30 (xs : List Item) :
    check_14c79919037a_30 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_14c79919037a_30 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_14c79919037a_30 (List.replicate 5 .no) = .clear := by decide
example : check_14c79919037a_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_14c79919037a_30 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第四十条　景区内禁止下列行为：
(一)破坏旅游资源和环境；
(二)损坏旅游设施和公共服务设施；
(三)擅自开设旅游服务项目、设立广告设施或者张贴广告；
(四)车辆不按照设置线路行驶以及随意停放；
(五)圈地占点，妨碍旅游者观光、摄影；
(六)擅自摆摊设点或者尾随、拦堵旅游者兜售旅游商品；
(七)随意丢弃垃圾；
(八)制造噪音，影响旅游者正常游览；
(九)法律、法规禁止的其他行为。
有前款规定行为的，景区经营者应当予以制止；不属于景区经营者管理事项的，应当及时向有关部门报告。
分项禁止 · 「景区内禁止下列行为：」
-/
def check_0a3696357db0_40 := review .prohibition 9
theorem rule_0a3696357db0_40 (xs : List Item) :
    check_0a3696357db0_40 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_0a3696357db0_40 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_0a3696357db0_40 (List.replicate 9 .no) = .clear := by decide
example : check_0a3696357db0_40 (List.replicate 9 .unknown) = .pending := by decide
example : check_0a3696357db0_40 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文
第二十九条　档案馆和机关、团体、企业事业单位以及其他组织委托档案服务的，受委托的档案服务企业应当符合下列条件：
（一）具有企业法人资格和相应的经营项目；
（二）具有与从事档案整理、寄存、开发利用和数字化等服务相适应的专业人员、专业能力和场所、设施、设备；
（三）具有保证档案安全的管理体系和保障措施；
（四）符合国家有关资质要求。
委托方应当对受托方的服务进行全过程监督。
分项义务 · 「档案馆和机关、团体、企业事业单位以及其他组织委托档案服务的，受委托的档案服务企业应当符合下列条件：」
-/
def check_83290b3f8b79_29 := review .obligation 4
theorem rule_83290b3f8b79_29 (xs : List Item) :
    check_83290b3f8b79_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_83290b3f8b79_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_83290b3f8b79_29 (List.replicate 4 .yes) = .clear := by decide
example : check_83290b3f8b79_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_83290b3f8b79_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文
第十四条　各级人民政府森林草原防火指挥机构应当履行下列职责：
（一）贯彻执行国家和自治区森林草原防火法律、法规、规章和政策；
（二）落实森林草原防火规划，制定工作计划和措施，完善火灾预防、扑救和保障制度；
（三）组织森林草原防火安全检查，督促有关地区、部门和单位加强防火设施、设备以及扑火物资管理和火源管理；
（四）组织开展森林草原防火宣传教育、森林草原防火科学研究，推广使用先进技术和设备，培训森林草原防火专业人员；
（五）及时启动本级森林草原火灾应急预案，制定扑火方案，统一组织和指挥扑救森林草原火灾；
（六）负责火情监测、火险预测、预报和火灾调度、统计、建档工作，及时逐级上报和下传森林草原火情火灾信息以及有关事项；
（七）协调解决地区之间、部门之间有关森林草原防火的重大问题。
内蒙古大兴安岭国有林管理局及其所属国有林业局森林防火指挥机构依照前款规定执行。
旗县级以上人民政府森林草原防火指挥机构可以指挥调动武装警察森林部队和航空护林站开展防扑火工作。
分项义务 · 「各级人民政府森林草原防火指挥机构应当履行下列职责：」
-/
def check_462d6246078b_14 := review .obligation 7
theorem rule_462d6246078b_14 (xs : List Item) :
    check_462d6246078b_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_462d6246078b_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_462d6246078b_14 (List.replicate 7 .yes) = .clear := by decide
example : check_462d6246078b_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_462d6246078b_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文
第二十八条　污水处理单位应当遵守下列规定：
（一）对处理污水所产生污泥的贮存、运输、处理、处置全过程承担污染防治责任，无害化处理处置污泥，保证处理处置后的污泥符合国家标准，并对处理处置后污泥的流向、用途、用量等进行跟踪、记录，并报告城镇排水主管部门、生态环境主管部门，防止造成二次污染；
（二）提高自身管网等设施的建设质量和维护管理水平，增设溢流调蓄设施，减少溢流污染；
（三）安装自动监测设备，与生态环境主管部门的监控设备联网并保证监控设备正常运行，保存原始监测记录。
分项义务 · 「污水处理单位应当遵守下列规定：」
-/
def check_1e405dbf05f4_28 := review .obligation 3
theorem rule_1e405dbf05f4_28 (xs : List Item) :
    check_1e405dbf05f4_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1e405dbf05f4_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1e405dbf05f4_28 (List.replicate 3 .yes) = .clear := by decide
example : check_1e405dbf05f4_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_1e405dbf05f4_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第十条　旗县级以上人民政府应当履行下列职责：
（一）统筹城乡消防发展，将消防规划纳入国土空间规划，并负责组织实施；
（二）落实消防安全责任制，协调解决本行政区域内的消防安全重大问题；
（三）将消防经费纳入本级财政预算；
（四）指导、督促有关部门和下级人民政府履行消防安全职责；
（五）实施风险整治和重点行业管理，组织有关部门、基层消防组织开展消防安全检查；
（六）按照国家有关规定建立多种形式的消防救援队，充实苏木乡镇人民政府、街道办事处专兼职消防工作力量；
（七）法律、法规规定的其他消防职责。
分项义务 · 「旗县级以上人民政府应当履行下列职责：」
-/
def check_f1006d1b24f5_10 := review .obligation 7
theorem rule_f1006d1b24f5_10 (xs : List Item) :
    check_f1006d1b24f5_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f1006d1b24f5_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f1006d1b24f5_10 (List.replicate 7 .yes) = .clear := by decide
example : check_f1006d1b24f5_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_f1006d1b24f5_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第十三条　旗县级以上人民政府有关部门应当按照谁主管、谁负责的原则，在各自职责范围内履行下列职责：
（一）根据本行业、本系统业务工作特点，将消防安全内容纳入工作部署和应急预案中，提高消防安全管理水平；
（二）督促本行业、本系统相关单位依法落实消防安全责任制，推行消防安全标准化管理；
（三）在本行业、本系统开展针对性消防安全检查和治理，消除火灾隐患；
（四）加强消防宣传教育培训，每年组织应急疏散演练，提高从业人员消防安全意识；
（五）依法为消防工作提供支持和保障；
（六）法律、法规规定的其他消防职责。
分项义务 · 「旗县级以上人民政府有关部门应当按照谁主管、谁负责的原则，在各自职责范围内履行下列职责：」
-/
def check_f1006d1b24f5_13 := review .obligation 6
theorem rule_f1006d1b24f5_13 (xs : List Item) :
    check_f1006d1b24f5_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f1006d1b24f5_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f1006d1b24f5_13 (List.replicate 6 .yes) = .clear := by decide
example : check_f1006d1b24f5_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_f1006d1b24f5_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第十七条　苏木乡镇人民政府、街道办事处应当履行下列职责：
（一）建立健全消防安全组织，明确消防工作人员和职责，制定消防安全制度，落实消防安全措施；
（二）加强消防基础设施建设，指导、支持、帮助嘎查村民委员会、居民委员会开展群众性的消防工作；
（三）落实消防安全网格化管理措施，组织开展消防安全检查，督促整改火灾隐患；
（四）协助灭火救援、火灾事故调查和善后处理工作；
（五）法律、法规规定的其他消防职责。
分项义务 · 「苏木乡镇人民政府、街道办事处应当履行下列职责：」
-/
def check_f1006d1b24f5_17 := review .obligation 5
theorem rule_f1006d1b24f5_17 (xs : List Item) :
    check_f1006d1b24f5_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f1006d1b24f5_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f1006d1b24f5_17 (List.replicate 5 .yes) = .clear := by decide
example : check_f1006d1b24f5_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_f1006d1b24f5_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第二十三条　业主大会会议分为定期会议和临时会议。
业主大会定期会议应当按照业主大会议事规则的规定由业主委员会组织召开。
有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）百分之二十以上的业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主委员会成员缺额人数超过半数的；
（四）业主大会议事规则或者管理规约规定的其他情形。
需要召开业主大会临时会议时，业主委员会不履行组织召开会议职责的，物业项目所在地苏木乡镇人民政府、街道办事处应当责令业主委员会限期召开；逾期不召开的，苏木乡镇人民政府、街道办事处可以组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_3a4804a65aff_23 := review .alternative 4
theorem rule_3a4804a65aff_23 (xs : List Item) :
    check_3a4804a65aff_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_3a4804a65aff_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_3a4804a65aff_23 (List.replicate 4 .no) = .clear := by decide
example : check_3a4804a65aff_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_3a4804a65aff_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第二十四条　业主委员会是业主大会的执行机构，应当履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，向业主大会报告工作，并在物业管理区域内显著位置向业主公布，接受业主监督；
（三）根据业主大会决定，代表业主与业主大会选聘的物业服务人签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督物业服务人履行物业服务合同；
（五）督促业主、物业使用人遵守管理规约，调解因物业使用、维护和服务产生的纠纷；
（六）督促业主交纳物业服务费及其他相关费用；
（七）组织和监督住宅专项维修资金的筹集和使用；
（八）根据管理规约和业主大会议事规则，决定共用部位、共用设施设备的经营方式，管理并公布经营所得；
（九）监督广告、车位租赁经营收入以及使用情况；
（十）配合苏木乡镇人民政府、街道办事处、嘎查村民委员会、居民委员会、公安机关等做好物业管理区域的社区建设和社会治安等工作；
（十一）业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，应当履行下列职责：」
-/
def check_3a4804a65aff_24 := review .obligation 11
theorem rule_3a4804a65aff_24 (xs : List Item) :
    check_3a4804a65aff_24 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_3a4804a65aff_24 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_3a4804a65aff_24 (List.replicate 11 .yes) = .clear := by decide
example : check_3a4804a65aff_24 (List.replicate 11 .unknown) = .pending := by decide
example : check_3a4804a65aff_24 (List.replicate 10 .no) = .wrongCount := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第三十二条　业主委员会委员有下列情形之一的，其业主委员会委员资格终止：
（一）因物业转让、灭失等原因不再是业主的；
（二）无故缺席业主委员会会议连续三次以上的；
（三）丧失履行职责能力的；
（四）以书面形式向业主委员会提出辞呈的；
（五）向物业服务人销售商品、承揽业务、牟取不当利益的；
（六）侵犯业主合法权益的；
（七）其他原因不宜担任业主委员会委员的情形。
终止业主委员会成员资格的程序由业主大会议事规则规定。
列举情形之一 · 「业主委员会委员有下列情形之一的，其业主委员会委员资格终止：」
-/
def check_3a4804a65aff_32 := review .alternative 7
theorem rule_3a4804a65aff_32 (xs : List Item) :
    check_3a4804a65aff_32 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_3a4804a65aff_32 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_3a4804a65aff_32 (List.replicate 7 .no) = .clear := by decide
example : check_3a4804a65aff_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_3a4804a65aff_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第五十三条　物业服务人应当履行下列义务：
（一）按照物业服务合同、国家和自治区有关物业服务标准提供物业服务；
（二）在业主、物业使用人使用物业前，将物业的共用部位、共用设施设备的使用方法、维护要求、注意事项等有关规定书面告知业主、物业使用人；
（三）落实安防人员、设施以及安保措施，确保安防监控设施正常运转，发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向相关部门或者机构报告；
（四）制定消防安全制度，落实消防安全措施，定期开展防火巡查、检查和消防宣传教育，及时消除火灾隐患，提供消防安全防范服务，制定灭火和应急疏散预案，定期组织物业服务人员以及业主进行消防安全演练，确保消防设施正常使用；
（五）维护物业区域环境卫生，引导业主进行垃圾分类投放；
（六）定期对物业的共用部位、共用设施设备进行养护，按照物业服务合同约定组织维修；
（七）做好物业维修、养护、更新及其费用收支的各项记录，妥善保管物业档案资料和有关财务账册，建立物业服务信息平台，为业主提供免费查询服务；
（八）实行二十四小时值班制，建立和完善物业服务工作应急预案，及时处理物业服务中的突发事件；
（九）听取业主委员会、业主、物业使用人的意见，改进和完善物业服务；
（十）法律、法规规定和物业服务合同约定的其他义务。
分项义务 · 「物业服务人应当履行下列义务：」
-/
def check_3a4804a65aff_53 := review .obligation 10
theorem rule_3a4804a65aff_53 (xs : List Item) :
    check_3a4804a65aff_53 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_3a4804a65aff_53 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_3a4804a65aff_53 (List.replicate 10 .yes) = .clear := by decide
example : check_3a4804a65aff_53 (List.replicate 10 .unknown) = .pending := by decide
example : check_3a4804a65aff_53 (List.replicate 9 .no) = .wrongCount := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文
第十五条　任何单位或者个人不得从事下列危害发电设施、变电设施的行为：
（一）擅自进入发电厂、变电站内私接电源，移动、损害标志物；
（二）在通往发电厂、变电站的专用道路上设置障碍；
（三）利用发电厂、变电站的围墙兴建建筑物、构筑物；
（四）在输水、输油、供热、冲灰管道(沟)保护区内取土、开挖、钻探、倾倒腐蚀性物质、堆放垃圾和矿渣、放置易燃易爆物品、兴建建筑物、构筑物；
（五）未经发电厂许可，在灰坝(场)上种植树木和农作物或者挖沙、取土、兴建建筑物、构筑物；
（六）影响专用铁路、公路、桥梁、码头的使用；
（七）在用于水力发电的水库内，进入距水工建筑物300米区域内炸鱼、捕鱼、游泳、划船及其他可能危及水工建筑物安全的行为；
（八）其他危害发电设施、变电设施的行为。
分项禁止 · 「任何单位或者个人不得从事下列危害发电设施、变电设施的行为：」
-/
def check_cf1ce8b61574_15 := review .prohibition 8
theorem rule_cf1ce8b61574_15 (xs : List Item) :
    check_cf1ce8b61574_15 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_cf1ce8b61574_15 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_cf1ce8b61574_15 (List.replicate 8 .no) = .clear := by decide
example : check_cf1ce8b61574_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_cf1ce8b61574_15 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文
第十七条　禁止在距架空电力线路杆塔、拉线基础外缘（35千伏及以下5米、66千伏及以上10米）范围内取土、打桩、钻探、开挖或者倾倒酸、碱、盐及其他腐蚀性化学物品。
在前款规定的范围外50米以内进行取土、打桩、钻探、开挖等活动时，必须遵守下列规定：
（一）要预留出通往杆塔、拉线基础供巡视、检修人员、车辆通行的道路；
（二）不得影响基础的稳定，可能引起基础周围土壤、砂石滑坡时，由进行上述活动的单位或者个人负责修筑护坡加固；
（三）不得破坏电力设施接地装置或者改变其埋设深度。
分项义务 · 「在前款规定的范围外50米以内进行取土、打桩、钻探、开挖等活动时，必须遵守下列规定：」
-/
def check_cf1ce8b61574_17 := review .obligation 3
theorem rule_cf1ce8b61574_17 (xs : List Item) :
    check_cf1ce8b61574_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cf1ce8b61574_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cf1ce8b61574_17 (List.replicate 3 .yes) = .clear := by decide
example : check_cf1ce8b61574_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_cf1ce8b61574_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文
第十八条　在架空电力线路保护区内，单位或者个人必须遵守下列规定：
（一）不得堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响安全供电的物品；
（二）不得烧窑、烧荒；
（三）不得兴建建筑物、构筑物；
（四）经当地电力主管部门同意，可以保留或者种植自然生长最终高度与导线之间符合安全距离的树木。
分项义务 · 「在架空电力线路保护区内，单位或者个人必须遵守下列规定：」
-/
def check_cf1ce8b61574_18 := review .obligation 4
theorem rule_cf1ce8b61574_18 (xs : List Item) :
    check_cf1ce8b61574_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cf1ce8b61574_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cf1ce8b61574_18 (List.replicate 4 .yes) = .clear := by decide
example : check_cf1ce8b61574_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_cf1ce8b61574_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文
第十九条　在电力电缆线路保护区内，单位或者个人应当遵守下列规定：
（一）不得在地下电缆保护区内堆放垃圾、矿渣、易燃物、易爆物，倾倒酸、碱、盐及其他腐蚀性化学物品，兴建建筑物、构筑物或者种植树木；
（二）不得在河道电缆保护区内抛锚、拖锚、炸鱼、挖河。
分项义务 · 「在电力电缆线路保护区内，单位或者个人应当遵守下列规定：」
-/
def check_cf1ce8b61574_19 := review .obligation 2
theorem rule_cf1ce8b61574_19 (xs : List Item) :
    check_cf1ce8b61574_19 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_cf1ce8b61574_19 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_cf1ce8b61574_19 (List.replicate 2 .yes) = .clear := by decide
example : check_cf1ce8b61574_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_cf1ce8b61574_19 (List.replicate 1 .no) = .wrongCount := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文
第二十一条　任何单位或者个人不得从事下列危害电力设施建设的行为：
（一）非法侵占电力设施建设项目依法征收的土地；
（二）涂改、移动、损害、拔除电力设施建设的测算标桩和标志；
（三）破坏、封堵施工道路，截断施工水源或者电源，聚众干扰、阻挠电力设施建设的正常进行。
分项禁止 · 「任何单位或者个人不得从事下列危害电力设施建设的行为：」
-/
def check_cf1ce8b61574_21 := review .prohibition 3
theorem rule_cf1ce8b61574_21 (xs : List Item) :
    check_cf1ce8b61574_21 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_cf1ce8b61574_21 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_cf1ce8b61574_21 (List.replicate 3 .no) = .clear := by decide
example : check_cf1ce8b61574_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_cf1ce8b61574_21 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
