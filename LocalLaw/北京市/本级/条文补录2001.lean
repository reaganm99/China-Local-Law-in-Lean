import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十四条（节选）　老城所在地的区人民政府应当履行下列保护责任：（一）禁止破坏各类保护对象和成片传统平房区，实现应保尽保；（二）推动重点文物、历史建筑的腾退，强化文物保护以及周边环境整治，促进合理开放利用；（三）推动历史文化街区、成片传统平房区的保护和有机更新，严格控制建设规模和建筑高度，保护传统风貌；（四）制定优化老城城市功能的政策和措施，改善基础设施、公共服务设施和人居环境。
清单义务适用
-/
def check_dfbd274d6aa0_34 : Rule := ⟨.duty, "老城所在地的区人民政府应当履行下列保护责任：", ["禁止破坏各类保护对象和成片传统平房区，实现应保尽保", "推动重点文物、历史建筑的腾退，强化文物保护以及周边环境整治，促进合理开放利用", "推动历史文化街区、成片传统平房区的保护和有机更新，严格控制建设规模和建筑高度，保护传统风貌", "制定优化老城城市功能的政策和措施，改善基础设施、公共服务设施和人居环境"]⟩
theorem rule_dfbd274d6aa0_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_dfbd274d6aa0_34.items[k]? = some s) (a : eligible e s) :
    review check_dfbd274d6aa0_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dfbd274d6aa0_34 e k s h a
example : tests check_dfbd274d6aa0_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十五条（节选）　三山五园地区所在地的区人民政府应当履行下列保护责任：（一）整体保护山水田园的自然历史风貌；（二）严格控制建设规模和建筑高度，保护景观视廊和空间格局；（三）逐步开展环境整治、生态修复，恢复大尺度绿色空间。
清单义务适用
-/
def check_dfbd274d6aa0_35 : Rule := ⟨.duty, "三山五园地区所在地的区人民政府应当履行下列保护责任：", ["整体保护山水田园的自然历史风貌", "严格控制建设规模和建筑高度，保护景观视廊和空间格局", "逐步开展环境整治、生态修复，恢复大尺度绿色空间"]⟩
theorem rule_dfbd274d6aa0_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_dfbd274d6aa0_35.items[k]? = some s) (a : eligible e s) :
    review check_dfbd274d6aa0_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dfbd274d6aa0_35 e k s h a
example : tests check_dfbd274d6aa0_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十一条（节选）　城市副中心管理委员会是市人民政府的派出机构，负责组织推进落实城市副中心建设发展各项任务，行使国家和本市赋予的职权，履行以下职责：（一）研究谋划城市副中心建设发展中的重大问题和重大项目，向市人民政府请示报告相关重大事项；（二）组织实施城市副中心控制性详细规划，制定实施城市副中心经济社会发展重要规划、计划和政策；（三）综合协调、整体推进城市副中心与通州区融合发展；（四）协调推进通州区与北三县一体化高质量发展；（五）统筹协调市人民政府有关部门涉及城市副中心的相关工作；（六）其他应当由城市副中心管理委员会统筹协调的工作。
清单职责适用
-/
def check_a6bfe7439702_11 : Rule := ⟨.responsibility, "城市副中心管理委员会是市人民政府的派出机构，负责组织推进落实城市副中心建设发展各项任务，行使国家和本市赋予的职权，履行以下职责：", ["研究谋划城市副中心建设发展中的重大问题和重大项目，向市人民政府请示报告相关重大事项", "组织实施城市副中心控制性详细规划，制定实施城市副中心经济社会发展重要规划、计划和政策", "综合协调、整体推进城市副中心与通州区融合发展", "协调推进通州区与北三县一体化高质量发展", "统筹协调市人民政府有关部门涉及城市副中心的相关工作", "其他应当由城市副中心管理委员会统筹协调的工作"]⟩
theorem rule_a6bfe7439702_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_a6bfe7439702_11.items[k]? = some s) (a : eligible e s) :
    review check_a6bfe7439702_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_a6bfe7439702_11 e k s h a
example : tests check_a6bfe7439702_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十条（节选）　乡、民族乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、本市地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议、决定；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议本级人民政府的工作报告；（九）听取和审议本级人民代表大会主席团的工作报告；（十）撤销本级人民政府的不适当的决定和命令；（十一）保护社会主义全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_e99c62bae113_10 : Rule := ⟨.power, "乡、民族乡、镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、本市地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议、决定", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议本级人民政府的工作报告", "听取和审议本级人民代表大会主席团的工作报告", "撤销本级人民政府的不适当的决定和命令", "保护社会主义全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_e99c62bae113_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_e99c62bae113_10.items[k]? = some s) (a : eligible e s) :
    review check_e99c62bae113_10 e (k+1) = resolve .power (e.acted s) :=
  applicable check_e99c62bae113_10 e k s h a
