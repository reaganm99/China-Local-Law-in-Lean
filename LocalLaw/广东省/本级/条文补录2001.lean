import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第六条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划；（四）审查和批准本行政区域内的财政预算和预算执行情况的报告；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审查乡镇人民政府的工作报告；（九）撤销乡镇人民政府的不适当的决定和命令；（十）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十一）保护各种经济组织的合法权益；（十二）保障少数民族的权利；（十三）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_771f7932214d_6 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划", "审查和批准本行政区域内的财政预算和预算执行情况的报告", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审查乡镇人民政府的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "保障少数民族的权利", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_771f7932214d_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_771f7932214d_6.items[k]? = some s) (a : eligible e s) :
    review check_771f7932214d_6 e (k+1) = resolve .power (e.acted s) :=
  applicable check_771f7932214d_6 e k s h a
example : tests check_771f7932214d_6 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十四条（节选）　协商代表履行以下职责：（一）参加集体协商相关活动，提出协商意见；（二）收集、掌握和提供集体协商有关的情况和资料；（三）听取和收集本方人员意见，接受本方人员对集体协商有关问题的询问，向本方人员及时通报或者反馈协商情况；（四）代表本方参加集体协商争议的处理；（五）法律、法规规定的其他职责。
清单职责适用
-/
def check_bc12a371715c_14 : Rule := ⟨.responsibility, "协商代表履行以下职责：", ["参加集体协商相关活动，提出协商意见", "收集、掌握和提供集体协商有关的情况和资料", "听取和收集本方人员意见，接受本方人员对集体协商有关问题的询问，向本方人员及时通报或者反馈协商情况", "代表本方参加集体协商争议的处理", "法律、法规规定的其他职责"]⟩
theorem rule_bc12a371715c_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc12a371715c_14.items[k]? = some s) (a : eligible e s) :
    review check_bc12a371715c_14 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_bc12a371715c_14 e k s h a
example : tests check_bc12a371715c_14 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第七条（节选）　企业应当公开下列事项：（一）企业发展规划，投资、生产经营重大决策方案；（二）企业改革、改制方案，兼并、破产方案，重大技术改造方案，职工裁员、分流、安置方案；（三）年度生产经营目标及其完成情况，财务预决算、贷款、担保、大额资金使用情况，工程建设项目的招标投标、大宗物资采购供应、产品销售和盈亏情况，承包租赁合同执行情况；（四）企业内部经济责任制落实情况，重要制度的制定情况；（五）劳动法律法规的执行情况，集体合同、劳动合同的签订和履行情况；（六）职工提薪、晋级、工资奖金分配、奖励与福利情况，职工养老、医疗、工伤、失业、生育等社会保障基金缴纳情况；（七）职工招聘，技术职称的评聘情况，评选先进的条件、步骤、数量和结果；（八）企业公积金、公益金使用方案，职工培训计划，安全生产、劳动保护、职业病防治、计划生育情况；（九）企业民主评议领导人员情况，中层领导人员、重要岗位人员的选聘和任用情况；（十）企业领导人员廉洁自律规定执行情况，领导人员工资（年薪）、奖金、兼职、补贴、住房、用车、通讯工具使用情况，出国出境人员费用支出情况；（十一）企业业务招待费使用情况；（十二）职工大会或者职工代表大会决定公开的其他事项。
清单义务适用
-/
def check_49e727816ee5_7 : Rule := ⟨.duty, "企业应当公开下列事项：", ["企业发展规划，投资、生产经营重大决策方案", "企业改革、改制方案，兼并、破产方案，重大技术改造方案，职工裁员、分流、安置方案", "年度生产经营目标及其完成情况，财务预决算、贷款、担保、大额资金使用情况，工程建设项目的招标投标、大宗物资采购供应、产品销售和盈亏情况，承包租赁合同执行情况", "企业内部经济责任制落实情况，重要制度的制定情况", "劳动法律法规的执行情况，集体合同、劳动合同的签订和履行情况", "职工提薪、晋级、工资奖金分配、奖励与福利情况，职工养老、医疗、工伤、失业、生育等社会保障基金缴纳情况", "职工招聘，技术职称的评聘情况，评选先进的条件、步骤、数量和结果", "企业公积金、公益金使用方案，职工培训计划，安全生产、劳动保护、职业病防治、计划生育情况", "企业民主评议领导人员情况，中层领导人员、重要岗位人员的选聘和任用情况", "企业领导人员廉洁自律规定执行情况，领导人员工资（年薪）、奖金、兼职、补贴、住房、用车、通讯工具使用情况，出国出境人员费用支出情况", "企业业务招待费使用情况", "职工大会或者职工代表大会决定公开的其他事项"]⟩
theorem rule_49e727816ee5_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_49e727816ee5_7.items[k]? = some s) (a : eligible e s) :
    review check_49e727816ee5_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_49e727816ee5_7 e k s h a
example : tests check_49e727816ee5_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第七条（节选）　申请调处土地权属纠纷必须符合以下条件：（一）申请人与土地权属纠纷有直接利害关系的；（二）有明确的请求调处对象、具体的调处请求和事实根据；（三）符合人民政府调处的范围。
清单义务适用
-/
def check_b7e614c390f1_7 : Rule := ⟨.duty, "申请调处土地权属纠纷必须符合以下条件：", ["申请人与土地权属纠纷有直接利害关系的", "有明确的请求调处对象、具体的调处请求和事实根据", "符合人民政府调处的范围"]⟩
theorem rule_b7e614c390f1_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_b7e614c390f1_7.items[k]? = some s) (a : eligible e s) :
    review check_b7e614c390f1_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b7e614c390f1_7 e k s h a
