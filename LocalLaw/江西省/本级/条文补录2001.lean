import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第四条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举乡镇人民代表大会主席、副主席；（七）选举乡镇人民政府乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民政府和人民代表大会主席团的工作报告；（九）撤销乡镇人民政府的不适当的决定和命令；（十）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十一）保护各种经济组织的合法权益；（十二）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十三）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_7056a9596333_4 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举乡镇人民代表大会主席、副主席", "选举乡镇人民政府乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府和人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_7056a9596333_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_7056a9596333_4.items[k]? = some s) (a : eligible e s) :
    review check_7056a9596333_4 e (k+1) = resolve .power (e.acted s) :=
  applicable check_7056a9596333_4 e k s h a
example : tests check_7056a9596333_4 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第三十三条（节选）　监理单位应当履行下列监理职责：（一）审查施工单位的施工组织设计、专项施工方案、安全生产条件、生产安全事故应急预案、安全生产费用使用计划和计量支付申请；（二）对危险性较大的工程编制专项监理细则，明确安全监理方法、措施和控制要点；（三）监督施工组织设计、专项施工方案的落实情况；（四）督促、检查施工单位的质量、安全、环保等保证体系的建立和运行情况；（五）发现事故隐患，及时督促施工单位整改，必要时下达暂停施工指令，并及时报告建设单位。
清单义务适用
-/
def check_27bf1934bd0d_33 : Rule := ⟨.duty, "监理单位应当履行下列监理职责：", ["审查施工单位的施工组织设计、专项施工方案、安全生产条件、生产安全事故应急预案、安全生产费用使用计划和计量支付申请", "对危险性较大的工程编制专项监理细则，明确安全监理方法、措施和控制要点", "监督施工组织设计、专项施工方案的落实情况", "督促、检查施工单位的质量、安全、环保等保证体系的建立和运行情况", "发现事故隐患，及时督促施工单位整改，必要时下达暂停施工指令，并及时报告建设单位"]⟩
theorem rule_27bf1934bd0d_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_27bf1934bd0d_33.items[k]? = some s) (a : eligible e s) :
    review check_27bf1934bd0d_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_27bf1934bd0d_33 e k s h a
example : tests check_27bf1934bd0d_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第六条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，应当做好下列准备工作：（一）拟订会议的议程草案和日程草案；（二）提出大会主席团和秘书长名单草案；（三）决定列席人员名单；（四）组织省人民代表大会代表视察；（五）会议的其他准备事项。
清单义务适用
-/
def check_c00bf9c04d49_6 : Rule := ⟨.duty, "省人民代表大会常务委员会在省人民代表大会会议举行前，应当做好下列准备工作：", ["拟订会议的议程草案和日程草案", "提出大会主席团和秘书长名单草案", "决定列席人员名单", "组织省人民代表大会代表视察", "会议的其他准备事项"]⟩
theorem rule_c00bf9c04d49_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_c00bf9c04d49_6.items[k]? = some s) (a : eligible e s) :
    review check_c00bf9c04d49_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c00bf9c04d49_6 e k s h a
example : tests check_c00bf9c04d49_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十条（节选）　经二次开发的科技成果应当包括下列技术内容：（一）补充生产定型前的相关技术数据；（二）确定产品标准化和工艺规范；（三）完善工业化、商品化规模生产中的关键措施；（四）对技术方案、产品配方、工艺流程等进行部分或者全部实质性改进。
清单义务适用
-/
def check_496b06ea21d0_10 : Rule := ⟨.duty, "经二次开发的科技成果应当包括下列技术内容：", ["补充生产定型前的相关技术数据", "确定产品标准化和工艺规范", "完善工业化、商品化规模生产中的关键措施", "对技术方案、产品配方、工艺流程等进行部分或者全部实质性改进"]⟩
theorem rule_496b06ea21d0_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_496b06ea21d0_10.items[k]? = some s) (a : eligible e s) :
    review check_496b06ea21d0_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_496b06ea21d0_10 e k s h a
example : tests check_496b06ea21d0_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三十八条（节选）　出版行政部门对涉嫌违法从事出版活动的行为进行查处时，可以采取下列措施：（一）检查与违法活动有关的物品；（二）询问有关人员，要求其对有关检查事项作出说明；（三）查阅、复印、录制与检查事项有关的文件、资料；（四）对有证据证明是与违法活动有关的物品，依法予以查封或者扣押。
清单许可适用
-/
def check_246ea1019564_38 : Rule := ⟨.option, "出版行政部门对涉嫌违法从事出版活动的行为进行查处时，可以采取下列措施：", ["检查与违法活动有关的物品", "询问有关人员，要求其对有关检查事项作出说明", "查阅、复印、录制与检查事项有关的文件、资料", "对有证据证明是与违法活动有关的物品，依法予以查封或者扣押"]⟩
theorem rule_246ea1019564_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_246ea1019564_38.items[k]? = some s) (a : eligible e s) :
    review check_246ea1019564_38 e (k+1) = resolve .option (e.acted s) :=
  applicable check_246ea1019564_38 e k s h a