example : tests check_e99c62bae113_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十八条（节选）　税务、人力资源和社会保障等部门在确保信息安全的前提下，应当采取下列缴纳税费便利措施：（一）推动纳税事项全市通办；（二）推行使用财税辅助申报系统，为经营主体提供财务报表与税务申报表数据自动转换服务；（三）对经营主体进行纳税提醒和风险提示；（四）推行社会保险、医疗保险、住房公积金合并申报，网上缴纳；（五）推广使用电子发票。
清单义务适用
-/
def check_00d0640f5c72_48 : Rule := ⟨.duty, "税务、人力资源和社会保障等部门在确保信息安全的前提下，应当采取下列缴纳税费便利措施：", ["推动纳税事项全市通办", "推行使用财税辅助申报系统，为经营主体提供财务报表与税务申报表数据自动转换服务", "对经营主体进行纳税提醒和风险提示", "推行社会保险、医疗保险、住房公积金合并申报，网上缴纳", "推广使用电子发票"]⟩
theorem rule_00d0640f5c72_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_00d0640f5c72_48.items[k]? = some s) (a : eligible e s) :
    review check_00d0640f5c72_48 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_00d0640f5c72_48 e k s h a
example : tests check_00d0640f5c72_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十六条（节选）　政府设立的研发机构、高等院校应当加强科技成果转化队伍建设，提供必要的经费保障，明确专门机构或者专门人员负责下列工作：（一）受理科技成果登记；（二）分析科技成果应用价值；（三）拟定科技成果权利分配及转化方案；（四）自行组织或者指导、协助科技成果完成人开展科技成果后续试验、开发；（五）申请、保护和管理科技成果的知识产权；（六）与科技成果转化相关的其他工作。
清单义务适用
-/
def check_832c2986d018_16 : Rule := ⟨.duty, "政府设立的研发机构、高等院校应当加强科技成果转化队伍建设，提供必要的经费保障，明确专门机构或者专门人员负责下列工作：", ["受理科技成果登记", "分析科技成果应用价值", "拟定科技成果权利分配及转化方案", "自行组织或者指导、协助科技成果完成人开展科技成果后续试验、开发", "申请、保护和管理科技成果的知识产权", "与科技成果转化相关的其他工作"]⟩
theorem rule_832c2986d018_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_832c2986d018_16.items[k]? = some s) (a : eligible e s) :
    review check_832c2986d018_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_832c2986d018_16 e k s h a
example : tests check_832c2986d018_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第十二条（节选）　市、区人民政府应当履行下列基本职责：（一）将全民健身事业纳入本级国民经济和社会发展规划；（二）制定全民健身实施计划，明确阶段目标、工作措施和政府保障等内容；（三）将全民健身经费列入本级财政预算，建立与全民健身需求和国民经济社会发展水平相适应的财政保障机制；（四）统一安排、均衡布局，规划、建设方便公民的公共体育设施及其他健身场所；（五）加强对全民健身工作的整体统筹，建立部门协同机制，明确各相关部门的职责，并进行监督检查和绩效考核；（六）建立健全政府购买体育公共服务的机制和政策。
清单义务适用
-/
def check_a0ef8dd9b933_12 : Rule := ⟨.duty, "市、区人民政府应当履行下列基本职责：", ["将全民健身事业纳入本级国民经济和社会发展规划", "制定全民健身实施计划，明确阶段目标、工作措施和政府保障等内容", "将全民健身经费列入本级财政预算，建立与全民健身需求和国民经济社会发展水平相适应的财政保障机制", "统一安排、均衡布局，规划、建设方便公民的公共体育设施及其他健身场所", "加强对全民健身工作的整体统筹，建立部门协同机制，明确各相关部门的职责，并进行监督检查和绩效考核", "建立健全政府购买体育公共服务的机制和政策"]⟩
theorem rule_a0ef8dd9b933_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0ef8dd9b933_12.items[k]? = some s) (a : eligible e s) :
    review check_a0ef8dd9b933_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a0ef8dd9b933_12 e k s h a
example : tests check_a0ef8dd9b933_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第三十条（节选）　合作股东大会是企业权力机构，行使下列职权：（一）决定或者罢免理事会、监事会成员；（二）审议批准企业年度财务预算、决算方案；（三）审议批准企业利润分配和亏损弥补方案；（四）审议批准企业股份调整方案；（五）审议批准企业增减注册资本方案；（六）审议批准企业合并、分立、变更组织形式、解散和清算方案；（七）决定修改企业章程；（八）企业章程规定的其他职权。
清单职权适用
-/
def check_60370634f57d_30 : Rule := ⟨.power, "合作股东大会是企业权力机构，行使下列职权：", ["决定或者罢免理事会、监事会成员", "审议批准企业年度财务预算、决算方案", "审议批准企业利润分配和亏损弥补方案", "审议批准企业股份调整方案", "审议批准企业增减注册资本方案", "审议批准企业合并、分立、变更组织形式、解散和清算方案", "决定修改企业章程", "企业章程规定的其他职权"]⟩
theorem rule_60370634f57d_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_60370634f57d_30.items[k]? = some s) (a : eligible e s) :
    review check_60370634f57d_30 e (k+1) = resolve .power (e.acted s) :=
  applicable check_60370634f57d_30 e k s h a