example : tests check_b7e614c390f1_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第五条（节选）　县级以上人民政府地方志工作机构主管本行政区域的地方志工作，履行以下职责：（一）组织、指导、检查和督促地方志工作；（二）拟订地方志工作规划和编纂方案；（三）组织编纂志书、年鉴、地方史和其他相关地方志文献；（四）征集、整理、保存志书、年鉴、地方史及其他相关地方志文献和资料，组织开展资料年报工作，组织整理旧志；（五）组织开展地情调查研究和资源开发利用，开展地方志信息化建设，为社会提供服务；（六）组织开展地方志业务培训、理论研究、宣传教育和对外交流；（七）法律、法规规定的其他职责。
清单职责适用
-/
def check_86e00acbdc40_5 : Rule := ⟨.responsibility, "县级以上人民政府地方志工作机构主管本行政区域的地方志工作，履行以下职责：", ["组织、指导、检查和督促地方志工作", "拟订地方志工作规划和编纂方案", "组织编纂志书、年鉴、地方史和其他相关地方志文献", "征集、整理、保存志书、年鉴、地方史及其他相关地方志文献和资料，组织开展资料年报工作，组织整理旧志", "组织开展地情调查研究和资源开发利用，开展地方志信息化建设，为社会提供服务", "组织开展地方志业务培训、理论研究、宣传教育和对外交流", "法律、法规规定的其他职责"]⟩
theorem rule_86e00acbdc40_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_86e00acbdc40_5.items[k]? = some s) (a : eligible e s) :
    review check_86e00acbdc40_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_86e00acbdc40_5 e k s h a
example : tests check_86e00acbdc40_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十五条（节选）　生活垃圾分类投放管理责任人应当履行下列管理责任：（一）建立生活垃圾分类日常管理制度；（二）开展生活垃圾分类知识宣传，指导、监督、检查生活垃圾分类行为；（三）根据生活垃圾产生量，按照就近便利原则和分类标准、分类标志设置生活垃圾分类收集点和收集容器，并保持生活垃圾分类收集容器正常使用和周边清洁；（四）合理确定生活垃圾的投放时间、地点，并组织责任区域内的分类收集工作；（五）劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为；（六）将生活垃圾交由符合规定的单位收集、运输、处理。
清单义务适用
-/
def check_f58a6e422c0b_25 : Rule := ⟨.duty, "生活垃圾分类投放管理责任人应当履行下列管理责任：", ["建立生活垃圾分类日常管理制度", "开展生活垃圾分类知识宣传，指导、监督、检查生活垃圾分类行为", "根据生活垃圾产生量，按照就近便利原则和分类标准、分类标志设置生活垃圾分类收集点和收集容器，并保持生活垃圾分类收集容器正常使用和周边清洁", "合理确定生活垃圾的投放时间、地点，并组织责任区域内的分类收集工作", "劝阻不按照分类规定投放生活垃圾，或者混合收集、运输已分类的生活垃圾的行为", "将生活垃圾交由符合规定的单位收集、运输、处理"]⟩
theorem rule_f58a6e422c0b_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_f58a6e422c0b_25.items[k]? = some s) (a : eligible e s) :
    review check_f58a6e422c0b_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f58a6e422c0b_25 e k s h a
example : tests check_f58a6e422c0b_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十一条（节选）　任课教师在教学活动开始前和教学活动进行过程中应当履行以下职责：（一）体育、实验以及各种实践课程上课前应当检查场地、器材、用具、材料的安全性并做好记录，存在安全隐患的应当立即停用；（二）对特异体质或者患有疾病等原因不适宜参加特定教育教学活动的学生以及生理期的女学生给予必要照顾；（三）发现学生有身体或者心理异常情况的，及时采取有效救护措施并告知其监护人或者其他近亲属。
清单义务适用
-/
def check_1f6be3fb7d81_21 : Rule := ⟨.duty, "任课教师在教学活动开始前和教学活动进行过程中应当履行以下职责：", ["体育、实验以及各种实践课程上课前应当检查场地、器材、用具、材料的安全性并做好记录，存在安全隐患的应当立即停用", "对特异体质或者患有疾病等原因不适宜参加特定教育教学活动的学生以及生理期的女学生给予必要照顾", "发现学生有身体或者心理异常情况的，及时采取有效救护措施并告知其监护人或者其他近亲属"]⟩
theorem rule_1f6be3fb7d81_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f6be3fb7d81_21.items[k]? = some s) (a : eligible e s) :
    review check_1f6be3fb7d81_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1f6be3fb7d81_21 e k s h a
example : tests check_1f6be3fb7d81_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十一条（节选）　生产经营单位的主要负责人应当履行下列安全生产职责：（一）组织制定本条例第十条规定的安全生产制度并督促实施；（二）每半年至少组织一次安全生产全面检查，研究分析安全生产存在问题，并督促事故防范、隐患排查和整改措施的落实；（三）每年至少组织和参与一次事故应急救援演练；（四）发生事故时迅速组织抢险救援，并及时向安全生产监督管理等有关部门报告事故情况，做好善后处理工作，配合调查处理；（五）每年向职工大会或者职工代表大会、股东会或者股东大会报告安全生产情况，接受工会、从业人员、股东对安全生产工作的监督；（六）法律、法规规定的其他安全生产职责。
清单义务适用
-/
def check_030df7071791_11 : Rule := ⟨.duty, "生产经营单位的主要负责人应当履行下列安全生产职责：", ["组织制定本条例第十条规定的安全生产制度并督促实施", "每半年至少组织一次安全生产全面检查，研究分析安全生产存在问题，并督促事故防范、隐患排查和整改措施的落实", "每年至少组织和参与一次事故应急救援演练", "发生事故时迅速组织抢险救援，并及时向安全生产监督管理等有关部门报告事故情况，做好善后处理工作，配合调查处理", "每年向职工大会或者职工代表大会、股东会或者股东大会报告安全生产情况，接受工会、从业人员、股东对安全生产工作的监督", "法律、法规规定的其他安全生产职责"]⟩
theorem rule_030df7071791_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_030df7071791_11.items[k]? = some s) (a : eligible e s) :
    review check_030df7071791_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_030df7071791_11 e k s h a
example : tests check_030df7071791_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第十六条（节选）　宗教院校应当履行以下职责：（一）贯彻执行国家的宗教政策，坚持正确的办学方向；（二）教育培养在校学生；（三）教育培训宗教教职人员、宗教团体和宗教活动场所工作人员以及信教公民；（四）研究宗教文化；（五）法律、法规、规章规定的其他职责。
清单义务适用
-/
def check_64a6d65d61f0_16 : Rule := ⟨.duty, "宗教院校应当履行以下职责：", ["贯彻执行国家的宗教政策，坚持正确的办学方向", "教育培养在校学生", "教育培训宗教教职人员、宗教团体和宗教活动场所工作人员以及信教公民", "研究宗教文化", "法律、法规、规章规定的其他职责"]⟩
theorem rule_64a6d65d61f0_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_64a6d65d61f0_16.items[k]? = some s) (a : eligible e s) :
    review check_64a6d65d61f0_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_64a6d65d61f0_16 e k s h a
