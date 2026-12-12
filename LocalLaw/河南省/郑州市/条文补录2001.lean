import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十八条（节选）　工资支付制度应当包括以下内容：（一）工资支付项目、标准、形式；（二）工资支付周期和日期；（三）依法代扣工资的情形及标准。
清单义务适用
-/
def check_2dff372d98cb_28 : Rule := ⟨.duty, "工资支付制度应当包括以下内容：", ["工资支付项目、标准、形式", "工资支付周期和日期", "依法代扣工资的情形及标准"]⟩
theorem rule_2dff372d98cb_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_2dff372d98cb_28.items[k]? = some s) (a : eligible e s) :
    review check_2dff372d98cb_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2dff372d98cb_28 e k s h a
example : tests check_2dff372d98cb_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第六条（节选）　双槐树遗址保护管理机构具体负责遗址的保护工作，主要履行以下职责：（一）实施遗址保护等有关规划；（二）对涉及遗址的规划和建设项目提出意见；（三）建设和维护文物安全监管设施；（四）开展巡查，及时发现、制止影响或者可能影响遗址安全及其自然环境的活动；（五）配合文物考古研究单位对遗址进行考古调查、勘探、发掘与研究；（六）组织遗址相关文物及资料的征集、整理、收藏和陈列展示；（七）开展与遗址有关的学术研究和交流工作；（八）开展遗址展示宣传工作；（九）开展遗址知识产权保护工作；（十）其他与遗址保护有关的工作。
清单职责适用
-/
def check_999762774db8_6 : Rule := ⟨.responsibility, "双槐树遗址保护管理机构具体负责遗址的保护工作，主要履行以下职责：", ["实施遗址保护等有关规划", "对涉及遗址的规划和建设项目提出意见", "建设和维护文物安全监管设施", "开展巡查，及时发现、制止影响或者可能影响遗址安全及其自然环境的活动", "配合文物考古研究单位对遗址进行考古调查、勘探、发掘与研究", "组织遗址相关文物及资料的征集、整理、收藏和陈列展示", "开展与遗址有关的学术研究和交流工作", "开展遗址展示宣传工作", "开展遗址知识产权保护工作", "其他与遗址保护有关的工作"]⟩
theorem rule_999762774db8_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_999762774db8_6.items[k]? = some s) (a : eligible e s) :
    review check_999762774db8_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_999762774db8_6 e k s h a
example : tests check_999762774db8_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十八条（节选）　城市公共汽车客运经营者聘用的驾驶员、乘务员，应当具备以下条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及行车安全的疾病病史；（三）无危害公共安全、侵犯公民人身权利犯罪记录，无吸毒行为记录。
清单义务适用
-/
def check_30f08d120002_28 : Rule := ⟨.duty, "城市公共汽车客运经营者聘用的驾驶员、乘务员，应当具备以下条件：", ["具有履行岗位职责的能力", "身心健康，无可能危及行车安全的疾病病史", "无危害公共安全、侵犯公民人身权利犯罪记录，无吸毒行为记录"]⟩
theorem rule_30f08d120002_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_30f08d120002_28.items[k]? = some s) (a : eligible e s) :
    review check_30f08d120002_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_30f08d120002_28 e k s h a
example : tests check_30f08d120002_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十九条（节选）　房地产中介服务机构可以从事下列中介服务：（一）房地产价格评估；（二）房地产信息服务；（三）房地产法律、政策及业务咨询服务；（四）房地产转让、租赁、互换等居间介绍、销售代理活动；（五）房屋置业担保业务；（六）接受当事人委托，代办房地产转让、租赁、抵押等有关手续；（七）法律、法规、规章允许从事的其他服务项目。
清单许可适用
-/
def check_1f60d6f30c91_39 : Rule := ⟨.option, "房地产中介服务机构可以从事下列中介服务：", ["房地产价格评估", "房地产信息服务", "房地产法律、政策及业务咨询服务", "房地产转让、租赁、互换等居间介绍、销售代理活动", "房屋置业担保业务", "接受当事人委托，代办房地产转让、租赁、抵押等有关手续", "法律、法规、规章允许从事的其他服务项目"]⟩
theorem rule_1f60d6f30c91_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f60d6f30c91_39.items[k]? = some s) (a : eligible e s) :
    review check_1f60d6f30c91_39 e (k+1) = resolve .option (e.acted s) :=
  applicable check_1f60d6f30c91_39 e k s h a