example : tests check_246ea1019564_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第七条（节选）　国有、集体企业及其控股企业应当公开下列事项：（一）企业发展规划，投资和生产经营管理重大决策方案，重大技术改造方案；（二）企业改革、改制方案，兼并、重组、破产等方案，职工裁员、分流、安置方案；（三）年度生产经营目标及完成情况，财务预决算、企业担保、大额资金使用情况，工程建设项目的招投标、大宗物资采购供应、产品销售和盈亏情况，承包租赁合同执行情况；（四）企业内部经济责任制落实情况，重要的规章制度；（五）劳动合同、集体合同和工资集体协议的签订、续订、变更和履行情况；（六）职工提薪晋级、工资、福利、奖金分配方案，职工养老、医疗、工伤、失业、生育等社会保险费缴纳情况，住房公积金缴纳情况；（七）专业技术职称的评聘，评选先进的条件、数量和结果，职工招聘解聘和处分情况；（八）安全生产和职业病防治等措施，企业公积金和公益金的使用方案，职工培训计划；（九）民主评议企业高层管理人员情况，企业中层管理人员、重要岗位人员的选聘和任用情况；（十）企业中高层管理人员廉洁自律规定执行情况，工资、奖金、兼职、补贴、住房、用车情况，出国出境费用支出情况；（十一）企业业务招待费使用情况；（十二）职工（代表）大会决定公开的其他事项。
清单义务适用
-/
def check_414b86f3c3b1_7 : Rule := ⟨.duty, "国有、集体企业及其控股企业应当公开下列事项：", ["企业发展规划，投资和生产经营管理重大决策方案，重大技术改造方案", "企业改革、改制方案，兼并、重组、破产等方案，职工裁员、分流、安置方案", "年度生产经营目标及完成情况，财务预决算、企业担保、大额资金使用情况，工程建设项目的招投标、大宗物资采购供应、产品销售和盈亏情况，承包租赁合同执行情况", "企业内部经济责任制落实情况，重要的规章制度", "劳动合同、集体合同和工资集体协议的签订、续订、变更和履行情况", "职工提薪晋级、工资、福利、奖金分配方案，职工养老、医疗、工伤、失业、生育等社会保险费缴纳情况，住房公积金缴纳情况", "专业技术职称的评聘，评选先进的条件、数量和结果，职工招聘解聘和处分情况", "安全生产和职业病防治等措施，企业公积金和公益金的使用方案，职工培训计划", "民主评议企业高层管理人员情况，企业中层管理人员、重要岗位人员的选聘和任用情况", "企业中高层管理人员廉洁自律规定执行情况，工资、奖金、兼职、补贴、住房、用车情况，出国出境费用支出情况", "企业业务招待费使用情况", "职工（代表）大会决定公开的其他事项"]⟩
theorem rule_414b86f3c3b1_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_414b86f3c3b1_7.items[k]? = some s) (a : eligible e s) :
    review check_414b86f3c3b1_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_414b86f3c3b1_7 e k s h a
example : tests check_414b86f3c3b1_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第八条（节选）　事业单位应当公开下列事项：（一）单位发展规划，经营管理重大决策方案，改革、改制方案，重大技术改造方案；（二）财务预决算、大额资金使用情况，工程建设项目的招投标、大宗物资采购供应情况；（三）单位内部责任制落实情况，重要的规章制度；（四）聘用合同的签订、续订、变更和履行情况；（五）职工提薪晋级、工资、福利、奖金分配方案，职工社会保险费缴纳情况，住房公积金缴纳情况；（六）专业技术职称的评聘，评选先进的条件、数量和结果，职工招聘解聘和处分情况；（七）安全生产和职业病防治等措施，职工培训计划；（八）民主评议单位高层管理人员情况，单位中层管理人员、重要岗位人员的选聘和任用情况；（九）单位中高层管理人员廉洁自律规定执行情况，工资、奖金、兼职、补贴、住房、用车情况，出国出境费用支出情况，业务招待费使用情况；（十）职工（代表）大会决定公开的其他事项。
清单义务适用
-/
def check_414b86f3c3b1_8 : Rule := ⟨.duty, "事业单位应当公开下列事项：", ["单位发展规划，经营管理重大决策方案，改革、改制方案，重大技术改造方案", "财务预决算、大额资金使用情况，工程建设项目的招投标、大宗物资采购供应情况", "单位内部责任制落实情况，重要的规章制度", "聘用合同的签订、续订、变更和履行情况", "职工提薪晋级、工资、福利、奖金分配方案，职工社会保险费缴纳情况，住房公积金缴纳情况", "专业技术职称的评聘，评选先进的条件、数量和结果，职工招聘解聘和处分情况", "安全生产和职业病防治等措施，职工培训计划", "民主评议单位高层管理人员情况，单位中层管理人员、重要岗位人员的选聘和任用情况", "单位中高层管理人员廉洁自律规定执行情况，工资、奖金、兼职、补贴、住房、用车情况，出国出境费用支出情况，业务招待费使用情况", "职工（代表）大会决定公开的其他事项"]⟩
theorem rule_414b86f3c3b1_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_414b86f3c3b1_8.items[k]? = some s) (a : eligible e s) :
    review check_414b86f3c3b1_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_414b86f3c3b1_8 e k s h a