example : tests check_60370634f57d_30 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第三十四条（节选）　理事长行使下列职权：（一）召集和主持合作股东大会和理事会会议；（二）检查合作股东大会决议和理事会决议的实施情况；（三）企业章程规定的其他职权。
清单职权适用
-/
def check_60370634f57d_34 : Rule := ⟨.power, "理事长行使下列职权：", ["召集和主持合作股东大会和理事会会议", "检查合作股东大会决议和理事会决议的实施情况", "企业章程规定的其他职权"]⟩
theorem rule_60370634f57d_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_60370634f57d_34.items[k]? = some s) (a : eligible e s) :
    review check_60370634f57d_34 e (k+1) = resolve .power (e.acted s) :=
  applicable check_60370634f57d_34 e k s h a
example : tests check_60370634f57d_34 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第三十五条（节选）　企业经理对理事会负责，行使下列职权：（一）根据企业章程和理事会授权负责企业的日常经营管理；（二）组织实施合作股东大会和理事会的决议；（三）拟定企业的发展规划和年度生产经营计划草案；（四）提出企业经营方针和管理机构设置及规章制度草案；（五）提出企业年度财务预算、决算方案和利润分配方案；（六）提请聘任或者解聘企业副经理及财务主管，任免企业其他管理人员；（七）决定对企业副经理（不含副经理和财务主管）以下员工的录用、辞退和奖惩；（八）列席理事会会议；（九）企业章程或者理事会授予的其他职权。
清单职权适用
-/
def check_60370634f57d_35 : Rule := ⟨.power, "企业经理对理事会负责，行使下列职权：", ["根据企业章程和理事会授权负责企业的日常经营管理", "组织实施合作股东大会和理事会的决议", "拟定企业的发展规划和年度生产经营计划草案", "提出企业经营方针和管理机构设置及规章制度草案", "提出企业年度财务预算、决算方案和利润分配方案", "提请聘任或者解聘企业副经理及财务主管，任免企业其他管理人员", "决定对企业副经理（不含副经理和财务主管）以下员工的录用、辞退和奖惩", "列席理事会会议", "企业章程或者理事会授予的其他职权"]⟩
theorem rule_60370634f57d_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_60370634f57d_35.items[k]? = some s) (a : eligible e s) :
    review check_60370634f57d_35 e (k+1) = resolve .power (e.acted s) :=
  applicable check_60370634f57d_35 e k s h a
example : tests check_60370634f57d_35 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第十三条（节选）　经营者应当向消费者出具载明下列内容的凭据：（一）双方名称或者姓名、联系方式等；（二）经营者收款账户信息、预收金额、支付方式、履约保证措施；（三）兑付商品或者服务项目的内容、地点、数量、质量及兑付计算种类、收费标准、扣费方式；（四）履行期限，以及经营场所自有或者租赁、租期；（五）风险提示；（六）赠送权益的使用范围、条件及退款的处理方式；（七）变更、中止、终止等情形预收款的处理方式；（八）退款计算方法、渠道、手续费；（九）挂失、补办、转让方式；（十）消费记录、余额查询方式；（十一）违约责任；（十二）解决争议的方法。
清单义务适用
-/
def check_490acade2619_13 : Rule := ⟨.duty, "经营者应当向消费者出具载明下列内容的凭据：", ["双方名称或者姓名、联系方式等", "经营者收款账户信息、预收金额、支付方式、履约保证措施", "兑付商品或者服务项目的内容、地点、数量、质量及兑付计算种类、收费标准、扣费方式", "履行期限，以及经营场所自有或者租赁、租期", "风险提示", "赠送权益的使用范围、条件及退款的处理方式", "变更、中止、终止等情形预收款的处理方式", "退款计算方法、渠道、手续费", "挂失、补办、转让方式", "消费记录、余额查询方式", "违约责任", "解决争议的方法"]⟩
theorem rule_490acade2619_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_490acade2619_13.items[k]? = some s) (a : eligible e s) :
    review check_490acade2619_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_490acade2619_13 e k s h a
example : tests check_490acade2619_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第四条（节选）　城市基础设施特许经营可以采取下列方式：（一）在一定期限内，城市基础设施项目由特许经营者投资建设、运营，期限届满无偿移交回政府；（二）在一定期限内，城市基础设施由政府移交特许经营者运营，期限届满无偿移交回政府；（三）市人民政府同意的其他方式。
清单许可适用
-/
def check_fa34ceb6e8d4_4 : Rule := ⟨.option, "城市基础设施特许经营可以采取下列方式：", ["在一定期限内，城市基础设施项目由特许经营者投资建设、运营，期限届满无偿移交回政府", "在一定期限内，城市基础设施由政府移交特许经营者运营，期限届满无偿移交回政府", "市人民政府同意的其他方式"]⟩
theorem rule_fa34ceb6e8d4_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_fa34ceb6e8d4_4.items[k]? = some s) (a : eligible e s) :
    review check_fa34ceb6e8d4_4 e (k+1) = resolve .option (e.acted s) :=
  applicable check_fa34ceb6e8d4_4 e k s h a
