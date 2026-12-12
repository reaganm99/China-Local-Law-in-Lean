import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第九条（节选）　主席团在召集和主持人民代表大会会议时，行使下列职权：（一）确定人民代表大会会议召开时间；（二）决定列席人民代表大会会议人员名单；（三）提出人民代表大会会议议程草案、选举办法草案，代表议案、建议、批评和意见处理办法草案，主席团成员、代表资格审查委员会成员等建议名单，提请大会会议选举或者通过；（四）决定本级人民政府提出的议案提交大会会议审议，代表联名提出的议案是否列入大会会议议程；（五）依照法定程序提出主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单；（六）决定代表联名提出的质询案的处理，将主席团或者代表联名提出的罢免案提请大会会议审议；（七）提出各项决议、决定草案，提请大会会议审议和表决；（八）法律、法规规定的其他职权。
清单职权适用
-/
def check_9b4fa6d2f573_9 : Rule := ⟨.power, "主席团在召集和主持人民代表大会会议时，行使下列职权：", ["确定人民代表大会会议召开时间", "决定列席人民代表大会会议人员名单", "提出人民代表大会会议议程草案、选举办法草案，代表议案、建议、批评和意见处理办法草案，主席团成员、代表资格审查委员会成员等建议名单，提请大会会议选举或者通过", "决定本级人民政府提出的议案提交大会会议审议，代表联名提出的议案是否列入大会会议议程", "依照法定程序提出主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "决定代表联名提出的质询案的处理，将主席团或者代表联名提出的罢免案提请大会会议审议", "提出各项决议、决定草案，提请大会会议审议和表决", "法律、法规规定的其他职权"]⟩
theorem rule_9b4fa6d2f573_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_9b4fa6d2f573_9.items[k]? = some s) (a : eligible e s) :
    review check_9b4fa6d2f573_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_9b4fa6d2f573_9 e k s h a
example : tests check_9b4fa6d2f573_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第七条（节选）　职工代表大会行使下列职权：（一）审议通过集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（二）听取企业发展、生产经营管理、履行集体合同、开展民主管理活动等情况的报告；（三）选举职工董事、职工监事和参加平等协商的职工代表，推荐劳动模范候选人；（四）讨论有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律等直接涉及职工切身利益的规章制度或者重大事项方案，提出意见和建议；（五）督促企业执行劳动法律法规和最低工资制度，履行集体合同和劳动合同，实行厂务公开，执行职工代表大会决议和决定，办理职工代表大会代表提案；（六）教育和督促职工遵纪守法、诚实守信、积极参与企业民主管理；（七）法律、法规规定的其他职权。
清单职权适用
-/
def check_4bce3ffa604a_7 : Rule := ⟨.power, "职工代表大会行使下列职权：", ["审议通过集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "听取企业发展、生产经营管理、履行集体合同、开展民主管理活动等情况的报告", "选举职工董事、职工监事和参加平等协商的职工代表，推荐劳动模范候选人", "讨论有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律等直接涉及职工切身利益的规章制度或者重大事项方案，提出意见和建议", "督促企业执行劳动法律法规和最低工资制度，履行集体合同和劳动合同，实行厂务公开，执行职工代表大会决议和决定，办理职工代表大会代表提案", "教育和督促职工遵纪守法、诚实守信、积极参与企业民主管理", "法律、法规规定的其他职权"]⟩
theorem rule_4bce3ffa604a_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bce3ffa604a_7.items[k]? = some s) (a : eligible e s) :
    review check_4bce3ffa604a_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_4bce3ffa604a_7 e k s h a
example : tests check_4bce3ffa604a_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第八条（节选）　国有企业职工代表大会除行使本条例第七条规定的职权外，还行使下列职权：（一）听取和审议企业经营方针、长远规划、年度计划、基本建设方案、重大技术改造方案、职工培训计划、留用资金分配和使用方案、承包和租赁经营责任制方案、企业改制、重组、破产方案等报告，提出意见和建议；（二）审查同意或者否决企业改制职工安置方案、工资调整方案、奖金分配方案、劳动保护措施、奖惩办法以及其他重要的规章制度；（三）审议决定职工福利基金使用方案和其他有关职工生活福利的重大事项；（四）评议、监督企业中高级管理人员，提出奖惩和任免的建议。
清单职权适用
-/
def check_4bce3ffa604a_8 : Rule := ⟨.power, "国有企业职工代表大会除行使本条例第七条规定的职权外，还行使下列职权：", ["听取和审议企业经营方针、长远规划、年度计划、基本建设方案、重大技术改造方案、职工培训计划、留用资金分配和使用方案、承包和租赁经营责任制方案、企业改制、重组、破产方案等报告，提出意见和建议", "审查同意或者否决企业改制职工安置方案、工资调整方案、奖金分配方案、劳动保护措施、奖惩办法以及其他重要的规章制度", "审议决定职工福利基金使用方案和其他有关职工生活福利的重大事项", "评议、监督企业中高级管理人员，提出奖惩和任免的建议"]⟩
theorem rule_4bce3ffa604a_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bce3ffa604a_8.items[k]? = some s) (a : eligible e s) :
    review check_4bce3ffa604a_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_4bce3ffa604a_8 e k s h a