example : tests check_414b86f3c3b1_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第九条（节选）　非公有制企业和民办非企业单位应当公开下列事项：（一）单位的发展规划；（二）单位重要的规章制度；（三）职工养老、医疗、工伤、失业、生育等社会保险费缴纳情况，住房公积金缴纳情况；（四）辞退和处分职工的情况；（五）职工培训计划，安全生产和职业病防治等情况；（六）劳动合同、集体合同和工资集体协议的签订、续订、变更和履行情况；（七）评选先进的条件、数量和结果；（八）职工（代表）大会决定公开的其他事项。
清单义务适用
-/
def check_414b86f3c3b1_9 : Rule := ⟨.duty, "非公有制企业和民办非企业单位应当公开下列事项：", ["单位的发展规划", "单位重要的规章制度", "职工养老、医疗、工伤、失业、生育等社会保险费缴纳情况，住房公积金缴纳情况", "辞退和处分职工的情况", "职工培训计划，安全生产和职业病防治等情况", "劳动合同、集体合同和工资集体协议的签订、续订、变更和履行情况", "评选先进的条件、数量和结果", "职工（代表）大会决定公开的其他事项"]⟩
theorem rule_414b86f3c3b1_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_414b86f3c3b1_9.items[k]? = some s) (a : eligible e s) :
    review check_414b86f3c3b1_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_414b86f3c3b1_9 e k s h a
example : tests check_414b86f3c3b1_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十一条（节选）　土地使用权出让合同应当具备下列主要条款：（一）土地的位置、面积、宗地图；（二）土地的规划用途和建设要求；（三）土地开发建设年限；（四）土地使用权出让的年限；（五）土地使用权出让金总额及付款方式和期限，土地使用者是境外的组织、个人或者外商投资企业的，还应当规定付款货币的种类；（六）违约责任；（七）争议解决方式；（八）双方认为需要的其他条款。
清单义务适用
-/
def check_0a05f7f7fd9a_11 : Rule := ⟨.duty, "土地使用权出让合同应当具备下列主要条款：", ["土地的位置、面积、宗地图", "土地的规划用途和建设要求", "土地开发建设年限", "土地使用权出让的年限", "土地使用权出让金总额及付款方式和期限，土地使用者是境外的组织、个人或者外商投资企业的，还应当规定付款货币的种类", "违约责任", "争议解决方式", "双方认为需要的其他条款"]⟩
theorem rule_0a05f7f7fd9a_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_0a05f7f7fd9a_11.items[k]? = some s) (a : eligible e s) :
    review check_0a05f7f7fd9a_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0a05f7f7fd9a_11 e k s h a
example : tests check_0a05f7f7fd9a_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第十六条（节选）　生产经营单位应当制定下列安全生产规章制度：（一）全员安全生产责任制度；（二）安全生产教育和培训制度；（三）安全风险分级管控和隐患排查治理制度；（四）安全生产投入制度；（五）危险作业管理制度；（六）生产经营场所和设施、设备、工艺安全管理制度；（七）劳动防护用品使用和管理制度；（八）生产安全事故报告和处理制度；（九）安全生产考核奖惩制度；（十）其他保障安全生产的规章制度。
清单义务适用
-/
def check_3dc590c7f321_16 : Rule := ⟨.duty, "生产经营单位应当制定下列安全生产规章制度：", ["全员安全生产责任制度", "安全生产教育和培训制度", "安全风险分级管控和隐患排查治理制度", "安全生产投入制度", "危险作业管理制度", "生产经营场所和设施、设备、工艺安全管理制度", "劳动防护用品使用和管理制度", "生产安全事故报告和处理制度", "安全生产考核奖惩制度", "其他保障安全生产的规章制度"]⟩
theorem rule_3dc590c7f321_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_3dc590c7f321_16.items[k]? = some s) (a : eligible e s) :
    review check_3dc590c7f321_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3dc590c7f321_16 e k s h a