example : tests check_64a6d65d61f0_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第六条（节选）　台湾同胞投资者按照国家和本省的产业政策及规定可在本省举办合资经营企业、合作经营企业和全部资本由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业），也可以采取下列投资形式：（一）来料加工、来样加工、来件装配、进料加工和补偿贸易；（二）按有关规定购买公司、企业的股票、债券；（三）承包或者租赁省内企业；（四）参股、收购本省的公司、企业；（五）购置房产；（六）土地开发经营；（七）成立股份有限公司；（八）国家和本省允许的其他投资形式。
清单许可适用
-/
def check_96c1fcec6903_6 : Rule := ⟨.option, "台湾同胞投资者按照国家和本省的产业政策及规定可在本省举办合资经营企业、合作经营企业和全部资本由台湾同胞投资者投资的企业（以下统称台湾同胞投资企业），也可以采取下列投资形式：", ["来料加工、来样加工、来件装配、进料加工和补偿贸易", "按有关规定购买公司、企业的股票、债券", "承包或者租赁省内企业", "参股、收购本省的公司、企业", "购置房产", "土地开发经营", "成立股份有限公司", "国家和本省允许的其他投资形式"]⟩
theorem rule_96c1fcec6903_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_96c1fcec6903_6.items[k]? = some s) (a : eligible e s) :
    review check_96c1fcec6903_6 e (k+1) = resolve .option (e.acted s) :=
  applicable check_96c1fcec6903_6 e k s h a
example : tests check_96c1fcec6903_6 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第九条（节选）　房地产评估机构章程应当载明下列主要事项：（一）机构名称、住所、宗旨、经济性质；（二）注册资金及其来源；（三）经营范围和经营方式；（四）法定代表人产生的程序和职权范围；（五）财政管理制度和利润分配形式；（六）有关的法律责任和其他事项。
清单义务适用
-/
def check_975a2db0da3d_9 : Rule := ⟨.duty, "房地产评估机构章程应当载明下列主要事项：", ["机构名称、住所、宗旨、经济性质", "注册资金及其来源", "经营范围和经营方式", "法定代表人产生的程序和职权范围", "财政管理制度和利润分配形式", "有关的法律责任和其他事项"]⟩
theorem rule_975a2db0da3d_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_975a2db0da3d_9.items[k]? = some s) (a : eligible e s) :
    review check_975a2db0da3d_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_975a2db0da3d_9 e k s h a
example : tests check_975a2db0da3d_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十条（节选）　委托合同应当载明下列主要内容：（一）委托人姓名、职业、住址或者法人单位名称、住所、法定代表人姓名；（二）被委托人名称、住所、法定代表人姓名和承办评估专业人员姓名；（三）评估标的物名称、地点、面积、座落、建筑结构、用途、使用情况；（四）评估目的、项目、要求和完成日期；（五）评估费用；（六）评估纠纷处理和评估责任；（七）当事人认为需要载明的其他内容。
清单义务适用
-/
def check_975a2db0da3d_10 : Rule := ⟨.duty, "委托合同应当载明下列主要内容：", ["委托人姓名、职业、住址或者法人单位名称、住所、法定代表人姓名", "被委托人名称、住所、法定代表人姓名和承办评估专业人员姓名", "评估标的物名称、地点、面积、座落、建筑结构、用途、使用情况", "评估目的、项目、要求和完成日期", "评估费用", "评估纠纷处理和评估责任", "当事人认为需要载明的其他内容"]⟩
theorem rule_975a2db0da3d_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_975a2db0da3d_10.items[k]? = some s) (a : eligible e s) :
    review check_975a2db0da3d_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_975a2db0da3d_10 e k s h a
example : tests check_975a2db0da3d_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第八条（节选）　换届选举工作指导小组具体负责下列工作：（一）宣传和执行关于村民委员会换届选举的法律、法规和政策；（二）部署和监督村民委员会换届选举工作，引导村民依法进行换届选举；（三）制定换届选举工作方案，指导和督促村民选举委员会制定换届选举工作实施方案；（四）监督、指导选票的印制、保管工作；（五）指导帮助村民选举委员会对村民委员会成员候选人资格和所得票数符合当选要求者的资格进行审查；（六）培训换届选举工作人员；（七）统筹协调有关部门依法受理和处理与村民委员会换届选举有关的投诉、举报等问题，做好有关换届选举的信访工作；（八）督促、指导和协助村民委员会完成工作移交；（九）统计汇总本行政区域村民委员会换届选举工作情况，指导建立健全选举工作档案；（十）依法承办村民委员会换届选举指导工作中的其他事项。
清单职责适用
-/
def check_d7af62f10d57_8 : Rule := ⟨.responsibility, "换届选举工作指导小组具体负责下列工作：", ["宣传和执行关于村民委员会换届选举的法律、法规和政策", "部署和监督村民委员会换届选举工作，引导村民依法进行换届选举", "制定换届选举工作方案，指导和督促村民选举委员会制定换届选举工作实施方案", "监督、指导选票的印制、保管工作", "指导帮助村民选举委员会对村民委员会成员候选人资格和所得票数符合当选要求者的资格进行审查", "培训换届选举工作人员", "统筹协调有关部门依法受理和处理与村民委员会换届选举有关的投诉、举报等问题，做好有关换届选举的信访工作", "督促、指导和协助村民委员会完成工作移交", "统计汇总本行政区域村民委员会换届选举工作情况，指导建立健全选举工作档案", "依法承办村民委员会换届选举指导工作中的其他事项"]⟩
theorem rule_d7af62f10d57_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_d7af62f10d57_8.items[k]? = some s) (a : eligible e s) :
    review check_d7af62f10d57_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d7af62f10d57_8 e k s h a