example : tests check_4bce3ffa604a_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二十条（节选）　企业应当公开下列事项：（一）除商业秘密外的企业发展规划和生产经营情况；（二）有关涉及职工切身利益的方案、决定；（三）企业制订的规章制度及其执行情况；（四）签订、履行劳动合同、集体合同和工资集体协议情况；（五）法律、法规和企业章程规定的其他事项。
清单义务适用
-/
def check_4bce3ffa604a_20 : Rule := ⟨.duty, "企业应当公开下列事项：", ["除商业秘密外的企业发展规划和生产经营情况", "有关涉及职工切身利益的方案、决定", "企业制订的规章制度及其执行情况", "签订、履行劳动合同、集体合同和工资集体协议情况", "法律、法规和企业章程规定的其他事项"]⟩
theorem rule_4bce3ffa604a_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bce3ffa604a_20.items[k]? = some s) (a : eligible e s) :
    review check_4bce3ffa604a_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4bce3ffa604a_20 e k s h a
example : tests check_4bce3ffa604a_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二十一条（节选）　国有企业、集体企业除公开本条例第二十条所列事项外，还应当公开下列事项：（一）除商业秘密外的企业投资方案、重大技术改造方案等重大决策；（二）年度生产经营目标完成情况，大额资金使用、工程建设项目的招投标、大宗物资采购供应、企业重大资产权属变化、资产评估等生产经营重大问题；（三）民主评议企业管理人员情况，企业业务招待费用使用等情况。
清单义务适用
-/
def check_4bce3ffa604a_21 : Rule := ⟨.duty, "国有企业、集体企业除公开本条例第二十条所列事项外，还应当公开下列事项：", ["除商业秘密外的企业投资方案、重大技术改造方案等重大决策", "年度生产经营目标完成情况，大额资金使用、工程建设项目的招投标、大宗物资采购供应、企业重大资产权属变化、资产评估等生产经营重大问题", "民主评议企业管理人员情况，企业业务招待费用使用等情况"]⟩
theorem rule_4bce3ffa604a_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bce3ffa604a_21.items[k]? = some s) (a : eligible e s) :
    review check_4bce3ffa604a_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4bce3ffa604a_21 e k s h a
example : tests check_4bce3ffa604a_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二十二条（节选）　厂务公开可以采用下列形式：（一）向职工代表大会或者职工大会报告；（二）在职工议事会、联席会议、企业情况发布会上公布；（三）设立固定的厂务公开栏；（四）企业内部信息网络、企业报刊、广播、黑板报等便于职工知晓的其他形式。
清单许可适用
-/
def check_4bce3ffa604a_22 : Rule := ⟨.option, "厂务公开可以采用下列形式：", ["向职工代表大会或者职工大会报告", "在职工议事会、联席会议、企业情况发布会上公布", "设立固定的厂务公开栏", "企业内部信息网络、企业报刊、广播、黑板报等便于职工知晓的其他形式"]⟩
theorem rule_4bce3ffa604a_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bce3ffa604a_22.items[k]? = some s) (a : eligible e s) :
    review check_4bce3ffa604a_22 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4bce3ffa604a_22 e k s h a
example : tests check_4bce3ffa604a_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二十六条（节选）　职工董事、职工监事享有其他董事、监事同等的权利，履行下列义务：（一）听取职工的意见和建议，在董事会、监事会上真实、准确、全面地反映职工的意见；（二）参与企业决策、监督时，代表职工利益行使权利，认真履行职责；（三）每年一次向职工代表大会报告履行职责的情况，接受职工的监督；（四）法律、法规和企业章程规定的董事、监事的其他义务。
清单义务适用
-/
def check_4bce3ffa604a_26 : Rule := ⟨.duty, "职工董事、职工监事享有其他董事、监事同等的权利，履行下列义务：", ["听取职工的意见和建议，在董事会、监事会上真实、准确、全面地反映职工的意见", "参与企业决策、监督时，代表职工利益行使权利，认真履行职责", "每年一次向职工代表大会报告履行职责的情况，接受职工的监督", "法律、法规和企业章程规定的董事、监事的其他义务"]⟩
theorem rule_4bce3ffa604a_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bce3ffa604a_26.items[k]? = some s) (a : eligible e s) :
    review check_4bce3ffa604a_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4bce3ffa604a_26 e k s h a