example : tests check_3dc590c7f321_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第十九条（节选）　人民防空工程的使用和维护管理必须达到下列标准：（一）工程结构完好；（二）防护密闭设备、设施性能完好，风、水、电等系统工作正常；（三）消防、防洪、防涝等安全保护设施齐备；（四）金属部件无锈蚀，木质部件无损坏；（五）进出口道路畅通，孔口伪装设备完好；（六）工程内部整洁、通风、无渗漏水，饮水符合卫生要求。
清单义务适用
-/
def check_313f0374b5f5_19 : Rule := ⟨.duty, "人民防空工程的使用和维护管理必须达到下列标准：", ["工程结构完好", "防护密闭设备、设施性能完好，风、水、电等系统工作正常", "消防、防洪、防涝等安全保护设施齐备", "金属部件无锈蚀，木质部件无损坏", "进出口道路畅通，孔口伪装设备完好", "工程内部整洁、通风、无渗漏水，饮水符合卫生要求"]⟩
theorem rule_313f0374b5f5_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_313f0374b5f5_19.items[k]? = some s) (a : eligible e s) :
    review check_313f0374b5f5_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_313f0374b5f5_19 e k s h a
example : tests check_313f0374b5f5_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十三条（节选）　土地经营权流转应当遵循以下原则：（一）依法、自愿、有偿，任何组织和个人不得强迫或者阻碍土地经营权流转；（二）不得改变土地所有权的性质和土地的农业用途，不得破坏农业综合生产能力和农业生态环境；（三）流转期限不得超过承包期的剩余期限；（四）受让方须有农业经营能力或者资质；（五）在同等条件下，本集体经济组织成员享有优先权。
清单义务适用
-/
def check_e091b4510f99_33 : Rule := ⟨.duty, "土地经营权流转应当遵循以下原则：", ["依法、自愿、有偿，任何组织和个人不得强迫或者阻碍土地经营权流转", "不得改变土地所有权的性质和土地的农业用途，不得破坏农业综合生产能力和农业生态环境", "流转期限不得超过承包期的剩余期限", "受让方须有农业经营能力或者资质", "在同等条件下，本集体经济组织成员享有优先权"]⟩
theorem rule_e091b4510f99_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_e091b4510f99_33.items[k]? = some s) (a : eligible e s) :
    review check_e091b4510f99_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e091b4510f99_33 e k s h a
example : tests check_e091b4510f99_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第七条（节选）　居民会议依法行使下列职权：（一）听取并审议居民委员会的工作报告、公益事业的发展规划和财务收支情况报告；（二）制定和修改居民公约；（三）补选或者撤换居民委员会成员；（四）讨论决定本居住地区公益事业所需经费的筹集办法；（五）讨论决定从居民委员会经济收入中给居民委员会成员补助的办法；（六）监督居民委员会财产的管理和使用；（七）变更或者撤销居民委员会不适当的决定；（八）讨论决定涉及全体居民利益的其他事项。
清单职权适用
-/
def check_cd1eb8dfc463_7 : Rule := ⟨.power, "居民会议依法行使下列职权：", ["听取并审议居民委员会的工作报告、公益事业的发展规划和财务收支情况报告", "制定和修改居民公约", "补选或者撤换居民委员会成员", "讨论决定本居住地区公益事业所需经费的筹集办法", "讨论决定从居民委员会经济收入中给居民委员会成员补助的办法", "监督居民委员会财产的管理和使用", "变更或者撤销居民委员会不适当的决定", "讨论决定涉及全体居民利益的其他事项"]⟩
theorem rule_cd1eb8dfc463_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_cd1eb8dfc463_7.items[k]? = some s) (a : eligible e s) :
    review check_cd1eb8dfc463_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_cd1eb8dfc463_7 e k s h a
example : tests check_cd1eb8dfc463_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十八条（节选）　依法必须进行招标的项目，招标人自行办理招标事宜的，应当具备以下条件：（一）具有项目法人资格或者法人资格；（二）具有与招标项目规模和复杂程度相适应的工程技术、造价、财务和工程管理等方面的专业技术人员；（三）聘请或者具有三名以上具备编制招标文件、组织评标等相应能力的专业人员；（四）具有熟悉和掌握招标投标有关法律、法规、规章的人员。
清单义务适用
-/
def check_db8c38cd5f79_18 : Rule := ⟨.duty, "依法必须进行招标的项目，招标人自行办理招标事宜的，应当具备以下条件：", ["具有项目法人资格或者法人资格", "具有与招标项目规模和复杂程度相适应的工程技术、造价、财务和工程管理等方面的专业技术人员", "聘请或者具有三名以上具备编制招标文件、组织评标等相应能力的专业人员", "具有熟悉和掌握招标投标有关法律、法规、规章的人员"]⟩
theorem rule_db8c38cd5f79_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_db8c38cd5f79_18.items[k]? = some s) (a : eligible e s) :
    review check_db8c38cd5f79_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_db8c38cd5f79_18 e k s h a