example : tests check_1f60d6f30c91_39 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第五条（节选）　开展城市更新活动，应当遵循以下要求：（一）加强历史文化保护传承，保留本市特有的地域环境、文化特色，延续城市、城区、街道的历史肌理、建筑特色风貌；（二）统筹地上地下空间一体化提升改造，注重协调联动，提高城市空间资源利用效率；（三）系统完善市政基础设施、公共服务设施，提升城市功能品质；（四）坚持用地开发强度与交通承载力相匹配，加强城市道路、慢行无障碍设施、公共停车设施、公共交通站点等城市交通系统建设，推进交通改善与城市更新相互促进；（五）盘活各类低效闲置资源，充分激发存量资源潜能，优化城市产业布局，实现产业结构转型升级；（六）落实韧性城市建设要求，消除各类安全隐患，提高城市安全水平和防范重大风险能力；（七）坚持城市绿色发展理念，开展既有建筑节能绿色改造，发挥绿色建筑集约发展效应；（八）合理优化绿化空间体系，完善城市绿地系统，提升城市生态环境品质；（九）推广新技术、新材料、新工艺、新设备，推动数字技术创新与集成应用，提升智慧城市建设、管理水平；（十）统筹各年龄段人群需求，推进老年友好型、青年发展型、儿童友好型城市建设；（十一）鼓励发挥文化资源、自然资源、交通设施等优势，实施片区综合更新，提升片区资源价值和人居环境；（十二）国家和省、市规定的其他要求。
清单义务适用
-/
def check_acfc08276f16_5 : Rule := ⟨.duty, "开展城市更新活动，应当遵循以下要求：", ["加强历史文化保护传承，保留本市特有的地域环境、文化特色，延续城市、城区、街道的历史肌理、建筑特色风貌", "统筹地上地下空间一体化提升改造，注重协调联动，提高城市空间资源利用效率", "系统完善市政基础设施、公共服务设施，提升城市功能品质", "坚持用地开发强度与交通承载力相匹配，加强城市道路、慢行无障碍设施、公共停车设施、公共交通站点等城市交通系统建设，推进交通改善与城市更新相互促进", "盘活各类低效闲置资源，充分激发存量资源潜能，优化城市产业布局，实现产业结构转型升级", "落实韧性城市建设要求，消除各类安全隐患，提高城市安全水平和防范重大风险能力", "坚持城市绿色发展理念，开展既有建筑节能绿色改造，发挥绿色建筑集约发展效应", "合理优化绿化空间体系，完善城市绿地系统，提升城市生态环境品质", "推广新技术、新材料、新工艺、新设备，推动数字技术创新与集成应用，提升智慧城市建设、管理水平", "统筹各年龄段人群需求，推进老年友好型、青年发展型、儿童友好型城市建设", "鼓励发挥文化资源、自然资源、交通设施等优势，实施片区综合更新，提升片区资源价值和人居环境", "国家和省、市规定的其他要求"]⟩
theorem rule_acfc08276f16_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_acfc08276f16_5.items[k]? = some s) (a : eligible e s) :
    review check_acfc08276f16_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_acfc08276f16_5 e k s h a
example : tests check_acfc08276f16_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十四条（节选）　物业权利人在城市更新活动中，享有以下权利：（一）向城市更新主管部门提出更新需求和建议；（二）可以自行或者委托更新，也可以与市场主体合作更新；（三）依法或者按照约定享有城市更新项目经营权和收益权；（四）对城市更新实施过程享有知情权、参与权和监督权；（五）法律、法规规定的其他权利。
清单权利适用
-/
def check_acfc08276f16_14 : Rule := ⟨.right, "物业权利人在城市更新活动中，享有以下权利：", ["向城市更新主管部门提出更新需求和建议", "可以自行或者委托更新，也可以与市场主体合作更新", "依法或者按照约定享有城市更新项目经营权和收益权", "对城市更新实施过程享有知情权、参与权和监督权", "法律、法规规定的其他权利"]⟩
theorem rule_acfc08276f16_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_acfc08276f16_14.items[k]? = some s) (a : eligible e s) :
    review check_acfc08276f16_14 e (k+1) = resolve .right (e.acted s) :=
  applicable check_acfc08276f16_14 e k s h a
example : tests check_acfc08276f16_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第六条（节选）　市、县（市）、区教育部门应当履行下列职责：（一）督促中小学校、幼儿园通过建立家长学校等多种方式，定期开展公益性家庭教育指导服务和实践活动；（二）将家庭教育指导纳入教师业务培训计划，培养家庭教育人才；（三）将中小学校、幼儿园等的家庭教育指导服务工作纳入督导范围，实施教育督导评估；（四）加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和预警机制；（五）依法承担其他家庭教育工作日常事务。
清单义务适用
-/
def check_b447e5185fd3_6 : Rule := ⟨.duty, "市、县（市）、区教育部门应当履行下列职责：", ["督促中小学校、幼儿园通过建立家长学校等多种方式，定期开展公益性家庭教育指导服务和实践活动", "将家庭教育指导纳入教师业务培训计划，培养家庭教育人才", "将中小学校、幼儿园等的家庭教育指导服务工作纳入督导范围，实施教育督导评估", "加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和预警机制", "依法承担其他家庭教育工作日常事务"]⟩
theorem rule_b447e5185fd3_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_b447e5185fd3_6.items[k]? = some s) (a : eligible e s) :
    review check_b447e5185fd3_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b447e5185fd3_6 e k s h a