example : tests check_4bce3ffa604a_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十六条（节选）　对列入严重失信名单的信息主体，国家机关可以采取下列惩戒措施：（一）限制参加政府采购，政府投资项目招标投标，国有土地招标、拍卖、挂牌等公共资源交易活动；（二）实施市场和行业禁入（退出）措施；（三）限制参与基础设施和公共事业特许经营活动；（四）限制高消费；（五）限制任职资格；（六）限制享受财政资金补助等政策扶持；（七）限制参加国家机关组织的各类表彰奖励活动；（八）撤销相关荣誉称号；（九）法律、法规、规章以及国家和省规定可以采取的其他惩戒措施。
清单许可适用
-/
def check_9254a041d75b_26 : Rule := ⟨.option, "对列入严重失信名单的信息主体，国家机关可以采取下列惩戒措施：", ["限制参加政府采购，政府投资项目招标投标，国有土地招标、拍卖、挂牌等公共资源交易活动", "实施市场和行业禁入（退出）措施", "限制参与基础设施和公共事业特许经营活动", "限制高消费", "限制任职资格", "限制享受财政资金补助等政策扶持", "限制参加国家机关组织的各类表彰奖励活动", "撤销相关荣誉称号", "法律、法规、规章以及国家和省规定可以采取的其他惩戒措施"]⟩
theorem rule_9254a041d75b_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_9254a041d75b_26.items[k]? = some s) (a : eligible e s) :
    review check_9254a041d75b_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_9254a041d75b_26 e k s h a
example : tests check_9254a041d75b_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第十五条（节选）　社员（代表）大会行使下列职权：（一）修改章程；（二）选举或者罢免理事会、监事会（监事）成员；（三）决定增减注册资金和股金转让；（四）决定合并、分立、终止、清算；（五）审议理事会、监事会（监事）工作报告和财务报告；（六）决定经营方针和投资计划；（七）决定重大财产处置及对外担保事项；（八）决定盈余分配和弥补亏损方案；（九）章程规定应当由其决定的重大事项。
清单职权适用
-/
def check_8f538e7242cf_15 : Rule := ⟨.power, "社员（代表）大会行使下列职权：", ["修改章程", "选举或者罢免理事会、监事会（监事）成员", "决定增减注册资金和股金转让", "决定合并、分立、终止、清算", "审议理事会、监事会（监事）工作报告和财务报告", "决定经营方针和投资计划", "决定重大财产处置及对外担保事项", "决定盈余分配和弥补亏损方案", "章程规定应当由其决定的重大事项"]⟩
theorem rule_8f538e7242cf_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_8f538e7242cf_15.items[k]? = some s) (a : eligible e s) :
    review check_8f538e7242cf_15 e (k+1) = resolve .power (e.acted s) :=
  applicable check_8f538e7242cf_15 e k s h a
example : tests check_8f538e7242cf_15 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第十七条（节选）　保护规划应当包括下列主要内容：（一）保护原则、保护内容和保护范围；（二）保护措施、改造利用强度和建设控制要求；（三）传统格局、历史风貌和传统文化生态保护要求；（四）历史文化街区、名镇、名村的核心保护范围、建设控制地带及其保护要求；（五）文物保护单位、文物保护点名录及其保护措施；（六）历史建筑名录及其保护要求；（七）非物质文化遗产保护传承要求；（八）保护规划分期实施方案。
清单义务适用
-/
def check_40b7dda35bc5_17 : Rule := ⟨.duty, "保护规划应当包括下列主要内容：", ["保护原则、保护内容和保护范围", "保护措施、改造利用强度和建设控制要求", "传统格局、历史风貌和传统文化生态保护要求", "历史文化街区、名镇、名村的核心保护范围、建设控制地带及其保护要求", "文物保护单位、文物保护点名录及其保护措施", "历史建筑名录及其保护要求", "非物质文化遗产保护传承要求", "保护规划分期实施方案"]⟩
theorem rule_40b7dda35bc5_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_40b7dda35bc5_17.items[k]? = some s) (a : eligible e s) :
    review check_40b7dda35bc5_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_40b7dda35bc5_17 e k s h a
example : tests check_40b7dda35bc5_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第九条（节选）　需要提请本级人民代表大会常务委员会作出决议、决定的重大事项，有关议案或者报告一般应当包括以下主要内容：（一）重大事项的基本情况、必要性、需要解决的主要问题；（二）重大事项的决策方案及其可行性的论证情况说明；（三）有关法律、法规、规章和政策依据；（四）公众参与、专家论证、风险评估、合法性审查和集体讨论、决定等情况；（五）有关方面的意见、建议以及协调情况。
清单义务适用
-/
def check_3c66e5e410a9_9 : Rule := ⟨.duty, "需要提请本级人民代表大会常务委员会作出决议、决定的重大事项，有关议案或者报告一般应当包括以下主要内容：", ["重大事项的基本情况、必要性、需要解决的主要问题", "重大事项的决策方案及其可行性的论证情况说明", "有关法律、法规、规章和政策依据", "公众参与、专家论证、风险评估、合法性审查和集体讨论、决定等情况", "有关方面的意见、建议以及协调情况"]⟩
theorem rule_3c66e5e410a9_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_3c66e5e410a9_9.items[k]? = some s) (a : eligible e s) :
    review check_3c66e5e410a9_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3c66e5e410a9_9 e k s h a