example : tests check_d7af62f10d57_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十七条（节选）　档案保管条件恶劣或者其他原因可能导致档案不安全或者损毁的，档案保管单位应当改善保管条件，档案行政管理部门可以督促档案保管单位改善保管条件，必要时可以采取下列措施：（一）属于国家所有且属于档案馆收集范围的档案，可以交由有关档案馆提前接收进馆；（二）属于国家所有但不属于档案馆收集范围的档案，经协商同意可以交由综合档案馆代为保管；（三）不属于国家所有但涉及国家利益和安全的档案，可以交由综合档案馆收购或者征购。
清单许可适用
-/
def check_a0809deadbb0_27 : Rule := ⟨.option, "档案保管条件恶劣或者其他原因可能导致档案不安全或者损毁的，档案保管单位应当改善保管条件，档案行政管理部门可以督促档案保管单位改善保管条件，必要时可以采取下列措施：", ["属于国家所有且属于档案馆收集范围的档案，可以交由有关档案馆提前接收进馆", "属于国家所有但不属于档案馆收集范围的档案，经协商同意可以交由综合档案馆代为保管", "不属于国家所有但涉及国家利益和安全的档案，可以交由综合档案馆收购或者征购"]⟩
theorem rule_a0809deadbb0_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0809deadbb0_27.items[k]? = some s) (a : eligible e s) :
    review check_a0809deadbb0_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a0809deadbb0_27 e k s h a
example : tests check_a0809deadbb0_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第十二条（节选）　气瓶充装单位是气瓶登记、标识、保养、气瓶充装环节安全管理和瓶装气体安全使用指导的首负责任人，应当遵守以下规定：（一）按照规定在气瓶瓶体的显著位置涂敷充装单位的名称（字号或者商号）或者注册商标、应急救援电话和下次检验日期；（二）建立气瓶采购验收制度，采购气瓶时应当查验和记录销售方出具的气瓶制造许可证、出厂资料，保证所购买的气瓶符合安全技术规范和标准的要求，不得采购、存储无合法来源的气瓶，采购验收台账保存期限不得少于两年；（三）建立气体质量进货验收制度，逐批查验货源单位出具的气体质量证明书并进行必要的检测，不具备检验能力的应当委托有能力的单位进行，进货验收台账保存期限不得少于两年；（四）建立瓶装气体销售台账制度，逐批核实瓶装气体销售单位经营资质，确保充装活动有据可查，所充装销售的瓶装气体具有可追溯性，销售台账保存期限不得少于两年；（五）不得充装与气瓶允许充装介质不一致的气体，并对其充装的气体质量负责，不得掺杂、掺假、以次充好，危及气瓶安全；（六）负责充装环节气瓶的维护、保养，充装前后应当检查并逐只记录检查情况，检查记录保存期限不得少于两年；（七）在所充装的气瓶上粘贴或者以其他技术手段标示符合安全技术规范和标准规定的警示标签和充装标签；（八）负责对充装作业人员进行有关气体性质、气瓶的基础知识、潜在危险和应急处理措施等内容的培训；（九）制定气瓶充装事故风险防范措施、应急预案和救援措施，并定期演练。
清单义务适用
-/
def check_77abbe477540_12 : Rule := ⟨.duty, "气瓶充装单位是气瓶登记、标识、保养、气瓶充装环节安全管理和瓶装气体安全使用指导的首负责任人，应当遵守以下规定：", ["按照规定在气瓶瓶体的显著位置涂敷充装单位的名称（字号或者商号）或者注册商标、应急救援电话和下次检验日期", "建立气瓶采购验收制度，采购气瓶时应当查验和记录销售方出具的气瓶制造许可证、出厂资料，保证所购买的气瓶符合安全技术规范和标准的要求，不得采购、存储无合法来源的气瓶，采购验收台账保存期限不得少于两年", "建立气体质量进货验收制度，逐批查验货源单位出具的气体质量证明书并进行必要的检测，不具备检验能力的应当委托有能力的单位进行，进货验收台账保存期限不得少于两年", "建立瓶装气体销售台账制度，逐批核实瓶装气体销售单位经营资质，确保充装活动有据可查，所充装销售的瓶装气体具有可追溯性，销售台账保存期限不得少于两年", "不得充装与气瓶允许充装介质不一致的气体，并对其充装的气体质量负责，不得掺杂、掺假、以次充好，危及气瓶安全", "负责充装环节气瓶的维护、保养，充装前后应当检查并逐只记录检查情况，检查记录保存期限不得少于两年", "在所充装的气瓶上粘贴或者以其他技术手段标示符合安全技术规范和标准规定的警示标签和充装标签", "负责对充装作业人员进行有关气体性质、气瓶的基础知识、潜在危险和应急处理措施等内容的培训", "制定气瓶充装事故风险防范措施、应急预案和救援措施，并定期演练"]⟩
theorem rule_77abbe477540_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_77abbe477540_12.items[k]? = some s) (a : eligible e s) :
    review check_77abbe477540_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_77abbe477540_12 e k s h a
example : tests check_77abbe477540_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第十八条（节选）　在河道管理范围内，禁止下列活动：（一）建设房屋等妨碍行洪的建筑物、构筑物；（二）修建围堤、阻水渠道、阻水道路；（三）在行洪河道内种植阻碍行洪的林木和高杆作物；（四）设置拦河渔具；（五）弃置、堆放矿渣、石渣、煤灰、泥土、垃圾和其他阻碍行洪或者污染水体的物体；（六）从事影响河势稳定、危害河岸堤防安全和妨碍河道行洪的活动；（七）法律、法规规定的其他禁止行为。
清单禁止适用
-/
def check_0a4d2fb00dff_18 : Rule := ⟨.prohibition, "在河道管理范围内，禁止下列活动：", ["建设房屋等妨碍行洪的建筑物、构筑物", "修建围堤、阻水渠道、阻水道路", "在行洪河道内种植阻碍行洪的林木和高杆作物", "设置拦河渔具", "弃置、堆放矿渣、石渣、煤灰、泥土、垃圾和其他阻碍行洪或者污染水体的物体", "从事影响河势稳定、危害河岸堤防安全和妨碍河道行洪的活动", "法律、法规规定的其他禁止行为"]⟩
theorem rule_0a4d2fb00dff_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_0a4d2fb00dff_18.items[k]? = some s) (a : eligible e s) :
    review check_0a4d2fb00dff_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_0a4d2fb00dff_18 e k s h a