example : tests check_db8c38cd5f79_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十条（节选）　水土流失调查结果公告应当包含下列主要内容：（一）水土流失面积、侵蚀类型、分布状况和流失程度；（二）水土流失成因、危害及其趋势；（三）水土流失防治情况及其效益。
清单义务适用
-/
def check_9635c3aa9001_10 : Rule := ⟨.duty, "水土流失调查结果公告应当包含下列主要内容：", ["水土流失面积、侵蚀类型、分布状况和流失程度", "水土流失成因、危害及其趋势", "水土流失防治情况及其效益"]⟩
theorem rule_9635c3aa9001_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_9635c3aa9001_10.items[k]? = some s) (a : eligible e s) :
    review check_9635c3aa9001_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9635c3aa9001_10 e k s h a
example : tests check_9635c3aa9001_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四十四条（节选）　老年人持老年人优待证或者居民身份证等有效证件，在本省范围内享受下列优待：（一）优先购买车票、船票、飞机票，优先上下车船、飞机，优先托运行李、物品，优先优惠乘坐景区内的观光车、缆车等代步工具；（二）优先办理金融、供电、供水、供气、电信等业务，对有特殊困难、行动不便的老年人，有关单位应当提供特需服务或者上门服务；（三）免费使用收费公共厕所；（四）免费进入政府兴办或者给予资金支持的公园；（五）进入体育馆、影剧院等公共文体娱乐休闲场所票价优惠。
清单权利适用
-/
def check_a0a3e8b3a550_44 : Rule := ⟨.right, "老年人持老年人优待证或者居民身份证等有效证件，在本省范围内享受下列优待：", ["优先购买车票、船票、飞机票，优先上下车船、飞机，优先托运行李、物品，优先优惠乘坐景区内的观光车、缆车等代步工具", "优先办理金融、供电、供水、供气、电信等业务，对有特殊困难、行动不便的老年人，有关单位应当提供特需服务或者上门服务", "免费使用收费公共厕所", "免费进入政府兴办或者给予资金支持的公园", "进入体育馆、影剧院等公共文体娱乐休闲场所票价优惠"]⟩
theorem rule_a0a3e8b3a550_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0a3e8b3a550_44.items[k]? = some s) (a : eligible e s) :
    review check_a0a3e8b3a550_44 e (k+1) = resolve .right (e.acted s) :=
  applicable check_a0a3e8b3a550_44 e k s h a
example : tests check_a0a3e8b3a550_44 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十七条（节选）　举行集会、游行、示威的负责人应履行下列义务：（一）教育参加人员遵守国家法律、法规，遵守交通秩序和社会秩序；（二）要求参加人员随身携带居民身份证或其他能够证明身份的证件，服从人民警察的指挥；（三）负责维持集会、游行、示威的秩序，严格防止其他人加入集会、游行、示威队伍；（四）随时同现场人民警察保持联系，报告情况，协助人民警察落实安全措施。
清单义务适用
-/
def check_406dceff1c4c_17 : Rule := ⟨.duty, "举行集会、游行、示威的负责人应履行下列义务：", ["教育参加人员遵守国家法律、法规，遵守交通秩序和社会秩序", "要求参加人员随身携带居民身份证或其他能够证明身份的证件，服从人民警察的指挥", "负责维持集会、游行、示威的秩序，严格防止其他人加入集会、游行、示威队伍", "随时同现场人民警察保持联系，报告情况，协助人民警察落实安全措施"]⟩
theorem rule_406dceff1c4c_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_406dceff1c4c_17.items[k]? = some s) (a : eligible e s) :
    review check_406dceff1c4c_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_406dceff1c4c_17 e k s h a
example : tests check_406dceff1c4c_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十一条（节选）　设立广播电台、电视台，应当具备以下条件：（一）符合国家的广播电视建设规划和技术发展规划；（二）有符合国家规定的广播电视专业人员；（三）有符合国家规定的广播电视技术设备；（四）有必要的基本建设资金和稳定的资金保障；（五）有必要的场所；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_3c7c0a43d31e_11 : Rule := ⟨.duty, "设立广播电台、电视台，应当具备以下条件：", ["符合国家的广播电视建设规划和技术发展规划", "有符合国家规定的广播电视专业人员", "有符合国家规定的广播电视技术设备", "有必要的基本建设资金和稳定的资金保障", "有必要的场所", "法律、法规规定的其他条件"]⟩
theorem rule_3c7c0a43d31e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_3c7c0a43d31e_11.items[k]? = some s) (a : eligible e s) :
    review check_3c7c0a43d31e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3c7c0a43d31e_11 e k s h a