example : tests check_3c66e5e410a9_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第七条（节选）　省、设区的市哲学社会科学工作机构承担以下职责：（一）拟订并组织实施哲学社会科学发展专项规划；（二）组织指导哲学社会科学学术研究、交流和普及活动；（三）指导新型智库和学术创新平台建设；（四）推进哲学社会科学人才队伍建设；（五）组织评选、推荐哲学社会科学优秀成果；（六）落实哲学社会科学工作领导机构交办的其他工作。
清单职责适用
-/
def check_847150fa57fb_7 : Rule := ⟨.responsibility, "省、设区的市哲学社会科学工作机构承担以下职责：", ["拟订并组织实施哲学社会科学发展专项规划", "组织指导哲学社会科学学术研究、交流和普及活动", "指导新型智库和学术创新平台建设", "推进哲学社会科学人才队伍建设", "组织评选、推荐哲学社会科学优秀成果", "落实哲学社会科学工作领导机构交办的其他工作"]⟩
theorem rule_847150fa57fb_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_847150fa57fb_7.items[k]? = some s) (a : eligible e s) :
    review check_847150fa57fb_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_847150fa57fb_7 e k s h a
example : tests check_847150fa57fb_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第十六条（节选）　项目组织实施单位应当向县（市、区）国土资源主管部门提交下列材料：（一）土地整治项目立项申请书；（二）土地整治项目规划设计材料及相关图件；（三）土地整治项目资金预算；（四）建筑物所有权人、土地使用权人以及村经济合作社或者村民（代表）会议的意见；（五）土地整治后形成耕地的后续管护方案；（六）法律、法规规定应当提交的其他材料。
清单义务适用
-/
def check_0c33a0f57465_16 : Rule := ⟨.duty, "项目组织实施单位应当向县（市、区）国土资源主管部门提交下列材料：", ["土地整治项目立项申请书", "土地整治项目规划设计材料及相关图件", "土地整治项目资金预算", "建筑物所有权人、土地使用权人以及村经济合作社或者村民（代表）会议的意见", "土地整治后形成耕地的后续管护方案", "法律、法规规定应当提交的其他材料"]⟩
theorem rule_0c33a0f57465_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_0c33a0f57465_16.items[k]? = some s) (a : eligible e s) :
    review check_0c33a0f57465_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0c33a0f57465_16 e k s h a
example : tests check_0c33a0f57465_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十六条（节选）　县级以上人民政府国土资源主管部门履行土地整治监督管理职责时，可以采取下列措施：（一）要求被检查的单位或者个人提供土地整治项目的有关文件和资料，进行查阅或者复制；（二）要求被检查单位或者个人就有关问题作出说明；（三）进入土地整治项目现场进行勘测；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_0c33a0f57465_26 : Rule := ⟨.option, "县级以上人民政府国土资源主管部门履行土地整治监督管理职责时，可以采取下列措施：", ["要求被检查的单位或者个人提供土地整治项目的有关文件和资料，进行查阅或者复制", "要求被检查单位或者个人就有关问题作出说明", "进入土地整治项目现场进行勘测", "法律、法规规定的其他措施"]⟩
theorem rule_0c33a0f57465_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_0c33a0f57465_26.items[k]? = some s) (a : eligible e s) :
    review check_0c33a0f57465_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_0c33a0f57465_26 e k s h a
example : tests check_0c33a0f57465_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第七条（节选）　县级以上人民政府设立的安全生产委员会，在本级人民政府领导下履行以下职责：（一）分析研判安全生产形势，研究解决安全生产监督管理工作中的重大问题；（二）统筹协调、部署指导、督察考核安全生产工作；（三）研究确定成员单位安全生产工作责任清单、任务清单，报本级人民政府批准后执行；（四）建立并落实安全生产巡查、约谈、挂牌督办等制度；（五）完成上级安全生产委员会和本级人民政府交办的其他安全生产工作。
清单职责适用
-/
def check_b5167ffa0dff_7 : Rule := ⟨.responsibility, "县级以上人民政府设立的安全生产委员会，在本级人民政府领导下履行以下职责：", ["分析研判安全生产形势，研究解决安全生产监督管理工作中的重大问题", "统筹协调、部署指导、督察考核安全生产工作", "研究确定成员单位安全生产工作责任清单、任务清单，报本级人民政府批准后执行", "建立并落实安全生产巡查、约谈、挂牌督办等制度", "完成上级安全生产委员会和本级人民政府交办的其他安全生产工作"]⟩
theorem rule_b5167ffa0dff_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_b5167ffa0dff_7.items[k]? = some s) (a : eligible e s) :
    review check_b5167ffa0dff_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_b5167ffa0dff_7 e k s h a