example : tests check_0a4d2fb00dff_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十七条（节选）　犯罪嫌疑人、被告人认罪认罚的，值班律师还应当提供以下法律帮助：（一）向犯罪嫌疑人、被告人释明认罪认罚的性质和法律规定；（二）对人民检察院指控罪名、量刑建议、诉讼程序适用等事项提出意见；（三）犯罪嫌疑人签署认罪认罚具结书时在场。
清单义务适用
-/
def check_722b769ff7dd_17 : Rule := ⟨.duty, "犯罪嫌疑人、被告人认罪认罚的，值班律师还应当提供以下法律帮助：", ["向犯罪嫌疑人、被告人释明认罪认罚的性质和法律规定", "对人民检察院指控罪名、量刑建议、诉讼程序适用等事项提出意见", "犯罪嫌疑人签署认罪认罚具结书时在场"]⟩
theorem rule_722b769ff7dd_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_722b769ff7dd_17.items[k]? = some s) (a : eligible e s) :
    review check_722b769ff7dd_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_722b769ff7dd_17 e k s h a
example : tests check_722b769ff7dd_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十五条（节选）　业主大会筹备组履行下列职责：（一）确定首次业主大会会议召开的时间、地点、形式和内容；（二）拟订管理规约草案和业主大会议事规则草案；（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；（四）确定业主委员会委员候选人产生办法及名单；（五）召开首次业主大会会议的其他准备工作。
清单职责适用
-/
def check_ed8512bba398_15 : Rule := ⟨.responsibility, "业主大会筹备组履行下列职责：", ["确定首次业主大会会议召开的时间、地点、形式和内容", "拟订管理规约草案和业主大会议事规则草案", "确认业主身份，确定业主在首次业主大会会议上的投票权数", "确定业主委员会委员候选人产生办法及名单", "召开首次业主大会会议的其他准备工作"]⟩
theorem rule_ed8512bba398_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ed8512bba398_15.items[k]? = some s) (a : eligible e s) :
    review check_ed8512bba398_15 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ed8512bba398_15 e k s h a
example : tests check_ed8512bba398_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第十二条（节选）　电梯制造单位应当保证电梯的质量、安全性能和能效指标符合法律法规以及安全技术规范和标准的要求，履行下列义务：（一）提供电梯设计文件、型式试验报告、产品质量合格证明、安装及维护保养说明、应急处置技术指导文件；（二）明确整机或者重要部件的使用年限，并在使用年限届满九十日前书面告知使用管理人；（三）建立电梯整机、重要零部件验收和溯源制度；（四）保证电梯零部件的供应，提供电梯安全运行和故障处理的技术指导，协助开展应急救援等专业技能培训；（五）对电梯安全运行情况定期进行跟踪调查，发现电梯存在严重事故隐患的，立即告知电梯使用管理人并提出处理意见；（六）对在保修期限内的保修事项，履行保修义务；（七）对因设计、制造原因造成电梯存在危及安全的同一性缺陷的，立即停止生产，依法实施召回，及时消除安全隐患。
清单义务适用
-/
def check_14da31b3fd67_12 : Rule := ⟨.duty, "电梯制造单位应当保证电梯的质量、安全性能和能效指标符合法律法规以及安全技术规范和标准的要求，履行下列义务：", ["提供电梯设计文件、型式试验报告、产品质量合格证明、安装及维护保养说明、应急处置技术指导文件", "明确整机或者重要部件的使用年限，并在使用年限届满九十日前书面告知使用管理人", "建立电梯整机、重要零部件验收和溯源制度", "保证电梯零部件的供应，提供电梯安全运行和故障处理的技术指导，协助开展应急救援等专业技能培训", "对电梯安全运行情况定期进行跟踪调查，发现电梯存在严重事故隐患的，立即告知电梯使用管理人并提出处理意见", "对在保修期限内的保修事项，履行保修义务", "对因设计、制造原因造成电梯存在危及安全的同一性缺陷的，立即停止生产，依法实施召回，及时消除安全隐患"]⟩
theorem rule_14da31b3fd67_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_14da31b3fd67_12.items[k]? = some s) (a : eligible e s) :
    review check_14da31b3fd67_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_14da31b3fd67_12 e k s h a
example : tests check_14da31b3fd67_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十六条（节选）　申请住房救助应当提交下列书面证明材料：（一）家庭成员及其户籍状况；（二）收入情况；（三）住房、存款和其他财产状况。
清单义务适用
-/
def check_8df9b92c80c1_46 : Rule := ⟨.duty, "申请住房救助应当提交下列书面证明材料：", ["家庭成员及其户籍状况", "收入情况", "住房、存款和其他财产状况"]⟩
theorem rule_8df9b92c80c1_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_8df9b92c80c1_46.items[k]? = some s) (a : eligible e s) :
    review check_8df9b92c80c1_46 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8df9b92c80c1_46 e k s h a
example : tests check_8df9b92c80c1_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第六条（节选）　县级以上社会科学界联合会应当开展本地区的社会科学普及工作，承担以下职责：（一）协助本级人民政府制定社会科学普及规划和计划，为本级人民政府的社会科学普及工作决策提供建议；（二）落实社会科学普及规划和计划，完成本级人民政府委托的社会科学普及工作；（三）依照法律、法规、章程，组织、协调社会科学普及活动；（四）指导社会科学类社会组织和社会科学普及基地开展普及工作；（五）社会科学普及的对外交流工作；（六）社会科学普及的其他工作。
清单义务适用
-/
def check_c2e25f8bfe74_6 : Rule := ⟨.duty, "县级以上社会科学界联合会应当开展本地区的社会科学普及工作，承担以下职责：", ["协助本级人民政府制定社会科学普及规划和计划，为本级人民政府的社会科学普及工作决策提供建议", "落实社会科学普及规划和计划，完成本级人民政府委托的社会科学普及工作", "依照法律、法规、章程，组织、协调社会科学普及活动", "指导社会科学类社会组织和社会科学普及基地开展普及工作", "社会科学普及的对外交流工作", "社会科学普及的其他工作"]⟩
theorem rule_c2e25f8bfe74_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2e25f8bfe74_6.items[k]? = some s) (a : eligible e s) :
    review check_c2e25f8bfe74_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c2e25f8bfe74_6 e k s h a