example : tests check_3c7c0a43d31e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第十条（节选）　抗旱规划应当包括下列主要内容：（一）干旱灾害发生、发展规律和现状；（二）抗旱原则和目标；（三）重点易旱区域和易发时段；（四）抗旱组织体系建设；（五）抗旱应急水源和应急设施建设；（六）抗旱物资储备；（七）抗旱服务组织建设；（八）旱情监测网络建设；（九）保障措施。
清单义务适用
-/
def check_71cb889bf1d7_10 : Rule := ⟨.duty, "抗旱规划应当包括下列主要内容：", ["干旱灾害发生、发展规律和现状", "抗旱原则和目标", "重点易旱区域和易发时段", "抗旱组织体系建设", "抗旱应急水源和应急设施建设", "抗旱物资储备", "抗旱服务组织建设", "旱情监测网络建设", "保障措施"]⟩
theorem rule_71cb889bf1d7_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_71cb889bf1d7_10.items[k]? = some s) (a : eligible e s) :
    review check_71cb889bf1d7_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_71cb889bf1d7_10 e k s h a
example : tests check_71cb889bf1d7_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第十九条（节选）　抗旱预案应当包括下列主要内容：（一）防汛抗旱指挥机构、办事机构、成员单位的职责；（二）干旱灾害的预警机制；（三）干旱等级划分；（四）不同干旱等级的应急响应启动程序和措施；（五）旱情紧急情况下的水量调度预案；（六）保障措施；（七）善后工作。
清单义务适用
-/
def check_71cb889bf1d7_19 : Rule := ⟨.duty, "抗旱预案应当包括下列主要内容：", ["防汛抗旱指挥机构、办事机构、成员单位的职责", "干旱灾害的预警机制", "干旱等级划分", "不同干旱等级的应急响应启动程序和措施", "旱情紧急情况下的水量调度预案", "保障措施", "善后工作"]⟩
theorem rule_71cb889bf1d7_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_71cb889bf1d7_19.items[k]? = some s) (a : eligible e s) :
    review check_71cb889bf1d7_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_71cb889bf1d7_19 e k s h a
example : tests check_71cb889bf1d7_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十五条（节选）　无线电管理机构依法开展监督检查时，可以采取下列措施：（一）进入相关场所检查、勘验、取证；（二）要求被检查、调查的单位或者个人提供有关资料；（三）询问当事人和证人，制作询问笔录；（四）对非法的无线电发射活动，可以暂扣无线电发射设备或者查封无线电台（站），必要时可以采取技术性阻断措施；（五）对非法使用的无线电发射设备或者辐射无线电波的非无线电设备等证据依法先行登记保存。
清单许可适用
-/
def check_7afb6123e475_35 : Rule := ⟨.option, "无线电管理机构依法开展监督检查时，可以采取下列措施：", ["进入相关场所检查、勘验、取证", "要求被检查、调查的单位或者个人提供有关资料", "询问当事人和证人，制作询问笔录", "对非法的无线电发射活动，可以暂扣无线电发射设备或者查封无线电台（站），必要时可以采取技术性阻断措施", "对非法使用的无线电发射设备或者辐射无线电波的非无线电设备等证据依法先行登记保存"]⟩
theorem rule_7afb6123e475_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_7afb6123e475_35.items[k]? = some s) (a : eligible e s) :
    review check_7afb6123e475_35 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7afb6123e475_35 e k s h a
example : tests check_7afb6123e475_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十六条（节选）　森林公园总体规划应当包括下列主要内容：（一）森林风景资源质量评价和重要景点的确定；（二）森林公园的核心景观区、生态恢复区、游憩区和接待服务区等功能分区；（三）森林风景资源培育和保护措施、建设项目布局、开发利用强度；（四）环境容量与游客规模；（五）生态文化建设。
清单义务适用
-/
def check_afc61c98027f_16 : Rule := ⟨.duty, "森林公园总体规划应当包括下列主要内容：", ["森林风景资源质量评价和重要景点的确定", "森林公园的核心景观区、生态恢复区、游憩区和接待服务区等功能分区", "森林风景资源培育和保护措施、建设项目布局、开发利用强度", "环境容量与游客规模", "生态文化建设"]⟩
theorem rule_afc61c98027f_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_afc61c98027f_16.items[k]? = some s) (a : eligible e s) :
    review check_afc61c98027f_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_afc61c98027f_16 e k s h a