example : tests check_b5167ffa0dff_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十六条（节选）　勘察设计文件必须符合下列基本要求：（一）符合有关法律、法规和技术标准、规范、规程以及合同规定；（二）勘察文件内容应准确、可靠、合理；（三）设计文件必须以勘察文件为依据，满足相应设计阶段的技术要求，施工图纸完整配套，标注清楚，说明完整；（四）设计文件选用的建筑材料、设备、构配件应注明其规格、型号、性能、色彩等技术指标和质量要求，除有特殊要求的建筑材料、专用设备、工艺生产线等外，不得指定供应单位。
清单义务适用
-/
def check_8ef5f872e704_16 : Rule := ⟨.duty, "勘察设计文件必须符合下列基本要求：", ["符合有关法律、法规和技术标准、规范、规程以及合同规定", "勘察文件内容应准确、可靠、合理", "设计文件必须以勘察文件为依据，满足相应设计阶段的技术要求，施工图纸完整配套，标注清楚，说明完整", "设计文件选用的建筑材料、设备、构配件应注明其规格、型号、性能、色彩等技术指标和质量要求，除有特殊要求的建筑材料、专用设备、工艺生产线等外，不得指定供应单位"]⟩
theorem rule_8ef5f872e704_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_8ef5f872e704_16.items[k]? = some s) (a : eligible e s) :
    review check_8ef5f872e704_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8ef5f872e704_16 e k s h a
example : tests check_8ef5f872e704_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十四条（节选）　义务兵服现役期间，享受下列优待：（一）入伍前是农业户口的，原承包的土地、山林等经营权应当予以保留，原所在集体所有土地被征收或者房屋被拆迁的，应当按照村民待遇予以补偿安置；（二）入伍前是机关、团体、企业事业单位及其他组织职工的，其家属继续享受该单位职工家属的有关福利待遇；（三）入伍前是全日制高等学校学生的，原就读学校应当保留其学籍；（四）原租赁公房的使用权应当予以保留；（五）城镇义务兵服现役期限视同社会保险缴费年限。
清单权利适用
-/
def check_639556777e20_34 : Rule := ⟨.right, "义务兵服现役期间，享受下列优待：", ["入伍前是农业户口的，原承包的土地、山林等经营权应当予以保留，原所在集体所有土地被征收或者房屋被拆迁的，应当按照村民待遇予以补偿安置", "入伍前是机关、团体、企业事业单位及其他组织职工的，其家属继续享受该单位职工家属的有关福利待遇", "入伍前是全日制高等学校学生的，原就读学校应当保留其学籍", "原租赁公房的使用权应当予以保留", "城镇义务兵服现役期限视同社会保险缴费年限"]⟩
theorem rule_639556777e20_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_639556777e20_34.items[k]? = some s) (a : eligible e s) :
    review check_639556777e20_34 e (k+1) = resolve .right (e.acted s) :=
  applicable check_639556777e20_34 e k s h a
example : tests check_639556777e20_34 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第十三条（节选）　责任督学对责任区内的学校实施经常性督导，行使以下职权：（一）对学籍管理、招生、收费等依法依规办学情况进行监督；（二）对学校管理和教育教学进行指导；（三）接受相关举报和投诉；（四）向教育督导机构报告情况，提出建议；（五）对责任学校评优评先提出建议。
清单职权适用
-/
def check_2c00c8acf75e_13 : Rule := ⟨.power, "责任督学对责任区内的学校实施经常性督导，行使以下职权：", ["对学籍管理、招生、收费等依法依规办学情况进行监督", "对学校管理和教育教学进行指导", "接受相关举报和投诉", "向教育督导机构报告情况，提出建议", "对责任学校评优评先提出建议"]⟩
theorem rule_2c00c8acf75e_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_2c00c8acf75e_13.items[k]? = some s) (a : eligible e s) :
    review check_2c00c8acf75e_13 e (k+1) = resolve .power (e.acted s) :=
  applicable check_2c00c8acf75e_13 e k s h a
example : tests check_2c00c8acf75e_13 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十二条（节选）　社员应当承担下列义务：（一）遵守本社章程；（二）执行本社各项决议；（三）维护本社的合法权益；（四）法律、法规、规章和章程规定的其他义务。
清单义务适用
-/
def check_edb23f184acc_22 : Rule := ⟨.duty, "社员应当承担下列义务：", ["遵守本社章程", "执行本社各项决议", "维护本社的合法权益", "法律、法规、规章和章程规定的其他义务"]⟩
theorem rule_edb23f184acc_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_edb23f184acc_22.items[k]? = some s) (a : eligible e s) :
    review check_edb23f184acc_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_edb23f184acc_22 e k s h a