example : tests check_c2e25f8bfe74_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十七条（节选）　社会科学普及组织和社会科学普及工作者在开展社会科学普及活动中享有以下权利：（一）依法创办或者参加社会科学普及组织，自主开展多种形式的社会科学普及活动，依法兴办社会科学普及事业；（二）承担政府、企事业单位、社会组织和个人委托的社会科学普及项目，开展社会科学普及服务；（三）从事或者参与社会科学普及作品的创作、编辑、出版和理论研究；（四）依法获得国内外组织和个人为发展社会科学普及事业而提供的资助、捐赠；（五）从社会科学普及服务活动中获取合法收益和其他有关知识产权权益；（六）法律、法规规定的其他权利。
清单权利适用
-/
def check_c2e25f8bfe74_27 : Rule := ⟨.right, "社会科学普及组织和社会科学普及工作者在开展社会科学普及活动中享有以下权利：", ["依法创办或者参加社会科学普及组织，自主开展多种形式的社会科学普及活动，依法兴办社会科学普及事业", "承担政府、企事业单位、社会组织和个人委托的社会科学普及项目，开展社会科学普及服务", "从事或者参与社会科学普及作品的创作、编辑、出版和理论研究", "依法获得国内外组织和个人为发展社会科学普及事业而提供的资助、捐赠", "从社会科学普及服务活动中获取合法收益和其他有关知识产权权益", "法律、法规规定的其他权利"]⟩
theorem rule_c2e25f8bfe74_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2e25f8bfe74_27.items[k]? = some s) (a : eligible e s) :
    review check_c2e25f8bfe74_27 e (k+1) = resolve .right (e.acted s) :=
  applicable check_c2e25f8bfe74_27 e k s h a
example : tests check_c2e25f8bfe74_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第十二条（节选）　县级以上科学技术协会承担下列职责：（一）协助政府制定科普工作规划和政策措施，组织实施公民科学素质建设工作；（二）负责科普资源开发，科普信息化建设，科普基础条件建设，科普组织人才队伍建设；（三）推动实体科技馆、流动科技馆、数字科技馆等科技场馆体系建设和科普教育基地建设；（四）组织、支持企业事业单位、社会组织和科技专家开展科普活动；（五）科普的其他工作。
清单职责适用
-/
def check_f0bfc5e30677_12 : Rule := ⟨.responsibility, "县级以上科学技术协会承担下列职责：", ["协助政府制定科普工作规划和政策措施，组织实施公民科学素质建设工作", "负责科普资源开发，科普信息化建设，科普基础条件建设，科普组织人才队伍建设", "推动实体科技馆、流动科技馆、数字科技馆等科技场馆体系建设和科普教育基地建设", "组织、支持企业事业单位、社会组织和科技专家开展科普活动", "科普的其他工作"]⟩
theorem rule_f0bfc5e30677_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0bfc5e30677_12.items[k]? = some s) (a : eligible e s) :
    review check_f0bfc5e30677_12 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f0bfc5e30677_12 e k s h a
example : tests check_f0bfc5e30677_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十一条（节选）　县级以上红十字会会员代表大会行使下列职权：（一）根据《中国红十字会章程》制定实施办法；（二）选举本级红十字会理事会理事；（三）选举本级红十字会监事会监事；（四）审议批准理事会的工作报告和工作规划；（五）审议批准监事会的工作报告；（六）决定红十字会的重大事项；（七）法律法规规定的其他职权。
清单职权适用
-/
def check_fc2036c8f60a_11 : Rule := ⟨.power, "县级以上红十字会会员代表大会行使下列职权：", ["根据《中国红十字会章程》制定实施办法", "选举本级红十字会理事会理事", "选举本级红十字会监事会监事", "审议批准理事会的工作报告和工作规划", "审议批准监事会的工作报告", "决定红十字会的重大事项", "法律法规规定的其他职权"]⟩
theorem rule_fc2036c8f60a_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_fc2036c8f60a_11.items[k]? = some s) (a : eligible e s) :
    review check_fc2036c8f60a_11 e (k+1) = resolve .power (e.acted s) :=
  applicable check_fc2036c8f60a_11 e k s h a
example : tests check_fc2036c8f60a_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第十条（节选）　成立行业协会，必须符合以下条件：（一）有五十个以上的同行业经济组织申请入会；（二）有规范的名称，标明所属行业和活动地域；（三）有固定的住所、相应的组织机构和章程；（四）有与其业务活动相适应的专职工作人员；（五）有合法的资产和经费来源，注册资金不少于三万元；（六）有独立承担民事责任的能力。
清单义务适用
-/
def check_1ed78d4841c5_10 : Rule := ⟨.duty, "成立行业协会，必须符合以下条件：", ["有五十个以上的同行业经济组织申请入会", "有规范的名称，标明所属行业和活动地域", "有固定的住所、相应的组织机构和章程", "有与其业务活动相适应的专职工作人员", "有合法的资产和经费来源，注册资金不少于三万元", "有独立承担民事责任的能力"]⟩
theorem rule_1ed78d4841c5_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ed78d4841c5_10.items[k]? = some s) (a : eligible e s) :
    review check_1ed78d4841c5_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1ed78d4841c5_10 e k s h a
example : tests check_1ed78d4841c5_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十三条（节选）　理事会为会员（会员代表）大会的执行机构，依照协会章程的规定和会员（会员代表）大会的决议行使下列职权：（一）召集会员（会员代表）大会；（二）执行会员（会员代表）大会的决议，向会员（会员代表）大会报告工作；（三）拟定协会的年度财务预算、决算、变更、解散和清算等事项的方案；（四）决定新申请人的入会和对会员的处分，提议对会员的除名；（五）制订协会内部管理制度；（六）章程规定的其他事项。
清单职权适用
-/
def check_1ed78d4841c5_23 : Rule := ⟨.power, "理事会为会员（会员代表）大会的执行机构，依照协会章程的规定和会员（会员代表）大会的决议行使下列职权：", ["召集会员（会员代表）大会", "执行会员（会员代表）大会的决议，向会员（会员代表）大会报告工作", "拟定协会的年度财务预算、决算、变更、解散和清算等事项的方案", "决定新申请人的入会和对会员的处分，提议对会员的除名", "制订协会内部管理制度", "章程规定的其他事项"]⟩
theorem rule_1ed78d4841c5_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ed78d4841c5_23.items[k]? = some s) (a : eligible e s) :
    review check_1ed78d4841c5_23 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1ed78d4841c5_23 e k s h a