example : tests check_afc61c98027f_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第四十二条（节选）　单位或者个人在林区经营（含加工，下同）木材，应当向县级人民政府林业主管部门提交下列材料：（一）申请书；（二）法人或者非法人其他组织资格证明、公民个人身份证复印件；（三）申请经营木材的规模证明以及相关资信证明；（四）具有相应资质的单位出具的森林资源利用可行性论证报告；（五）项目核准或者备案文件。
清单义务适用
-/
def check_793c1186639c_42 : Rule := ⟨.duty, "单位或者个人在林区经营（含加工，下同）木材，应当向县级人民政府林业主管部门提交下列材料：", ["申请书", "法人或者非法人其他组织资格证明、公民个人身份证复印件", "申请经营木材的规模证明以及相关资信证明", "具有相应资质的单位出具的森林资源利用可行性论证报告", "项目核准或者备案文件"]⟩
theorem rule_793c1186639c_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_793c1186639c_42.items[k]? = some s) (a : eligible e s) :
    review check_793c1186639c_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_793c1186639c_42 e k s h a
example : tests check_793c1186639c_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第十五条（节选）　涉案物品价格鉴证结论书应当包括以下内容：（一）委托单位名称、鉴证物品和基准日；（二）价格鉴证的原则、依据、方法、过程；（三）鉴证结论；（四）其他需要说明的问题。
清单义务适用
-/
def check_d005060d1f86_15 : Rule := ⟨.duty, "涉案物品价格鉴证结论书应当包括以下内容：", ["委托单位名称、鉴证物品和基准日", "价格鉴证的原则、依据、方法、过程", "鉴证结论", "其他需要说明的问题"]⟩
theorem rule_d005060d1f86_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_d005060d1f86_15.items[k]? = some s) (a : eligible e s) :
    review check_d005060d1f86_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d005060d1f86_15 e k s h a
example : tests check_d005060d1f86_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十条（节选）　使用电动自行车从事快递、即时配送等服务的经营者、电动自行车租赁经营者应当履行下列消防安全职责：（一）将电动自行车消防安全管理纳入安全管理制度，明确安全责任人员，对员工进行消防安全教育和培训；（二）使用质量合格的电动自行车以及电动自行车用蓄电池、充电器等产品；（三）规范电动自行车停放和充电等行为，对设置的电动自行车停放场所和充电设施每月开展防火检查，定期开展防火巡查；（四）每月对电动自行车进行检查，发现员工使用拼装、非法改装电动自行车的，及时采取措施改正；（五）按照国家规定对超过生产日期五年的电动自行车用锂离子蓄电池开展健康评估，及时更换评估不合格的蓄电池；（六）依法应当履行的其他消防安全职责。
清单义务适用
-/
def check_f06651661462_10 : Rule := ⟨.duty, "使用电动自行车从事快递、即时配送等服务的经营者、电动自行车租赁经营者应当履行下列消防安全职责：", ["将电动自行车消防安全管理纳入安全管理制度，明确安全责任人员，对员工进行消防安全教育和培训", "使用质量合格的电动自行车以及电动自行车用蓄电池、充电器等产品", "规范电动自行车停放和充电等行为，对设置的电动自行车停放场所和充电设施每月开展防火检查，定期开展防火巡查", "每月对电动自行车进行检查，发现员工使用拼装、非法改装电动自行车的，及时采取措施改正", "按照国家规定对超过生产日期五年的电动自行车用锂离子蓄电池开展健康评估，及时更换评估不合格的蓄电池", "依法应当履行的其他消防安全职责"]⟩
theorem rule_f06651661462_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_f06651661462_10.items[k]? = some s) (a : eligible e s) :
    review check_f06651661462_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f06651661462_10 e k s h a
example : tests check_f06651661462_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第三十六条（节选）　探矿权申请人办理勘查许可证时，应当向省人民政府地质矿产主管部门提交下列资料：（一）申请登记书和申请的区块范围图；（二）勘查单位的资格证书复印件；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查实施方案及附件；（五）勘查项目资金来源证明；（六）国务院地质矿产主管部门规定提交的其他资料。
清单义务适用
-/
def check_bf45389dc0e3_36 : Rule := ⟨.duty, "探矿权申请人办理勘查许可证时，应当向省人民政府地质矿产主管部门提交下列资料：", ["申请登记书和申请的区块范围图", "勘查单位的资格证书复印件", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查实施方案及附件", "勘查项目资金来源证明", "国务院地质矿产主管部门规定提交的其他资料"]⟩
theorem rule_bf45389dc0e3_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_bf45389dc0e3_36.items[k]? = some s) (a : eligible e s) :
    review check_bf45389dc0e3_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bf45389dc0e3_36 e k s h a