example : tests check_edb23f184acc_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十七条（节选）　社员大会行使下列职权：（一）通过、修改章程；（二）讨论决定章程未明确的社员资格条件及保留、丧失社员资格的有关事项；（三）选举、罢免社管会成员和社监会成员；（四）听取、审查社管会和社监会工作报告；（五）讨论决定经济发展规划、生产经营计划、基本建设投资计划、年度财务预决算和各业承包方案；（六）讨论决定集体资产处置方案；（七）监督财务管理工作；（八）讨论审议本社的分立、合并、终止事项；（九）讨论决定其他有关事项。
清单职权适用
-/
def check_edb23f184acc_27 : Rule := ⟨.power, "社员大会行使下列职权：", ["通过、修改章程", "讨论决定章程未明确的社员资格条件及保留、丧失社员资格的有关事项", "选举、罢免社管会成员和社监会成员", "听取、审查社管会和社监会工作报告", "讨论决定经济发展规划、生产经营计划、基本建设投资计划、年度财务预决算和各业承包方案", "讨论决定集体资产处置方案", "监督财务管理工作", "讨论审议本社的分立、合并、终止事项", "讨论决定其他有关事项"]⟩
theorem rule_edb23f184acc_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_edb23f184acc_27.items[k]? = some s) (a : eligible e s) :
    review check_edb23f184acc_27 e (k+1) = resolve .power (e.acted s) :=
  applicable check_edb23f184acc_27 e k s h a
example : tests check_edb23f184acc_27 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第二十八条（节选）　社管会行使下列职权：（一）召集、主持社员（代表）大会；（二）拟订本社经济发展规划、生产经营计划和集体资产经营管理方案；（三）组织重大投资项目可行性论证并提出投资决策方案；（四）拟订本社财务管理制度、财务预决算方案、收益分配方案和资产经营责任考核方案；（五）执行社员（代表）大会通过的决议；（六）负责日常社务管理工作。
清单职权适用
-/
def check_edb23f184acc_28 : Rule := ⟨.power, "社管会行使下列职权：", ["召集、主持社员（代表）大会", "拟订本社经济发展规划、生产经营计划和集体资产经营管理方案", "组织重大投资项目可行性论证并提出投资决策方案", "拟订本社财务管理制度、财务预决算方案、收益分配方案和资产经营责任考核方案", "执行社员（代表）大会通过的决议", "负责日常社务管理工作"]⟩
theorem rule_edb23f184acc_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_edb23f184acc_28.items[k]? = some s) (a : eligible e s) :
    review check_edb23f184acc_28 e (k+1) = resolve .power (e.acted s) :=
  applicable check_edb23f184acc_28 e k s h a
example : tests check_edb23f184acc_28 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第八条（节选）　县级以上人民政府应当履行下列水上交通安全领导责任和管理职责：（一）确定内河非通航水域水上活动安全监督管理的部门或者机构；（二）制定水上交通安全突发事件应急预案，建立健全水上交通安全预防、预警和应急救援等工作机制；（三）制定内河农（林）自用船舶的船身长度限制、编号造册、乘载人数限额等相关管理制度；（四）法律、法规、规章和上级人民政府规定的其他水上交通安全管理职责。
清单义务适用
-/
def check_b99909327e05_8 : Rule := ⟨.duty, "县级以上人民政府应当履行下列水上交通安全领导责任和管理职责：", ["确定内河非通航水域水上活动安全监督管理的部门或者机构", "制定水上交通安全突发事件应急预案，建立健全水上交通安全预防、预警和应急救援等工作机制", "制定内河农（林）自用船舶的船身长度限制、编号造册、乘载人数限额等相关管理制度", "法律、法规、规章和上级人民政府规定的其他水上交通安全管理职责"]⟩
theorem rule_b99909327e05_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_b99909327e05_8.items[k]? = some s) (a : eligible e s) :
    review check_b99909327e05_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b99909327e05_8 e k s h a
example : tests check_b99909327e05_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第十条（节选）　海事管理机构、交通运输主管部门应当履行下列水上交通安全监督管理职责：（一）建立健全水上交通安全监督检查制度，依法对水上交通安全实施监督检查，查处水上交通安全违法行为；（二）根据水上交通安全突发事件应急预案，制定水上交通安全突发事件部门应急预案，并定期组织演练；（三）法律、法规、规章和本级人民政府规定的其他水上交通安全监督管理职责。
清单义务适用
-/
def check_b99909327e05_10 : Rule := ⟨.duty, "海事管理机构、交通运输主管部门应当履行下列水上交通安全监督管理职责：", ["建立健全水上交通安全监督检查制度，依法对水上交通安全实施监督检查，查处水上交通安全违法行为", "根据水上交通安全突发事件应急预案，制定水上交通安全突发事件部门应急预案，并定期组织演练", "法律、法规、规章和本级人民政府规定的其他水上交通安全监督管理职责"]⟩
theorem rule_b99909327e05_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_b99909327e05_10.items[k]? = some s) (a : eligible e s) :
    review check_b99909327e05_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b99909327e05_10 e k s h a