example : tests check_fa34ceb6e8d4_4 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十八条（节选）　物业权利人在城市更新活动中，享有以下权利：（一）向本市各级人民政府及其有关部门提出更新需求和建议；（二）自行或者委托进行更新，也可以与市场主体合作进行更新；（三）更新后依法享有经营权和收益权；（四）城市更新项目涉及多个物业权利人的，依法享有相应的表决权，对共用部位、共用设施设备在更新后依实施方案享有收益权；（五）对城市更新实施过程享有知情权、监督权和建议权；（六）对侵害自己合法权益的行为，有权请求承担民事责任；（七）法律法规规定的其他权利。
清单权利适用
-/
def check_491eeed24ef3_18 : Rule := ⟨.right, "物业权利人在城市更新活动中，享有以下权利：", ["向本市各级人民政府及其有关部门提出更新需求和建议", "自行或者委托进行更新，也可以与市场主体合作进行更新", "更新后依法享有经营权和收益权", "城市更新项目涉及多个物业权利人的，依法享有相应的表决权，对共用部位、共用设施设备在更新后依实施方案享有收益权", "对城市更新实施过程享有知情权、监督权和建议权", "对侵害自己合法权益的行为，有权请求承担民事责任", "法律法规规定的其他权利"]⟩
theorem rule_491eeed24ef3_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_491eeed24ef3_18.items[k]? = some s) (a : eligible e s) :
    review check_491eeed24ef3_18 e (k+1) = resolve .right (e.acted s) :=
  applicable check_491eeed24ef3_18 e k s h a
example : tests check_491eeed24ef3_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十九条（节选）　物业权利人在城市更新活动中，应当遵守以下规定：（一）国家和本市城市更新有关法律法规规定和制度要求；（二）配合有关部门组织开展的城市更新相关现状调查、意愿调查等工作，提供相关资料；（三）履行业主义务，参与共有部分的管理，对共同决定事项进行协商，执行业主依法作出的共同决定；（四）执行经本人同意或者业主共同决定报有关部门依法审查通过的实施方案，履行相应的出资义务，做好配合工作。
清单义务适用
-/
def check_491eeed24ef3_19 : Rule := ⟨.duty, "物业权利人在城市更新活动中，应当遵守以下规定：", ["国家和本市城市更新有关法律法规规定和制度要求", "配合有关部门组织开展的城市更新相关现状调查、意愿调查等工作，提供相关资料", "履行业主义务，参与共有部分的管理，对共同决定事项进行协商，执行业主依法作出的共同决定", "执行经本人同意或者业主共同决定报有关部门依法审查通过的实施方案，履行相应的出资义务，做好配合工作"]⟩
theorem rule_491eeed24ef3_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_491eeed24ef3_19.items[k]? = some s) (a : eligible e s) :
    review check_491eeed24ef3_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_491eeed24ef3_19 e k s h a
example : tests check_491eeed24ef3_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十条（节选）　医疗保健机构除执行母婴保健法第十四条规定外，还应当提供下列服务：（一）建立围产保健档案；（二）对高危孕妇实行重点监护；（三）定期产后访视。
清单义务适用
-/
def check_2d953da17fac_10 : Rule := ⟨.duty, "医疗保健机构除执行母婴保健法第十四条规定外，还应当提供下列服务：", ["建立围产保健档案", "对高危孕妇实行重点监护", "定期产后访视"]⟩
theorem rule_2d953da17fac_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d953da17fac_10.items[k]? = some s) (a : eligible e s) :
    review check_2d953da17fac_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d953da17fac_10 e k s h a
example : tests check_2d953da17fac_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十一条（节选）　任何单位和个人不得从事下列活动：（一）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；（二）在禁渔区和禁渔期进行捕捞；（三）捕捞的渔获物中幼鱼超过规定的比例；（四）使用小于规定的最小网目尺寸的网具进行捕捞；（五）未经批准捕捞有重要经济价值的水生动物苗种和怀卵亲体；（六）未经批准捕捞国家重点保护的水生野生动物；（七）在禁止垂钓的水域进行垂钓。
清单禁止适用
-/
def check_a9d6f84a4a88_21 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列活动：", ["使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞", "在禁渔区和禁渔期进行捕捞", "捕捞的渔获物中幼鱼超过规定的比例", "使用小于规定的最小网目尺寸的网具进行捕捞", "未经批准捕捞有重要经济价值的水生动物苗种和怀卵亲体", "未经批准捕捞国家重点保护的水生野生动物", "在禁止垂钓的水域进行垂钓"]⟩
theorem rule_a9d6f84a4a88_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9d6f84a4a88_21.items[k]? = some s) (a : eligible e s) :
    review check_a9d6f84a4a88_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_a9d6f84a4a88_21 e k s h a