example : tests check_1ed78d4841c5_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第二十七条（节选）　行业协会应当发挥提供服务，反映诉求，规范行为的职能作用，根据需要可以从事下列活动：（一）组织市场开拓，发布市场信息，编辑专业刊物，开展行业调查、评估论证、培训、交流、咨询、展览展销等服务；（二）协调会员之间、会员与非会员之间、会员与消费者之间涉及经营活动的争议；（三）代表行业内相关经济组织提出反倾销调查、反补贴调查或者采取保障措施的申请，协助政府及其部门完成相关调查，组织协调行业企业参与反倾销的应诉活动；（四）接受与本行业利益有关的政策的论证咨询，提出相关建议，维护会员和行业的合法权益；（五）参与行业性集体谈判，提出涉及会员和行业利益的意见和建议；（六）参与有关行业标准的论证，建立规范行业和会员行为的机制；（七）加强会员和行业自律，促进会员诚信经营，维护会员和行业公平竞争；（八）组织会员学习相关法律、法规和国家政策；（九）开展行业协会宗旨允许的业务和政府及其工作部门授权或者委托的其他事项。
清单许可适用
-/
def check_1ed78d4841c5_27 : Rule := ⟨.option, "行业协会应当发挥提供服务，反映诉求，规范行为的职能作用，根据需要可以从事下列活动：", ["组织市场开拓，发布市场信息，编辑专业刊物，开展行业调查、评估论证、培训、交流、咨询、展览展销等服务", "协调会员之间、会员与非会员之间、会员与消费者之间涉及经营活动的争议", "代表行业内相关经济组织提出反倾销调查、反补贴调查或者采取保障措施的申请，协助政府及其部门完成相关调查，组织协调行业企业参与反倾销的应诉活动", "接受与本行业利益有关的政策的论证咨询，提出相关建议，维护会员和行业的合法权益", "参与行业性集体谈判，提出涉及会员和行业利益的意见和建议", "参与有关行业标准的论证，建立规范行业和会员行为的机制", "加强会员和行业自律，促进会员诚信经营，维护会员和行业公平竞争", "组织会员学习相关法律、法规和国家政策", "开展行业协会宗旨允许的业务和政府及其工作部门授权或者委托的其他事项"]⟩
theorem rule_1ed78d4841c5_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ed78d4841c5_27.items[k]? = some s) (a : eligible e s) :
    review check_1ed78d4841c5_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_1ed78d4841c5_27 e k s h a
example : tests check_1ed78d4841c5_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十二条（节选）　设立行政机构的方案，应当包括下列事项：（一）设立机构的必要性、合法性和可行性；（二）机构的名称、职责、规格和隶属关系；（三）内设机构的名称、职责和规格；（四）与业务相近的行政机构职责的划分；（五）机构所需的编制。
清单义务适用
-/
def check_1606ed57b61b_12 : Rule := ⟨.duty, "设立行政机构的方案，应当包括下列事项：", ["设立机构的必要性、合法性和可行性", "机构的名称、职责、规格和隶属关系", "内设机构的名称、职责和规格", "与业务相近的行政机构职责的划分", "机构所需的编制"]⟩
theorem rule_1606ed57b61b_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_1606ed57b61b_12.items[k]? = some s) (a : eligible e s) :
    review check_1606ed57b61b_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1606ed57b61b_12 e k s h a
example : tests check_1606ed57b61b_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第十九条（节选）　县级以上人民政府行政机构增设内设机构的方案，应当包括下列事项：（一）增设机构的必要性；（二）增设机构的名称、职责和规格；（三）与业务相近的其他内设机构职责的划分；（四）增设机构所需的编制。
清单义务适用
-/
def check_1606ed57b61b_19 : Rule := ⟨.duty, "县级以上人民政府行政机构增设内设机构的方案，应当包括下列事项：", ["增设机构的必要性", "增设机构的名称、职责和规格", "与业务相近的其他内设机构职责的划分", "增设机构所需的编制"]⟩
theorem rule_1606ed57b61b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_1606ed57b61b_19.items[k]? = some s) (a : eligible e s) :
    review check_1606ed57b61b_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1606ed57b61b_19 e k s h a
example : tests check_1606ed57b61b_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十四条（节选）　对行政机关实施行政许可的监督检查可以采取下列方式：（一）组织开展行政许可法律、法规贯彻实施情况的全面检查或者重点抽查；（二）查阅行政许可实施情况的卷宗、文件等资料；（三）向被监督机关及其工作人员调查、核实有关情况；（四）对有关行政许可实施活动进行现场监督；（五）向行政许可相对人及有关单位和个人征求意见，了解情况；（六）法律、法规规定的其他监督检查方式。
清单许可适用
-/
def check_dcb392ab084b_34 : Rule := ⟨.option, "对行政机关实施行政许可的监督检查可以采取下列方式：", ["组织开展行政许可法律、法规贯彻实施情况的全面检查或者重点抽查", "查阅行政许可实施情况的卷宗、文件等资料", "向被监督机关及其工作人员调查、核实有关情况", "对有关行政许可实施活动进行现场监督", "向行政许可相对人及有关单位和个人征求意见，了解情况", "法律、法规规定的其他监督检查方式"]⟩
theorem rule_dcb392ab084b_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_dcb392ab084b_34.items[k]? = some s) (a : eligible e s) :
    review check_dcb392ab084b_34 e (k+1) = resolve .option (e.acted s) :=
  applicable check_dcb392ab084b_34 e k s h a
example : tests check_dcb392ab084b_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十八条（节选）　在铁路线路安全保护区内，禁止实施以下危及铁路安全的行为：（一）排污、倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质；（二）燃放烟花、焰火，烧荒或者焚烧草木、垃圾、祭品等容易排放烟雾、粉尘、火焰、废气的物质；（三）放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物；（四）法律法规禁止的其他危及铁路安全的行为。
清单禁止适用
-/
def check_e0da50bc38ba_18 : Rule := ⟨.prohibition, "在铁路线路安全保护区内，禁止实施以下危及铁路安全的行为：", ["排污、倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质", "燃放烟花、焰火，烧荒或者焚烧草木、垃圾、祭品等容易排放烟雾、粉尘、火焰、废气的物质", "放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物", "法律法规禁止的其他危及铁路安全的行为"]⟩
theorem rule_e0da50bc38ba_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_e0da50bc38ba_18.items[k]? = some s) (a : eligible e s) :
    review check_e0da50bc38ba_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e0da50bc38ba_18 e k s h a