example : tests check_b99909327e05_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十六条（节选）　《浙江省居住证》持有人在居住地按照规定享受下列便利：（一）办理出入境证件；（二）换领、补领居民身份证；（三）机动车登记；（四）申领机动车驾驶证；（五）报名参加职业资格考试、申请授予职业资格；（六）办理生育服务登记和其他计划生育证明材料；（七）国家和省人民政府规定的其他便利。
清单权利适用
-/
def check_cd41d87a21bb_26 : Rule := ⟨.right, "《浙江省居住证》持有人在居住地按照规定享受下列便利：", ["办理出入境证件", "换领、补领居民身份证", "机动车登记", "申领机动车驾驶证", "报名参加职业资格考试、申请授予职业资格", "办理生育服务登记和其他计划生育证明材料", "国家和省人民政府规定的其他便利"]⟩
theorem rule_cd41d87a21bb_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_cd41d87a21bb_26.items[k]? = some s) (a : eligible e s) :
    review check_cd41d87a21bb_26 e (k+1) = resolve .right (e.acted s) :=
  applicable check_cd41d87a21bb_26 e k s h a
example : tests check_cd41d87a21bb_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第二十六条（节选）　开展知识产权行政执法活动，可以采取下列措施：（一）询问当事人或者有关人员，要求其说明有关情况或者提供与被调查行为有关的资料；（二）查阅、复制当事人与涉嫌知识产权违法行为有关的经营记录、票据、财务账册、合同等资料；（三）收集、调取、复制与涉嫌知识产权违法行为有关的电子数据；（四）采用拍照、摄像、测量等方式对涉嫌知识产权违法行为的场所实施现场检查和勘查；（五）证据可能毁损、灭失或者以后难以取得的，依法先行登记保存；（六）对有证据证明是侵犯、假冒他人知识产权的物品，依法查封或者扣押；（七）要求涉嫌侵犯制造方法专利权的当事人进行现场演示；（八）法律、法规规定的其他措施。
清单许可适用
-/
def check_d649c9985651_26 : Rule := ⟨.option, "开展知识产权行政执法活动，可以采取下列措施：", ["询问当事人或者有关人员，要求其说明有关情况或者提供与被调查行为有关的资料", "查阅、复制当事人与涉嫌知识产权违法行为有关的经营记录、票据、财务账册、合同等资料", "收集、调取、复制与涉嫌知识产权违法行为有关的电子数据", "采用拍照、摄像、测量等方式对涉嫌知识产权违法行为的场所实施现场检查和勘查", "证据可能毁损、灭失或者以后难以取得的，依法先行登记保存", "对有证据证明是侵犯、假冒他人知识产权的物品，依法查封或者扣押", "要求涉嫌侵犯制造方法专利权的当事人进行现场演示", "法律、法规规定的其他措施"]⟩
theorem rule_d649c9985651_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_d649c9985651_26.items[k]? = some s) (a : eligible e s) :
    review check_d649c9985651_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d649c9985651_26 e k s h a
example : tests check_d649c9985651_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十二条（节选）　红色资源保护责任人履行下列责任：（一）开展保养、维护和修缮、修复；（二）采取日常巡查、防火、防盗、防损坏等安全措施；（三）制止污损、侵占、破坏红色资源的行为；（四）发现重大险情或者隐患，立即向红色资源保护传承有关部门或者乡镇人民政府、街道办事处报告；（五）配合红色资源保护传承有关部门进行监督检查、维修、宣传；（六）法律、法规规定的其他职责。
清单职责适用
-/
def check_a0a93f3d2fce_22 : Rule := ⟨.responsibility, "红色资源保护责任人履行下列责任：", ["开展保养、维护和修缮、修复", "采取日常巡查、防火、防盗、防损坏等安全措施", "制止污损、侵占、破坏红色资源的行为", "发现重大险情或者隐患，立即向红色资源保护传承有关部门或者乡镇人民政府、街道办事处报告", "配合红色资源保护传承有关部门进行监督检查、维修、宣传", "法律、法规规定的其他职责"]⟩
theorem rule_a0a93f3d2fce_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0a93f3d2fce_22.items[k]? = some s) (a : eligible e s) :
    review check_a0a93f3d2fce_22 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_a0a93f3d2fce_22 e k s h a
example : tests check_a0a93f3d2fce_22 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十二条（节选）　设区的市、县（市、区）综合行政执法指导机构负责下列工作：（一）协调制定行政执法年度工作计划，督促落实年度重点行政执法事项；（二）向本级人民政府提出协调解决行政执法职责争议的建议；（三）建立行政执法协调衔接机制，完善信息共享、违法线索互通、案件移送、业务指导、技术支持等工作制度；（四）协调开展联合执法行动，必要时可以统一调配行政执法力量；（五）支持和指导乡镇人民政府、街道办事处开展行政执法工作；（六）组织跨部门、跨区域、跨层级行政执法工作业务交流；（七）促进行政执法工作与立法、司法、普法等工作衔接配合；（八）研究分析行政执法动态，提出加强行政执法工作的建议；（九）本级人民政府交办的其他工作。
清单职责适用
-/
def check_b411474446e1_12 : Rule := ⟨.responsibility, "设区的市、县（市、区）综合行政执法指导机构负责下列工作：", ["协调制定行政执法年度工作计划，督促落实年度重点行政执法事项", "向本级人民政府提出协调解决行政执法职责争议的建议", "建立行政执法协调衔接机制，完善信息共享、违法线索互通、案件移送、业务指导、技术支持等工作制度", "协调开展联合执法行动，必要时可以统一调配行政执法力量", "支持和指导乡镇人民政府、街道办事处开展行政执法工作", "组织跨部门、跨区域、跨层级行政执法工作业务交流", "促进行政执法工作与立法、司法、普法等工作衔接配合", "研究分析行政执法动态，提出加强行政执法工作的建议", "本级人民政府交办的其他工作"]⟩
theorem rule_b411474446e1_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_b411474446e1_12.items[k]? = some s) (a : eligible e s) :
    review check_b411474446e1_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_b411474446e1_12 e k s h a