example : tests check_bf45389dc0e3_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十一条（节选）　矿山地质环境恢复治理应当达到下列标准：（一）因矿产资源勘查、开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患已经消除，危及人民生命财产安全或者重要基础设施安全的隐患已经消除；（二）露天采场边坡、地下井巷采空区按照矿山闭坑要求进行了治理，固体废弃物破坏的矿山环境得到有效修复；（三）被占用、破坏、污染的土地得到复垦和利用，植被得到恢复，水土流失得到治理；（四）矿区地表水、地下水污染得到有效控制或者治理，被破坏的地下含水层得到修复，符合区域水功能区要求；（五）分期、分区恢复治理工程的验收范围，不会受到后续矿山开采活动破坏或者影响。
清单义务适用
-/
def check_bf45389dc0e3_61 : Rule := ⟨.duty, "矿山地质环境恢复治理应当达到下列标准：", ["因矿产资源勘查、开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患已经消除，危及人民生命财产安全或者重要基础设施安全的隐患已经消除", "露天采场边坡、地下井巷采空区按照矿山闭坑要求进行了治理，固体废弃物破坏的矿山环境得到有效修复", "被占用、破坏、污染的土地得到复垦和利用，植被得到恢复，水土流失得到治理", "矿区地表水、地下水污染得到有效控制或者治理，被破坏的地下含水层得到修复，符合区域水功能区要求", "分期、分区恢复治理工程的验收范围，不会受到后续矿山开采活动破坏或者影响"]⟩
theorem rule_bf45389dc0e3_61 (e : Evidence) (k : Nat) (s : String)
    (h : check_bf45389dc0e3_61.items[k]? = some s) (a : eligible e s) :
    review check_bf45389dc0e3_61 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bf45389dc0e3_61 e k s h a
example : tests check_bf45389dc0e3_61 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第八条（节选）　省、设区的市、县（市、区）社科联在开展社会科学普及工作中承担以下职责：（一）协助本级人民政府制定社会科学普及规划、工作计划和政策措施并督促落实，为本级人民政府的社会科学普及工作决策提供建议；（二）组织和推动社会科学普及、相关学术研究、对外交流活动和人才培训，指导各类组织、个人开展社会科学普及活动；（三）建立社会科学普及人才库和人才信息共享平台；（四）建立并组织实施公民社会科学素质监测评估制度；（五）开展社会科学普及其他工作。
清单职责适用
-/
def check_3812f88f3c4d_8 : Rule := ⟨.responsibility, "省、设区的市、县（市、区）社科联在开展社会科学普及工作中承担以下职责：", ["协助本级人民政府制定社会科学普及规划、工作计划和政策措施并督促落实，为本级人民政府的社会科学普及工作决策提供建议", "组织和推动社会科学普及、相关学术研究、对外交流活动和人才培训，指导各类组织、个人开展社会科学普及活动", "建立社会科学普及人才库和人才信息共享平台", "建立并组织实施公民社会科学素质监测评估制度", "开展社会科学普及其他工作"]⟩
theorem rule_3812f88f3c4d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_3812f88f3c4d_8.items[k]? = some s) (a : eligible e s) :
    review check_3812f88f3c4d_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_3812f88f3c4d_8 e k s h a
example : tests check_3812f88f3c4d_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十二条（节选）　依法设置的计量检定机构和县以上市场监督管理部门依法授权的计量检定机构（以下统称为法定计量检定机构），对计量器具进行检定、测试应当符合下列要求：（一）使用的计量标准器具具有县以上市场监督管理部门发给的考核合格证；（二）在县以上市场监督管理部门限定的项目范围内进行；（三）执行相应的计量检定规程和测试方法；（四）执行计量检定、测试任务的人员，应当经考核合格。
清单义务适用
-/
def check_43fb2cfbb66b_12 : Rule := ⟨.duty, "依法设置的计量检定机构和县以上市场监督管理部门依法授权的计量检定机构（以下统称为法定计量检定机构），对计量器具进行检定、测试应当符合下列要求：", ["使用的计量标准器具具有县以上市场监督管理部门发给的考核合格证", "在县以上市场监督管理部门限定的项目范围内进行", "执行相应的计量检定规程和测试方法", "执行计量检定、测试任务的人员，应当经考核合格"]⟩
theorem rule_43fb2cfbb66b_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_43fb2cfbb66b_12.items[k]? = some s) (a : eligible e s) :
    review check_43fb2cfbb66b_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_43fb2cfbb66b_12 e k s h a
example : tests check_43fb2cfbb66b_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十八条（节选）　申请食品小作坊登记证的，应当向所在地的县级人民政府市场监督管理部门或者其派出机构提交下列材料：（一）申请书和本条例第十七条规定要求的相关证明材料；（二）从业人员健康证明。
清单义务适用
-/
def check_b335a1bc4d0c_18 : Rule := ⟨.duty, "申请食品小作坊登记证的，应当向所在地的县级人民政府市场监督管理部门或者其派出机构提交下列材料：", ["申请书和本条例第十七条规定要求的相关证明材料", "从业人员健康证明"]⟩
theorem rule_b335a1bc4d0c_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_b335a1bc4d0c_18.items[k]? = some s) (a : eligible e s) :
    review check_b335a1bc4d0c_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b335a1bc4d0c_18 e k s h a
example : tests check_b335a1bc4d0c_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