example : tests check_a9d6f84a4a88_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第二十四条（节选）　用能单位应当做好以下工作：（一）建立节能目标责任制和节能奖惩制度；（二）制定并实施节能计划和节能技术措施；（三）建立月度能源消费统计台帐和能源利用状况分析制度；（四）定期开展节能教育和岗位节能培训。
清单义务适用
-/
def check_5f0023bddd78_24 : Rule := ⟨.duty, "用能单位应当做好以下工作：", ["建立节能目标责任制和节能奖惩制度", "制定并实施节能计划和节能技术措施", "建立月度能源消费统计台帐和能源利用状况分析制度", "定期开展节能教育和岗位节能培训"]⟩
theorem rule_5f0023bddd78_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f0023bddd78_24.items[k]? = some s) (a : eligible e s) :
    review check_5f0023bddd78_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5f0023bddd78_24 e k s h a
example : tests check_5f0023bddd78_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十二条（节选）　公共机构应当落实下列节能管理工作：（一）制定年度节能目标和实施方案，有针对性地采取节能管理或者节能改造措施；（二）带头使用节能产品和设备，提高能源利用效率；（三）加强能源消费计量和监督管理，定期报告能源消费状况；（四）对重点用能部位的用能情况实行监测，采取有效措施降低能耗。
清单义务适用
-/
def check_5f0023bddd78_42 : Rule := ⟨.duty, "公共机构应当落实下列节能管理工作：", ["制定年度节能目标和实施方案，有针对性地采取节能管理或者节能改造措施", "带头使用节能产品和设备，提高能源利用效率", "加强能源消费计量和监督管理，定期报告能源消费状况", "对重点用能部位的用能情况实行监测，采取有效措施降低能耗"]⟩
theorem rule_5f0023bddd78_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_5f0023bddd78_42.items[k]? = some s) (a : eligible e s) :
    review check_5f0023bddd78_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5f0023bddd78_42 e k s h a
example : tests check_5f0023bddd78_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十条（节选）　机动车排放检验机构应当遵守以下规定：（一）保证检验设备正常运行；（二）有与其检验活动相适应的检验人员，保证其基本条件和技术能力持续符合资质认定条件和要求；（三）与生态环境部门联网，实时上传排放检验数据、视频等相关信息，保证联网设备正常运行；（四）严格按照机动车排放检验标准和规范进行检验；（五）如实填写检验信息，按照规定记录机动车及其所有人的相关信息，提供准确的机动车排放污染物检验报告；（六）建立机动车排放检验档案，按照相关环保标准规定的期限对排放检验的数据信息进行保存；（七）不得擅自终止检验活动。
清单义务适用
-/
def check_bb673a918136_20 : Rule := ⟨.duty, "机动车排放检验机构应当遵守以下规定：", ["保证检验设备正常运行", "有与其检验活动相适应的检验人员，保证其基本条件和技术能力持续符合资质认定条件和要求", "与生态环境部门联网，实时上传排放检验数据、视频等相关信息，保证联网设备正常运行", "严格按照机动车排放检验标准和规范进行检验", "如实填写检验信息，按照规定记录机动车及其所有人的相关信息，提供准确的机动车排放污染物检验报告", "建立机动车排放检验档案，按照相关环保标准规定的期限对排放检验的数据信息进行保存", "不得擅自终止检验活动"]⟩
theorem rule_bb673a918136_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_bb673a918136_20.items[k]? = some s) (a : eligible e s) :
    review check_bb673a918136_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bb673a918136_20 e k s h a
example : tests check_bb673a918136_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十四条（节选）　机动车维修经营者应当遵守以下规定：（一）严格按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证；（二）与交通部门联网，实时传输维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，如实记录机动车排放达标维修情况；（三）建立完整的维修档案，实行档案电子化管理。
清单义务适用
-/
def check_bb673a918136_24 : Rule := ⟨.duty, "机动车维修经营者应当遵守以下规定：", ["严格按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证", "与交通部门联网，实时传输维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，如实记录机动车排放达标维修情况", "建立完整的维修档案，实行档案电子化管理"]⟩
theorem rule_bb673a918136_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_bb673a918136_24.items[k]? = some s) (a : eligible e s) :
    review check_bb673a918136_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bb673a918136_24 e k s h a
example : tests check_bb673a918136_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第二十五条（节选）　法律援助可以采取下列形式：（一）解答法律咨询、代拟法律文书；（二）刑事辩护、刑事代理；（三）民事、行政诉讼代理；（四）行政复议代理，劳动、人事争议仲裁代理和其他非诉讼法律事务代理；（五）法律、法规规定的其他法律援助形式。
清单许可适用
-/
def check_6e07009da71d_25 : Rule := ⟨.option, "法律援助可以采取下列形式：", ["解答法律咨询、代拟法律文书", "刑事辩护、刑事代理", "民事、行政诉讼代理", "行政复议代理，劳动、人事争议仲裁代理和其他非诉讼法律事务代理", "法律、法规规定的其他法律援助形式"]⟩
theorem rule_6e07009da71d_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_6e07009da71d_25.items[k]? = some s) (a : eligible e s) :
    review check_6e07009da71d_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_6e07009da71d_25 e k s h a