example : tests check_b411474446e1_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第七条（节选）　省水行政主管部门负责钱塘江河道的统一管理，其所属的钱塘江管理机构承担下列职责：（一）省直管江堤、海塘的建设、维护和管理；（二）富春江水电站大坝以下干流和浦阳江临浦高田陈以下支流河道管理范围内涉河涉堤建设项目的工程建设方案审查的具体工作；（三）流域规划实施监督管理、河道水行政执法监督指导的具体工作；（四）流域防洪调度基础工作；（五）河口治理基础工作。
清单职责适用
-/
def check_8361e885f9b8_7 : Rule := ⟨.responsibility, "省水行政主管部门负责钱塘江河道的统一管理，其所属的钱塘江管理机构承担下列职责：", ["省直管江堤、海塘的建设、维护和管理", "富春江水电站大坝以下干流和浦阳江临浦高田陈以下支流河道管理范围内涉河涉堤建设项目的工程建设方案审查的具体工作", "流域规划实施监督管理、河道水行政执法监督指导的具体工作", "流域防洪调度基础工作", "河口治理基础工作"]⟩
theorem rule_8361e885f9b8_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_8361e885f9b8_7.items[k]? = some s) (a : eligible e s) :
    review check_8361e885f9b8_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_8361e885f9b8_7 e k s h a
example : tests check_8361e885f9b8_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十二条（节选）　集体协商双方签订女职工权益保护专项集体合同的，应当包括以下内容：（一）女职工禁忌从事的劳动；（二）女职工的教育和培训；（三）女职工的经期、孕期、产期、哺乳期的劳动保护；（四）女职工定期健康检查和妇科病普查；（五）女职工计划生育方面的待遇；（六）双方约定的其他事项。
清单义务适用
-/
def check_b368bf21137f_22 : Rule := ⟨.duty, "集体协商双方签订女职工权益保护专项集体合同的，应当包括以下内容：", ["女职工禁忌从事的劳动", "女职工的教育和培训", "女职工的经期、孕期、产期、哺乳期的劳动保护", "女职工定期健康检查和妇科病普查", "女职工计划生育方面的待遇", "双方约定的其他事项"]⟩
theorem rule_b368bf21137f_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_b368bf21137f_22.items[k]? = some s) (a : eligible e s) :
    review check_b368bf21137f_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b368bf21137f_22 e k s h a
example : tests check_b368bf21137f_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十五条（节选）　对非物质文化遗产实施抢救性保护，可以依法采取下列措施：（一）采用文字、录音、录像等方式进行真实、完整记录、整理；（二）征集、收购相关资料、实物，保存、保护相关建筑物、场所等；（三）其他可以依法实施的抢救措施。
清单许可适用
-/
def check_27d97e437ab1_25 : Rule := ⟨.option, "对非物质文化遗产实施抢救性保护，可以依法采取下列措施：", ["采用文字、录音、录像等方式进行真实、完整记录、整理", "征集、收购相关资料、实物，保存、保护相关建筑物、场所等", "其他可以依法实施的抢救措施"]⟩
theorem rule_27d97e437ab1_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_27d97e437ab1_25.items[k]? = some s) (a : eligible e s) :
    review check_27d97e437ab1_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_27d97e437ab1_25 e k s h a
example : tests check_27d97e437ab1_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三十条（节选）　对预算调整方案应当重点审查下列内容：（一）预算调整是否符合预算法的规定；（二）预算调整是否符合经济社会发展实际，调整的理由和依据是否充分；（三）预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源；（四）预算调整提出增加举借债务的，是否有切实可行的偿还计划和稳定的偿还资金来源；（五）应当重点审查的其他内容。
清单义务适用
-/
def check_010f64d20836_30 : Rule := ⟨.duty, "对预算调整方案应当重点审查下列内容：", ["预算调整是否符合预算法的规定", "预算调整是否符合经济社会发展实际，调整的理由和依据是否充分", "预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源", "预算调整提出增加举借债务的，是否有切实可行的偿还计划和稳定的偿还资金来源", "应当重点审查的其他内容"]⟩
theorem rule_010f64d20836_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_010f64d20836_30.items[k]? = some s) (a : eligible e s) :
    review check_010f64d20836_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_010f64d20836_30 e k s h a
example : tests check_010f64d20836_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