example : tests check_e0da50bc38ba_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十二条（节选）　发生严重危及城乡居民生活、生产用水安全的特大干旱灾害时，县级以上人民政府除采取《中华人民共和国抗旱条例》规定的措施外，还可以采取下列应急措施：（一）核减用水计划；（二）实行定时、定点、限量或者分段分片集中供水；（三）实施跨流域应急调水；（四）在保证水工程设施安全的前提下，适量取用水库死库容水量；（五）其他有利于缓解旱情的应急措施。
清单许可适用
-/
def check_86217c80e785_42 : Rule := ⟨.option, "发生严重危及城乡居民生活、生产用水安全的特大干旱灾害时，县级以上人民政府除采取《中华人民共和国抗旱条例》规定的措施外，还可以采取下列应急措施：", ["核减用水计划", "实行定时、定点、限量或者分段分片集中供水", "实施跨流域应急调水", "在保证水工程设施安全的前提下，适量取用水库死库容水量", "其他有利于缓解旱情的应急措施"]⟩
theorem rule_86217c80e785_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_86217c80e785_42.items[k]? = some s) (a : eligible e s) :
    review check_86217c80e785_42 e (k+1) = resolve .option (e.acted s) :=
  applicable check_86217c80e785_42 e k s h a
example : tests check_86217c80e785_42 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十八条（节选）　县级以上人民政府应当加强下列基础设施建设和应急物资装备配备：（一）设置雨情、水情、墒情、工情实况等监测预警设施，建立防汛防旱防风指挥决策、视频会商等信息管理系统；（二）建立防汛防旱防风抢险救援物资储备仓库，按照规定储备必要的物资，并定期补充更新；（三）完善应急通信网络，配备卫星电话、对讲机等应急通信工具；（四）配备必要的应急指挥和值守场所、设施、交通工具等。
清单义务适用
-/
def check_86217c80e785_48 : Rule := ⟨.duty, "县级以上人民政府应当加强下列基础设施建设和应急物资装备配备：", ["设置雨情、水情、墒情、工情实况等监测预警设施，建立防汛防旱防风指挥决策、视频会商等信息管理系统", "建立防汛防旱防风抢险救援物资储备仓库，按照规定储备必要的物资，并定期补充更新", "完善应急通信网络，配备卫星电话、对讲机等应急通信工具", "配备必要的应急指挥和值守场所、设施、交通工具等"]⟩
theorem rule_86217c80e785_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_86217c80e785_48.items[k]? = some s) (a : eligible e s) :
    review check_86217c80e785_48 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_86217c80e785_48 e k s h a
example : tests check_86217c80e785_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十条（节选）　学校在学生实习工作中应当履行以下职责：（一）建立健全实习管理制度；（二）按照专业培养目标和教学大纲，制定实习计划；（三）联系并合理安排实习单位；（四）安排责任心强，有一定经验的实习指导教师；（五）对学生进行安全、纪律教育；（六）检查学生实习情况，及时协调处理有关问题；（七）建立学生实习管理档案；（八）法律法规规定或者实习协议约定的其他事项。
清单义务适用
-/
def check_ba9d2c273243_20 : Rule := ⟨.duty, "学校在学生实习工作中应当履行以下职责：", ["建立健全实习管理制度", "按照专业培养目标和教学大纲，制定实习计划", "联系并合理安排实习单位", "安排责任心强，有一定经验的实习指导教师", "对学生进行安全、纪律教育", "检查学生实习情况，及时协调处理有关问题", "建立学生实习管理档案", "法律法规规定或者实习协议约定的其他事项"]⟩
theorem rule_ba9d2c273243_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_ba9d2c273243_20.items[k]? = some s) (a : eligible e s) :
    review check_ba9d2c273243_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ba9d2c273243_20 e k s h a
example : tests check_ba9d2c273243_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十一条（节选）　实习单位应当履行以下职责：（一）做好实习学生在单位内的管理工作；（二）提供合适的实习岗位、必要的实习条件和安全健康的实习环境；（三）根据实习要求，选派有经验的实习指导人员；（四）对学生进行安全培训和技能培训；（五）向学校反馈学生的实习情况；（六）法律法规规定或者实习协议约定的其他事项。
清单义务适用
-/
def check_ba9d2c273243_21 : Rule := ⟨.duty, "实习单位应当履行以下职责：", ["做好实习学生在单位内的管理工作", "提供合适的实习岗位、必要的实习条件和安全健康的实习环境", "根据实习要求，选派有经验的实习指导人员", "对学生进行安全培训和技能培训", "向学校反馈学生的实习情况", "法律法规规定或者实习协议约定的其他事项"]⟩
theorem rule_ba9d2c273243_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_ba9d2c273243_21.items[k]? = some s) (a : eligible e s) :
    review check_ba9d2c273243_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ba9d2c273243_21 e k s h a
example : tests check_ba9d2c273243_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三十六条（节选）　见习单位应当履行以下职责：（一）提供合适的见习岗位、必要的见习条件和安全健康的见习环境；（二）配备相关工种岗位训练的设施、设备和见习指导人员；（三）对见习人员进行安全培训和技能培训；（四）见习协议约定的其他事项。
清单义务适用
-/
def check_ba9d2c273243_36 : Rule := ⟨.duty, "见习单位应当履行以下职责：", ["提供合适的见习岗位、必要的见习条件和安全健康的见习环境", "配备相关工种岗位训练的设施、设备和见习指导人员", "对见习人员进行安全培训和技能培训", "见习协议约定的其他事项"]⟩
theorem rule_ba9d2c273243_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_ba9d2c273243_36.items[k]? = some s) (a : eligible e s) :
    review check_ba9d2c273243_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ba9d2c273243_36 e k s h a
example : tests check_ba9d2c273243_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