example : tests check_6e07009da71d_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十七条（节选）　消防安全重点单位除应当遵守本条例第十六条规定外，还应当履行下列消防安全职责：（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；（三）实行每日防火巡查，并建立巡查记录；（四）对职工进行岗前消防安全培训，每年至少组织一次消防安全培训，每半年至少组织一次有针对性的消防演练；（五）按照电气防火技术标准和管理规定定期对电气防火安全进行检测，检测记录应当完整准确，存档备查。
清单义务适用
-/
def check_e9ae54ac125c_17 : Rule := ⟨.duty, "消防安全重点单位除应当遵守本条例第十六条规定外，还应当履行下列消防安全职责：", ["确定消防安全管理人，组织实施本单位的消防安全管理工作", "建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理", "实行每日防火巡查，并建立巡查记录", "对职工进行岗前消防安全培训，每年至少组织一次消防安全培训，每半年至少组织一次有针对性的消防演练", "按照电气防火技术标准和管理规定定期对电气防火安全进行检测，检测记录应当完整准确，存档备查"]⟩
theorem rule_e9ae54ac125c_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_e9ae54ac125c_17.items[k]? = some s) (a : eligible e s) :
    review check_e9ae54ac125c_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e9ae54ac125c_17 e k s h a
example : tests check_e9ae54ac125c_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十二条（节选）　施工单位进行施工动火作业应当遵守下列消防安全规定：（一）制定动火作业方案，明确现场相关人员的消防安全责任，确保动火作业的人员资格、作业环境、安全措施、应急处置等符合消防安全规定；（二）按照规定办理内部动火审批手续；（三）遵守动火作业视频监控规定，不得在监控范围外动火作业；（四）制定灭火和应急疏散专项预案并组织演练。
清单义务适用
-/
def check_e9ae54ac125c_32 : Rule := ⟨.duty, "施工单位进行施工动火作业应当遵守下列消防安全规定：", ["制定动火作业方案，明确现场相关人员的消防安全责任，确保动火作业的人员资格、作业环境、安全措施、应急处置等符合消防安全规定", "按照规定办理内部动火审批手续", "遵守动火作业视频监控规定，不得在监控范围外动火作业", "制定灭火和应急疏散专项预案并组织演练"]⟩
theorem rule_e9ae54ac125c_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_e9ae54ac125c_32.items[k]? = some s) (a : eligible e s) :
    review check_e9ae54ac125c_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e9ae54ac125c_32 e k s h a
example : tests check_e9ae54ac125c_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第六条（节选）　市住房和城乡建设主管部门履行下列职责：（一）制定本市物业管理相关政策并组织实施；（二）指导和监督区住房和城乡建设或者房屋主管部门开展物业管理的监督管理工作；（三）指导和监督本市住宅专项维修资金的筹集、管理和使用；（四）建立健全业主委员会、物业管理委员会委员培训制度；（五）制定临时管理规约、管理规约、业主大会议事规则、物业服务合同等示范文本和相关标准；（六）建立全市统一的物业管理信用信息、业主电子共同决策等信息系统；（七）指导行业协会制定和实施自律性规范；（八）实施物业管理方面的其他监督管理职责。
清单职责适用
-/
def check_f6387d871123_6 : Rule := ⟨.responsibility, "市住房和城乡建设主管部门履行下列职责：", ["制定本市物业管理相关政策并组织实施", "指导和监督区住房和城乡建设或者房屋主管部门开展物业管理的监督管理工作", "指导和监督本市住宅专项维修资金的筹集、管理和使用", "建立健全业主委员会、物业管理委员会委员培训制度", "制定临时管理规约、管理规约、业主大会议事规则、物业服务合同等示范文本和相关标准", "建立全市统一的物业管理信用信息、业主电子共同决策等信息系统", "指导行业协会制定和实施自律性规范", "实施物业管理方面的其他监督管理职责"]⟩
theorem rule_f6387d871123_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_f6387d871123_6.items[k]? = some s) (a : eligible e s) :
    review check_f6387d871123_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f6387d871123_6 e k s h a
example : tests check_f6387d871123_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第十六条（节选）　申请办理采矿许可证，应当向地质矿产行政主管部门提交下列资料：（一）申请登记书和矿区范围图；（二）采矿权申请人资质条件的证明；（三）依法设立矿山企业的批准文件；（四）工商行政管理部门核准登记的企业名称；（五）必要的地质资料、占用储量登记表、开采设计图纸和说明；（六）矿产资源开发、综合利用和保护方案；（七）开采矿产资源的环境影响评价报告；（八）法律、法规、规章规定的其他资料。
清单义务适用
-/
def check_d3a0e77d33e0_16 : Rule := ⟨.duty, "申请办理采矿许可证，应当向地质矿产行政主管部门提交下列资料：", ["申请登记书和矿区范围图", "采矿权申请人资质条件的证明", "依法设立矿山企业的批准文件", "工商行政管理部门核准登记的企业名称", "必要的地质资料、占用储量登记表、开采设计图纸和说明", "矿产资源开发、综合利用和保护方案", "开采矿产资源的环境影响评价报告", "法律、法规、规章规定的其他资料"]⟩
theorem rule_d3a0e77d33e0_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3a0e77d33e0_16.items[k]? = some s) (a : eligible e s) :
    review check_d3a0e77d33e0_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d3a0e77d33e0_16 e k s h a