example : tests check_b447e5185fd3_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十条（节选）　市、区市政工程管理机构行使下列职权：（一）依照本条例规定管理市政工程设施；（二）检查市政工程设施的使用情况；（三）参与制定市政工程设施建设的专业规划和新建、扩建、改建计划；（四）对使用市政工程设施发生的争议进行协调、处理；（五）在建工程严重影响市政工程设施发挥正常功能的，责成建设单位采取补救措施；（六）参与市政工程设施设计图纸的审查；（七）参与市政工程设施和涉及市政工程设施的工程的监督检查和竣工验收；（八）参与处理涉及市政工程设施的突发性事故。
清单职权适用
-/
def check_dacd27a390c5_50 : Rule := ⟨.power, "市、区市政工程管理机构行使下列职权：", ["依照本条例规定管理市政工程设施", "检查市政工程设施的使用情况", "参与制定市政工程设施建设的专业规划和新建、扩建、改建计划", "对使用市政工程设施发生的争议进行协调、处理", "在建工程严重影响市政工程设施发挥正常功能的，责成建设单位采取补救措施", "参与市政工程设施设计图纸的审查", "参与市政工程设施和涉及市政工程设施的工程的监督检查和竣工验收", "参与处理涉及市政工程设施的突发性事故"]⟩
theorem rule_dacd27a390c5_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_dacd27a390c5_50.items[k]? = some s) (a : eligible e s) :
    review check_dacd27a390c5_50 e (k+1) = resolve .power (e.acted s) :=
  applicable check_dacd27a390c5_50 e k s h a
example : tests check_dacd27a390c5_50 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第二十三条（节选）　监理单位应当审查下列事项：（一）施工现场安全生产、文明施工、绿色施工规章制度的建立和实施情况；（二）施工企业及安全生产管理人员、特种作业人员的资格；（三）施工现场安全生产文明施工措施费用落实情况；（四）施工机械和设施的安全验收手续；（五）安全专项施工方案和生产安全事故应急救援预案。
清单义务适用
-/
def check_679eae8673c3_23 : Rule := ⟨.duty, "监理单位应当审查下列事项：", ["施工现场安全生产、文明施工、绿色施工规章制度的建立和实施情况", "施工企业及安全生产管理人员、特种作业人员的资格", "施工现场安全生产文明施工措施费用落实情况", "施工机械和设施的安全验收手续", "安全专项施工方案和生产安全事故应急救援预案"]⟩
theorem rule_679eae8673c3_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_679eae8673c3_23.items[k]? = some s) (a : eligible e s) :
    review check_679eae8673c3_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_679eae8673c3_23 e k s h a
example : tests check_679eae8673c3_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十八条（节选）　教育督导机构和督学在教育督导中可以采取下列方式：（一）听取情况汇报；（二）查阅有关文件、档案、资料；（三）参加有关会议和教育、教学活动；（四）召开有关人员座谈会，进行个别访问；（五）问卷调查、听课、测试；（六）现场察看。
清单许可适用
-/
def check_e4da6c259e93_18 : Rule := ⟨.option, "教育督导机构和督学在教育督导中可以采取下列方式：", ["听取情况汇报", "查阅有关文件、档案、资料", "参加有关会议和教育、教学活动", "召开有关人员座谈会，进行个别访问", "问卷调查、听课、测试", "现场察看"]⟩
theorem rule_e4da6c259e93_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_e4da6c259e93_18.items[k]? = some s) (a : eligible e s) :
    review check_e4da6c259e93_18 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e4da6c259e93_18 e k s h a
example : tests check_e4da6c259e93_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十二条（节选）　科普工作可以采取下列形式：（一）举办科普讲座、专题报告、研讨会和科技成果、科普作品展示会；（二）举办科技咨询、服务、信息发布和示范活动；（三）开展科技发明、制作，撰写科技论文和组织科学考察等科普活动；（四）组织科技下乡、下厂活动，开展科技兴工、兴农活动；（五）参观科学技术场馆，阅读科普图书、报刊，观看科普电影、录像，收听收看广播、电视中的科普专题节目；（六）举办科技培训、岗位技术培训和技能竞赛；（七）编写、制作、出版科普读物或音像电子作品，开展科普文艺活动；（八）设立科普画廊（橱窗），展示科普图片、模型或实物；（九）利用电子信息网络宣传科普知识；（十）其他形式。
清单许可适用
-/
def check_0ed205d25778_12 : Rule := ⟨.option, "科普工作可以采取下列形式：", ["举办科普讲座、专题报告、研讨会和科技成果、科普作品展示会", "举办科技咨询、服务、信息发布和示范活动", "开展科技发明、制作，撰写科技论文和组织科学考察等科普活动", "组织科技下乡、下厂活动，开展科技兴工、兴农活动", "参观科学技术场馆，阅读科普图书、报刊，观看科普电影、录像，收听收看广播、电视中的科普专题节目", "举办科技培训、岗位技术培训和技能竞赛", "编写、制作、出版科普读物或音像电子作品，开展科普文艺活动", "设立科普画廊（橱窗），展示科普图片、模型或实物", "利用电子信息网络宣传科普知识", "其他形式"]⟩
theorem rule_0ed205d25778_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_0ed205d25778_12.items[k]? = some s) (a : eligible e s) :
    review check_0ed205d25778_12 e (k+1) = resolve .option (e.acted s) :=
  applicable check_0ed205d25778_12 e k s h a
example : tests check_0ed205d25778_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