example : tests check_d3a0e77d33e0_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十三条（节选）　供水单位应当遵守下列规定：（一）明确负责节水工作的机构或者人员，建立节水管理制度，确定节水目标；（二）取水、供水过程安装水计量设施，建立健全水计量设施信息台账。
清单义务适用
-/
def check_a06122e15e49_23 : Rule := ⟨.duty, "供水单位应当遵守下列规定：", ["明确负责节水工作的机构或者人员，建立节水管理制度，确定节水目标", "取水、供水过程安装水计量设施，建立健全水计量设施信息台账"]⟩
theorem rule_a06122e15e49_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_a06122e15e49_23.items[k]? = some s) (a : eligible e s) :
    review check_a06122e15e49_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a06122e15e49_23 e k s h a
example : tests check_a06122e15e49_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十一条（节选）　街道办事处行使下列职权：（一）参与辖区有关设施的规划编制、建设和验收；（二）对涉及辖区的全市性、全区性重大事项和重大决策提出意见和建议；（三）指挥调度区人民政府工作部门开展联合执法；（四）统一领导、指挥调度区人民政府工作部门派出机构，对其工作考核和人事任免提出意见和建议；（五）对涉及多个部门协同解决的综合性事项进行统筹协调和考核督办；（六）统筹管理和安排下沉人员、资金；（七）统筹协管员日常管理。
清单职权适用
-/
def check_bb64a57ec8c1_11 : Rule := ⟨.power, "街道办事处行使下列职权：", ["参与辖区有关设施的规划编制、建设和验收", "对涉及辖区的全市性、全区性重大事项和重大决策提出意见和建议", "指挥调度区人民政府工作部门开展联合执法", "统一领导、指挥调度区人民政府工作部门派出机构，对其工作考核和人事任免提出意见和建议", "对涉及多个部门协同解决的综合性事项进行统筹协调和考核督办", "统筹管理和安排下沉人员、资金", "统筹协管员日常管理"]⟩
theorem rule_bb64a57ec8c1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_bb64a57ec8c1_11.items[k]? = some s) (a : eligible e s) :
    review check_bb64a57ec8c1_11 e (k+1) = resolve .power (e.acted s) :=
  applicable check_bb64a57ec8c1_11 e k s h a
example : tests check_bb64a57ec8c1_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第三十三条（节选）　运营单位应当提供以下信息服务：（一）在车站醒目位置公布首末班车行车时刻表及换乘指示信息；（二）通过广播、电子显示屏等提供列车到达、间隔时间，车辆运行状况提示和安全提示等信息；（三）运用多种信息发布手段及时告知乘客运营计划调整等信息；（四）通过静态标志标识系统，向乘客提供设施名称及其位置、设施导向、禁止行为和危险警告等信息；（五）在车站提供问讯服务。
清单义务适用
-/
def check_74c873796ae2_33 : Rule := ⟨.duty, "运营单位应当提供以下信息服务：", ["在车站醒目位置公布首末班车行车时刻表及换乘指示信息", "通过广播、电子显示屏等提供列车到达、间隔时间，车辆运行状况提示和安全提示等信息", "运用多种信息发布手段及时告知乘客运营计划调整等信息", "通过静态标志标识系统，向乘客提供设施名称及其位置、设施导向、禁止行为和危险警告等信息", "在车站提供问讯服务"]⟩
theorem rule_74c873796ae2_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_74c873796ae2_33.items[k]? = some s) (a : eligible e s) :
    review check_74c873796ae2_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_74c873796ae2_33 e k s h a
example : tests check_74c873796ae2_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三十七条（节选）　机动车维修经营者应当遵守下列规定：（一）在维修接待场所的醒目位置公示相关服务制度、服务项目、服务承诺、价格标准和投诉举报电话等；（二）将维修项目及其工时定额、收费标准等服务信息录入本市道路运输信息系统，并保证信息及时、真实、有效；（三）按照公示的标准收取修理费，分项计算工时费、材料费并将结算票据和结算清单交付托修方；（四）对机动车进行大修和二级维护的，使用规范的合同文本与托修方签订维修合同，并建立维修档案；（五）按照机动车维修技术标准、技术规范维修车辆；（六）执行机动车维修质量检验制度。
清单义务适用
-/
def check_80728dd05c7f_37 : Rule := ⟨.duty, "机动车维修经营者应当遵守下列规定：", ["在维修接待场所的醒目位置公示相关服务制度、服务项目、服务承诺、价格标准和投诉举报电话等", "将维修项目及其工时定额、收费标准等服务信息录入本市道路运输信息系统，并保证信息及时、真实、有效", "按照公示的标准收取修理费，分项计算工时费、材料费并将结算票据和结算清单交付托修方", "对机动车进行大修和二级维护的，使用规范的合同文本与托修方签订维修合同，并建立维修档案", "按照机动车维修技术标准、技术规范维修车辆", "执行机动车维修质量检验制度"]⟩
theorem rule_80728dd05c7f_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_80728dd05c7f_37.items[k]? = some s) (a : eligible e s) :
    review check_80728dd05c7f_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_80728dd05c7f_37 e k s h a
example : tests check_80728dd05c7f_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四十三条（节选）　跨省市客运经营者应当遵守下列运营安全规定：（一）按照有关标准和规定，安装并使用远程定位监控系统，并保证与本市道路运输信息共享平台的实时连通；（二）运营里程在四百公里以上的，配备两名或者两名以上驾驶员；（三）采取有效措施，防止驾驶员连续驾驶时间超过四个小时；（四）运营中保持车内通道的畅通，采取必要措施保证随车运输行李的平稳和固定。
清单义务适用
-/
def check_80728dd05c7f_43 : Rule := ⟨.duty, "跨省市客运经营者应当遵守下列运营安全规定：", ["按照有关标准和规定，安装并使用远程定位监控系统，并保证与本市道路运输信息共享平台的实时连通", "运营里程在四百公里以上的，配备两名或者两名以上驾驶员", "采取有效措施，防止驾驶员连续驾驶时间超过四个小时", "运营中保持车内通道的畅通，采取必要措施保证随车运输行李的平稳和固定"]⟩
theorem rule_80728dd05c7f_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_80728dd05c7f_43.items[k]? = some s) (a : eligible e s) :
    review check_80728dd05c7f_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_80728dd05c7f_43 e k s h a
example : tests check_80728dd05c7f_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十六条（节选）　用人单位报送集体合同备案时，应当提交以下材料：（一）首席代表和协商代表的姓名、性别、年龄、工作单位、职务、居民身份证号码；（二）职工代表大会、职工大会或者职工代表会议通过集体合同的决议；（三）集体合同正式文本；（四）注册登记证明。
清单义务适用
-/
def check_6c4a53bd9021_46 : Rule := ⟨.duty, "用人单位报送集体合同备案时，应当提交以下材料：", ["首席代表和协商代表的姓名、性别、年龄、工作单位、职务、居民身份证号码", "职工代表大会、职工大会或者职工代表会议通过集体合同的决议", "集体合同正式文本", "注册登记证明"]⟩
theorem rule_6c4a53bd9021_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_6c4a53bd9021_46.items[k]? = some s) (a : eligible e s) :
    review check_6c4a53bd9021_46 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6c4a53bd9021_46 e k s h a
example : tests check_6c4a53bd9021_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第二十五条（节选）　代表性传承人应当坚持德艺双馨，遵守法律法规，并履行下列义务：（一）开展传承活动，培养后继人才；（二）妥善整理、保存相关实物和资料；（三）参与公益性宣传、展示、交流等活动；（四）配合文化和旅游主管部门及有关部门进行非物质文化遗产调查。
清单义务适用
-/
def check_b5d83e6244aa_25 : Rule := ⟨.duty, "代表性传承人应当坚持德艺双馨，遵守法律法规，并履行下列义务：", ["开展传承活动，培养后继人才", "妥善整理、保存相关实物和资料", "参与公益性宣传、展示、交流等活动", "配合文化和旅游主管部门及有关部门进行非物质文化遗产调查"]⟩
theorem rule_b5d83e6244aa_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_b5d83e6244aa_25.items[k]? = some s) (a : eligible e s) :
    review check_b5d83e6244aa_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b5d83e6244aa_25 e k s h a
example : tests check_b5d83e6244aa_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第十九条（节选）　开发区的企业，分别享受下列优惠待遇：（一）外商投资企业享受国家规定的沿海开放城市经济技术开发区和本市规定的有关外商投资企业的优惠待遇；（二）高新技术企业享受国家和本市规定的鼓励高新技术发展的优惠待遇；（三）国家和本市给予开发区企业的其他优惠待遇。
清单权利适用
-/
def check_a4db9d566f2a_19 : Rule := ⟨.right, "开发区的企业，分别享受下列优惠待遇：", ["外商投资企业享受国家规定的沿海开放城市经济技术开发区和本市规定的有关外商投资企业的优惠待遇", "高新技术企业享受国家和本市规定的鼓励高新技术发展的优惠待遇", "国家和本市给予开发区企业的其他优惠待遇"]⟩
theorem rule_a4db9d566f2a_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_a4db9d566f2a_19.items[k]? = some s) (a : eligible e s) :
    review check_a4db9d566f2a_19 e (k+1) = resolve .right (e.acted s) :=
  applicable check_a4db9d566f2a_19 e k s h a
example : tests check_a4db9d566f2a_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
