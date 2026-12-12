import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第五条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民代表大会主席团工作报告；（九）听取和审议乡镇人民政府工作报告；（十）撤销乡镇人民政府不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_337714c0de42_5 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民代表大会主席团工作报告", "听取和审议乡镇人民政府工作报告", "撤销乡镇人民政府不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_337714c0de42_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_337714c0de42_5.items[k]? = some s) (a : eligible e s) :
    review check_337714c0de42_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_337714c0de42_5 e k s h a
example : tests check_337714c0de42_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第十六条（节选）　任何单位和个人不得有以下行为：（一）侵占、挪用公共文化设施；（二）擅自拆除公共文化设施；（三）擅自改变公共文化设施的功能、用途或者妨碍其正常运行；（四）将公共文化设施用于与公共文化服务无关的商业经营活动。
清单禁止适用
-/
def check_46c110c3a547_16 : Rule := ⟨.prohibition, "任何单位和个人不得有以下行为：", ["侵占、挪用公共文化设施", "擅自拆除公共文化设施", "擅自改变公共文化设施的功能、用途或者妨碍其正常运行", "将公共文化设施用于与公共文化服务无关的商业经营活动"]⟩
theorem rule_46c110c3a547_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_46c110c3a547_16.items[k]? = some s) (a : eligible e s) :
    review check_46c110c3a547_16 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_46c110c3a547_16 e k s h a
example : tests check_46c110c3a547_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第十八条（节选）　备案的验收报告应当包含以下内容：（一）建设单位的质量评定报告；（二）设计单位出具的工程设计符合性评价意见；（三）监理单位出具的工程质量评定或者评估报告（实行监理的公路水运工程）；（四）施工单位出具的工程质量保修书；（五）应急管理、档案、住房和城乡建设、生态环境、水行政等主管部门出具的认可文件或者准许使用文件。
清单义务适用
-/
def check_67bb7440d11e_18 : Rule := ⟨.duty, "备案的验收报告应当包含以下内容：", ["建设单位的质量评定报告", "设计单位出具的工程设计符合性评价意见", "监理单位出具的工程质量评定或者评估报告（实行监理的公路水运工程）", "施工单位出具的工程质量保修书", "应急管理、档案、住房和城乡建设、生态环境、水行政等主管部门出具的认可文件或者准许使用文件"]⟩
theorem rule_67bb7440d11e_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_67bb7440d11e_18.items[k]? = some s) (a : eligible e s) :
    review check_67bb7440d11e_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_67bb7440d11e_18 e k s h a
example : tests check_67bb7440d11e_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十八条（节选）　劳动保障主管部门在调查时，可以采取下列措施：（一）向当事人或者有关人员发出询问通知书，责令其就有关事项作出解释和说明；（二）在证据可能灭失或者以后难以取得的情况下，经县级以上劳动保障主管部门负责人批准，可以按照规定先行登记保存。
清单许可适用
-/
def check_83574a9fca6b_18 : Rule := ⟨.option, "劳动保障主管部门在调查时，可以采取下列措施：", ["向当事人或者有关人员发出询问通知书，责令其就有关事项作出解释和说明", "在证据可能灭失或者以后难以取得的情况下，经县级以上劳动保障主管部门负责人批准，可以按照规定先行登记保存"]⟩
theorem rule_83574a9fca6b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_83574a9fca6b_18.items[k]? = some s) (a : eligible e s) :
    review check_83574a9fca6b_18 e (k+1) = resolve .option (e.acted s) :=
  applicable check_83574a9fca6b_18 e k s h a
example : tests check_83574a9fca6b_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十五条（节选）　劳动合同应当具备以下条款：（一）用人单位的名称、住所和法定代表人或者主要负责人；（二）劳动者的姓名、住址和居民身份证或者其他有效身份证件号码；（三）劳动合同期限；（四）工作内容和工作地点；（五）工作时间和休息休假；（六）劳动报酬；（七）社会保险；（八）劳动保护、劳动条件和职业危害防护；（九）法律、法规规定应当纳入劳动合同的其他事项。
清单义务适用
-/
def check_3d8c3a79e706_15 : Rule := ⟨.duty, "劳动合同应当具备以下条款：", ["用人单位的名称、住所和法定代表人或者主要负责人", "劳动者的姓名、住址和居民身份证或者其他有效身份证件号码", "劳动合同期限", "工作内容和工作地点", "工作时间和休息休假", "劳动报酬", "社会保险", "劳动保护、劳动条件和职业危害防护", "法律、法规规定应当纳入劳动合同的其他事项"]⟩
theorem rule_3d8c3a79e706_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_3d8c3a79e706_15.items[k]? = some s) (a : eligible e s) :
    review check_3d8c3a79e706_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3d8c3a79e706_15 e k s h a
example : tests check_3d8c3a79e706_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第九条（节选）　提请人大常委会审议的重大事项的议案或者报告应当包括以下主要内容：（一）该重大事项的基本情况和必要性、可行性说明；（二）该重大事项需要解决的问题和决策方案；（三）与该重大事项有关的法律、法规、规章、政策等依据；（四）与该重大事项有关的其他资料。
清单义务适用
-/
def check_f34db8474072_9 : Rule := ⟨.duty, "提请人大常委会审议的重大事项的议案或者报告应当包括以下主要内容：", ["该重大事项的基本情况和必要性、可行性说明", "该重大事项需要解决的问题和决策方案", "与该重大事项有关的法律、法规、规章、政策等依据", "与该重大事项有关的其他资料"]⟩
theorem rule_f34db8474072_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_f34db8474072_9.items[k]? = some s) (a : eligible e s) :
    review check_f34db8474072_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f34db8474072_9 e k s h a
example : tests check_f34db8474072_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第二十一条（节选）　地方金融组织应当依法规范经营，严守风险底线，禁止从事下列活动：（一）吸收公众存款或者变相吸收公众存款；（二）超出核准业务范围开展金融业务；（三）采用虚假、欺诈、隐瞒、引人误解等方式开展营销宣传；（四）涂改、倒卖、出租、出借经营许可证，或者以其他形式非法转让经营许可证；（五）非法受托投资、自营或者受托发放贷款；（六）以暴力、威胁或者其他非法手段进行债务催收；（七）法律法规和国家规定禁止从事的其他活动。
清单禁止适用
-/
def check_3654ed5b08b4_21 : Rule := ⟨.prohibition, "地方金融组织应当依法规范经营，严守风险底线，禁止从事下列活动：", ["吸收公众存款或者变相吸收公众存款", "超出核准业务范围开展金融业务", "采用虚假、欺诈、隐瞒、引人误解等方式开展营销宣传", "涂改、倒卖、出租、出借经营许可证，或者以其他形式非法转让经营许可证", "非法受托投资、自营或者受托发放贷款", "以暴力、威胁或者其他非法手段进行债务催收", "法律法规和国家规定禁止从事的其他活动"]⟩
theorem rule_3654ed5b08b4_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_3654ed5b08b4_21.items[k]? = some s) (a : eligible e s) :
    review check_3654ed5b08b4_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_3654ed5b08b4_21 e k s h a
example : tests check_3654ed5b08b4_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十五条（节选）　地方金融组织的业务活动已经形成重大金融风险的，省人民政府地方金融监督管理部门还可以采取下列措施：（一）依法扣押财物，查封场所、设施或者财物；（二）指导开展市场化重组；（三）法律法规规定可以采取的其他措施。
清单许可适用
-/
def check_3654ed5b08b4_35 : Rule := ⟨.option, "地方金融组织的业务活动已经形成重大金融风险的，省人民政府地方金融监督管理部门还可以采取下列措施：", ["依法扣押财物，查封场所、设施或者财物", "指导开展市场化重组", "法律法规规定可以采取的其他措施"]⟩
theorem rule_3654ed5b08b4_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_3654ed5b08b4_35.items[k]? = some s) (a : eligible e s) :
    review check_3654ed5b08b4_35 e (k+1) = resolve .option (e.acted s) :=
  applicable check_3654ed5b08b4_35 e k s h a
example : tests check_3654ed5b08b4_35 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十七条（节选）　申请城市公共汽电车客运经营许可应当符合下列条件并提交相应材料：（一）依法注册的企业法人；（二）有符合城市人民政府要求的运营资金、运营车辆、场站设施；（三）有相应的经营管理人员、驾驶员、调度员和其他从业人员；（四）有合理、可行的经营方案；（五）有健全的客运服务、安全管理等方面的运营管理制度。
清单义务适用
-/
def check_4f7b9d5e80c3_17 : Rule := ⟨.duty, "申请城市公共汽电车客运经营许可应当符合下列条件并提交相应材料：", ["依法注册的企业法人", "有符合城市人民政府要求的运营资金、运营车辆、场站设施", "有相应的经营管理人员、驾驶员、调度员和其他从业人员", "有合理、可行的经营方案", "有健全的客运服务、安全管理等方面的运营管理制度"]⟩
theorem rule_4f7b9d5e80c3_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f7b9d5e80c3_17.items[k]? = some s) (a : eligible e s) :
    review check_4f7b9d5e80c3_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f7b9d5e80c3_17 e k s h a
example : tests check_4f7b9d5e80c3_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三十五条（节选）　申请出租汽车客运经营资格应当符合下列条件并提交相应材料：（一）依法注册的企业法人；（二）有符合城市人民政府要求的运营资金、固定的经营场所、停车场地和经营方案；（三）有相应的管理机构、管理人员；（四）有健全的客运服务、安全管理等方面的运营管理制度。
清单义务适用
-/
def check_4f7b9d5e80c3_35 : Rule := ⟨.duty, "申请出租汽车客运经营资格应当符合下列条件并提交相应材料：", ["依法注册的企业法人", "有符合城市人民政府要求的运营资金、固定的经营场所、停车场地和经营方案", "有相应的管理机构、管理人员", "有健全的客运服务、安全管理等方面的运营管理制度"]⟩
theorem rule_4f7b9d5e80c3_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f7b9d5e80c3_35.items[k]? = some s) (a : eligible e s) :
    review check_4f7b9d5e80c3_35 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f7b9d5e80c3_35 e k s h a
example : tests check_4f7b9d5e80c3_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三十七条（节选）　企业和个人申请出租汽车运营许可应当符合下列条件并提交相应材料：（一）有符合有关标准和城市人民政府规定的车辆；（二）有符合本条例规定条件的驾驶员；（三）城市人民政府规定的其他条件。
清单义务适用
-/
def check_4f7b9d5e80c3_37 : Rule := ⟨.duty, "企业和个人申请出租汽车运营许可应当符合下列条件并提交相应材料：", ["有符合有关标准和城市人民政府规定的车辆", "有符合本条例规定条件的驾驶员", "城市人民政府规定的其他条件"]⟩
theorem rule_4f7b9d5e80c3_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f7b9d5e80c3_37.items[k]? = some s) (a : eligible e s) :
    review check_4f7b9d5e80c3_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f7b9d5e80c3_37 e k s h a
example : tests check_4f7b9d5e80c3_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四十七条（节选）　出租汽车驾驶员应当遵守下列规定：（一）随车携带出租汽车运营许可证件、驾驶员从业资格证和服务监督卡；（二）按照乘客要求或者合理的路线行驶，不得绕行；（三）按照规定使用计价器，不得私自改动、维修计价器和拆卸计价器铅封；（四）执行价格管理部门规定的收费标准，向乘客提供客运出租汽车专用票据；（五）按照规定合理使用服务标志。
清单义务适用
-/
def check_4f7b9d5e80c3_47 : Rule := ⟨.duty, "出租汽车驾驶员应当遵守下列规定：", ["随车携带出租汽车运营许可证件、驾驶员从业资格证和服务监督卡", "按照乘客要求或者合理的路线行驶，不得绕行", "按照规定使用计价器，不得私自改动、维修计价器和拆卸计价器铅封", "执行价格管理部门规定的收费标准，向乘客提供客运出租汽车专用票据", "按照规定合理使用服务标志"]⟩
theorem rule_4f7b9d5e80c3_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f7b9d5e80c3_47.items[k]? = some s) (a : eligible e s) :
    review check_4f7b9d5e80c3_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f7b9d5e80c3_47 e k s h a
example : tests check_4f7b9d5e80c3_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五条（节选）　多元化解纠纷应当遵循以下原则：（一）遵守法律法规，遵循公序良俗，坚持公平公正；（二）以人为本，尊重当事人意愿；（三）和解、调解优先，多方衔接联动，高效便民；（四）预防和化解相结合。
清单义务适用
-/
def check_7e9aa5386f95_5 : Rule := ⟨.duty, "多元化解纠纷应当遵循以下原则：", ["遵守法律法规，遵循公序良俗，坚持公平公正", "以人为本，尊重当事人意愿", "和解、调解优先，多方衔接联动，高效便民", "预防和化解相结合"]⟩
theorem rule_7e9aa5386f95_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e9aa5386f95_5.items[k]? = some s) (a : eligible e s) :
    review check_7e9aa5386f95_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7e9aa5386f95_5 e k s h a
example : tests check_7e9aa5386f95_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第六十九条（节选）　市场主体应当遵守公平竞争原则，不得实施下列侵害其他市场主体合法权益的行为：（一）使用非法手段获取其他市场主体的数据；（二）利用非法收集的其他市场主体数据提供替代性产品或者服务；（三）通过达成垄断协议、滥用在数据要素市场的支配地位、违法实施经营者集中等方式，排除、限制竞争；（四）法律法规禁止的其他行为。
清单禁止适用
-/
def check_d64efb7df639_69 : Rule := ⟨.prohibition, "市场主体应当遵守公平竞争原则，不得实施下列侵害其他市场主体合法权益的行为：", ["使用非法手段获取其他市场主体的数据", "利用非法收集的其他市场主体数据提供替代性产品或者服务", "通过达成垄断协议、滥用在数据要素市场的支配地位、违法实施经营者集中等方式，排除、限制竞争", "法律法规禁止的其他行为"]⟩
theorem rule_d64efb7df639_69 (e : Evidence) (k : Nat) (s : String)
    (h : check_d64efb7df639_69.items[k]? = some s) (a : eligible e s) :
    review check_d64efb7df639_69 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d64efb7df639_69 e k s h a
example : tests check_d64efb7df639_69 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十一条（节选）　宗教院校应当履行以下职责：（一）建立健全各项规章制度，落实各项办学措施；（二）加强对在校学生教育培养；（三）开展对宗教教职人员、宗教团体工作人员、宗教活动场所管理组织成员的宗教教育培训和学术研究；（四）维护正常的办学秩序，保障教职员工和学生的合法权益。
清单义务适用
-/
def check_60fdad97aa85_11 : Rule := ⟨.duty, "宗教院校应当履行以下职责：", ["建立健全各项规章制度，落实各项办学措施", "加强对在校学生教育培养", "开展对宗教教职人员、宗教团体工作人员、宗教活动场所管理组织成员的宗教教育培训和学术研究", "维护正常的办学秩序，保障教职员工和学生的合法权益"]⟩
theorem rule_60fdad97aa85_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_60fdad97aa85_11.items[k]? = some s) (a : eligible e s) :
    review check_60fdad97aa85_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_60fdad97aa85_11 e k s h a
example : tests check_60fdad97aa85_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十九条（节选）　居民会议行使下列职权：（一）听取并审议居民委员会的工作报告和财务收支情况的报告，监督居民委员会的工作；（二）讨论、决定涉及本居住地区全体居民利益的公共事务、公益事业、发展规划和其他重要问题；（三）撤换和补选居民委员会成员；（四）制定和修改居民公约。
清单职权适用
-/
def check_7c539404dc9a_19 : Rule := ⟨.power, "居民会议行使下列职权：", ["听取并审议居民委员会的工作报告和财务收支情况的报告，监督居民委员会的工作", "讨论、决定涉及本居住地区全体居民利益的公共事务、公益事业、发展规划和其他重要问题", "撤换和补选居民委员会成员", "制定和修改居民公约"]⟩
theorem rule_7c539404dc9a_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c539404dc9a_19.items[k]? = some s) (a : eligible e s) :
    review check_7c539404dc9a_19 e (k+1) = resolve .power (e.acted s) :=
  applicable check_7c539404dc9a_19 e k s h a
example : tests check_7c539404dc9a_19 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十八条（节选）　县级以上人民政府管理矿山企业的主管部门对矿山安全工作行使下列管理职责：（一）组织矿山企业和个体采矿者贯彻矿山安全法律、法规，并检查执行情况；（二）审查批准矿山建设工程安全设施的设计；（三）负责矿山建设工程安全设施的竣工验收；（四）组织矿长和矿山安全工作人员的培训工作；（五）参加调查和处理重大矿山事故；（六）法律、行政法规规定的其他管理职责。
清单职责适用
-/
def check_6661b50fcd3a_28 : Rule := ⟨.responsibility, "县级以上人民政府管理矿山企业的主管部门对矿山安全工作行使下列管理职责：", ["组织矿山企业和个体采矿者贯彻矿山安全法律、法规，并检查执行情况", "审查批准矿山建设工程安全设施的设计", "负责矿山建设工程安全设施的竣工验收", "组织矿长和矿山安全工作人员的培训工作", "参加调查和处理重大矿山事故", "法律、行政法规规定的其他管理职责"]⟩
theorem rule_6661b50fcd3a_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_6661b50fcd3a_28.items[k]? = some s) (a : eligible e s) :
    review check_6661b50fcd3a_28 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_6661b50fcd3a_28 e k s h a
example : tests check_6661b50fcd3a_28 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十九条（节选）　县级以上人民政府劳动行政部门在矿山安全工作方面行使下列职责：（一）依照有关规定制定矿山安全的规范和地方标准；（二）组织和指导矿山安全法律、法规的宣传教育和培训；（三）制定矿山安全工作计划和管理目标；（四）统计报告矿山伤亡事故，进行综合分析；（五）综合协调指导矿山安全工作；（六）法律、法规规定的其他职责。
清单职责适用
-/
def check_6661b50fcd3a_29 : Rule := ⟨.responsibility, "县级以上人民政府劳动行政部门在矿山安全工作方面行使下列职责：", ["依照有关规定制定矿山安全的规范和地方标准", "组织和指导矿山安全法律、法规的宣传教育和培训", "制定矿山安全工作计划和管理目标", "统计报告矿山伤亡事故，进行综合分析", "综合协调指导矿山安全工作", "法律、法规规定的其他职责"]⟩
theorem rule_6661b50fcd3a_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_6661b50fcd3a_29.items[k]? = some s) (a : eligible e s) :
    review check_6661b50fcd3a_29 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_6661b50fcd3a_29 e k s h a
example : tests check_6661b50fcd3a_29 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第四条（节选）　家庭教育应当符合以下要求：（一）尊重未成年人身心发展规律和个体差异；（二）尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益；（三）遵循家庭教育特点，贯彻科学的家庭教育理念和方法；（四）家庭教育、学校教育、社会教育紧密结合、协调一致；（五）结合实际情况采取灵活多样的措施。
清单义务适用
-/
def check_2c2c9f7ed72f_4 : Rule := ⟨.duty, "家庭教育应当符合以下要求：", ["尊重未成年人身心发展规律和个体差异", "尊重未成年人人格尊严，保护未成年人隐私权和个人信息，保障未成年人合法权益", "遵循家庭教育特点，贯彻科学的家庭教育理念和方法", "家庭教育、学校教育、社会教育紧密结合、协调一致", "结合实际情况采取灵活多样的措施"]⟩
theorem rule_2c2c9f7ed72f_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_2c2c9f7ed72f_4.items[k]? = some s) (a : eligible e s) :
    review check_2c2c9f7ed72f_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2c2c9f7ed72f_4 e k s h a
example : tests check_2c2c9f7ed72f_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十六条（节选）　教育部门应当履行下列职责：（一）指导和督促中小学校、幼儿园将家庭教育指导服务纳入工作计划，作为教师业务培训的内容；（二）指导和督促中小学校、幼儿园统筹利用教育资源，通过家长学校等多种方式，定期开展公益性家庭教育指导服务和实践活动；（三）指导和督促中小学校、幼儿园加强未成年人心理健康教育，建立早期发现和预警机制；（四）依法承担其他家庭教育工作日常事务。
清单义务适用
-/
def check_2c2c9f7ed72f_16 : Rule := ⟨.duty, "教育部门应当履行下列职责：", ["指导和督促中小学校、幼儿园将家庭教育指导服务纳入工作计划，作为教师业务培训的内容", "指导和督促中小学校、幼儿园统筹利用教育资源，通过家长学校等多种方式，定期开展公益性家庭教育指导服务和实践活动", "指导和督促中小学校、幼儿园加强未成年人心理健康教育，建立早期发现和预警机制", "依法承担其他家庭教育工作日常事务"]⟩
theorem rule_2c2c9f7ed72f_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_2c2c9f7ed72f_16.items[k]? = some s) (a : eligible e s) :
    review check_2c2c9f7ed72f_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2c2c9f7ed72f_16 e k s h a
example : tests check_2c2c9f7ed72f_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十六条（节选）　编制勘察设计文件应当遵循下列依据：（一）建设工程项目批准文件；（二）勘察设计需要的基础资料；（三）工程建设强制性标准；（四）国家、省规定的建设工程勘察设计文件编制深度要求。
清单义务适用
-/
def check_35b941641280_16 : Rule := ⟨.duty, "编制勘察设计文件应当遵循下列依据：", ["建设工程项目批准文件", "勘察设计需要的基础资料", "工程建设强制性标准", "国家、省规定的建设工程勘察设计文件编制深度要求"]⟩
theorem rule_35b941641280_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_35b941641280_16.items[k]? = some s) (a : eligible e s) :
    review check_35b941641280_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_35b941641280_16 e k s h a
example : tests check_35b941641280_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第九条（节选）　县级以上人民政府科学技术行政部门负责以下工作：（一）宣传和贯彻国家、省有关技术市场法律、法规、规章和政策；（二）组织、协调重大技术交易活动；（三）技术市场统计、分析和信息发布；（四）技术合同认定登记；（五）技术市场的管理和服务人员的业务培训；（六）技术市场交易活动的检查、监督和指导；（七）依法查处技术交易和技术交易服务中的违法行为；（八）技术市场的其他工作。
清单职责适用
-/
def check_aa89eb196cb2_9 : Rule := ⟨.responsibility, "县级以上人民政府科学技术行政部门负责以下工作：", ["宣传和贯彻国家、省有关技术市场法律、法规、规章和政策", "组织、协调重大技术交易活动", "技术市场统计、分析和信息发布", "技术合同认定登记", "技术市场的管理和服务人员的业务培训", "技术市场交易活动的检查、监督和指导", "依法查处技术交易和技术交易服务中的违法行为", "技术市场的其他工作"]⟩
theorem rule_aa89eb196cb2_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa89eb196cb2_9.items[k]? = some s) (a : eligible e s) :
    review check_aa89eb196cb2_9 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_aa89eb196cb2_9 e k s h a
example : tests check_aa89eb196cb2_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十二条（节选）　村镇总体规划应当确定以下主要内容：（一）乡（镇）行政区域内的村镇体系；（二）村镇的位置、性质、规模与发展方向；（三）村镇交通、供水、供电、邮电、商业、文化教育、医疗卫生等设施的配置；（四）主要非农业生产用地的分布；（五）乡（镇）行政区域内主要公共建筑的配置；（六）相关的防灾、环境保护、绿化等专业设施建设规划。
清单义务适用
-/
def check_19385eb33238_12 : Rule := ⟨.duty, "村镇总体规划应当确定以下主要内容：", ["乡（镇）行政区域内的村镇体系", "村镇的位置、性质、规模与发展方向", "村镇交通、供水、供电、邮电、商业、文化教育、医疗卫生等设施的配置", "主要非农业生产用地的分布", "乡（镇）行政区域内主要公共建筑的配置", "相关的防灾、环境保护、绿化等专业设施建设规划"]⟩
theorem rule_19385eb33238_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_19385eb33238_12.items[k]? = some s) (a : eligible e s) :
    review check_19385eb33238_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_19385eb33238_12 e k s h a
example : tests check_19385eb33238_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第十五条（节选）　乡（镇）人民政府在报送村镇规划时，应当向县级人民政府报送下列文件：（一）送审报告；（二）规划图、现状分析图；（三）规划说明书。
清单义务适用
-/
def check_19385eb33238_15 : Rule := ⟨.duty, "乡（镇）人民政府在报送村镇规划时，应当向县级人民政府报送下列文件：", ["送审报告", "规划图、现状分析图", "规划说明书"]⟩
theorem rule_19385eb33238_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_19385eb33238_15.items[k]? = some s) (a : eligible e s) :
    review check_19385eb33238_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_19385eb33238_15 e k s h a
example : tests check_19385eb33238_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第十八条（节选）　审定主要林木品种的，应当符合以下条件：（一）经区域试验证实，在一定区域内生产上有较高使用价值、性状优良的林木品种；（二）优良种源区的优良林分或者良种基地生产的种子；（三）有特殊使用价值的种源、家系、无性系、品种；（四）引种驯化成功的树种及其优良种源、家系、无性系、品种。
清单义务适用
-/
def check_5ef15016643f_18 : Rule := ⟨.duty, "审定主要林木品种的，应当符合以下条件：", ["经区域试验证实，在一定区域内生产上有较高使用价值、性状优良的林木品种", "优良种源区的优良林分或者良种基地生产的种子", "有特殊使用价值的种源、家系、无性系、品种", "引种驯化成功的树种及其优良种源、家系、无性系、品种"]⟩
theorem rule_5ef15016643f_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_5ef15016643f_18.items[k]? = some s) (a : eligible e s) :
    review check_5ef15016643f_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5ef15016643f_18 e k s h a
example : tests check_5ef15016643f_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第十九条（节选）　申请主要林木品种审定的单位或者个人，应当向省林木品种审定委员会提交下列资料：（一）主要林木品种审定申请表；（二）林木品种选育或者引种驯化报告；（三）林木品种特征的图像资料或者图谱；（四）法律、法规规定的其他资料。
清单义务适用
-/
def check_5ef15016643f_19 : Rule := ⟨.duty, "申请主要林木品种审定的单位或者个人，应当向省林木品种审定委员会提交下列资料：", ["主要林木品种审定申请表", "林木品种选育或者引种驯化报告", "林木品种特征的图像资料或者图谱", "法律、法规规定的其他资料"]⟩
theorem rule_5ef15016643f_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_5ef15016643f_19.items[k]? = some s) (a : eligible e s) :
    review check_5ef15016643f_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5ef15016643f_19 e k s h a
example : tests check_5ef15016643f_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十二条（节选）　消费者协会应当依法履行下列公益性职责：（一）宣传保护消费者合法权益的法律、法规，开展消费知识教育，向消费者提供消费信息和咨询服务，引导文明、健康、节约资源和保护生态环境的消费方式；（二）参与制定有关消费者权益的地方性法规、地方政府规章和地方标准；（三）对商品和服务的质量、价格、售后服务以及消费者的意见进行调查、分析和比较试验，参与有关行政部门对商品和服务的监督、检查；（四）就有关消费者合法权益的问题，向各级人民政府、有关行政部门、经营者、行业协会反映、查询，提出建议；（五）受理消费者的投诉，对投诉事项进行调查、调解，或者提出意见转送有关行政部门和单位处理；（六）就损害消费者合法权益的行为，支持受损害的消费者申请仲裁、提起诉讼；（七）对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评、劝谕；（八）组织由消费者、经营者、行业协会、专业机构、相关部门等多方参加的协调会，研究解决涉及消费者合法权益的突发情况；（九）受理投诉事项涉及商品和服务质量问题的，可以委托具备资质、资格的检测鉴定机构和人员检测鉴定；（十）参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会，并发表独立意见；（十一）推动跨境消费争议解决，促进信息互通共享；（十二）法律法规规定的其他公益性职能。
清单义务适用
-/
def check_e9cd50e8c94a_52 : Rule := ⟨.duty, "消费者协会应当依法履行下列公益性职责：", ["宣传保护消费者合法权益的法律、法规，开展消费知识教育，向消费者提供消费信息和咨询服务，引导文明、健康、节约资源和保护生态环境的消费方式", "参与制定有关消费者权益的地方性法规、地方政府规章和地方标准", "对商品和服务的质量、价格、售后服务以及消费者的意见进行调查、分析和比较试验，参与有关行政部门对商品和服务的监督、检查", "就有关消费者合法权益的问题，向各级人民政府、有关行政部门、经营者、行业协会反映、查询，提出建议", "受理消费者的投诉，对投诉事项进行调查、调解，或者提出意见转送有关行政部门和单位处理", "就损害消费者合法权益的行为，支持受损害的消费者申请仲裁、提起诉讼", "对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评、劝谕", "组织由消费者、经营者、行业协会、专业机构、相关部门等多方参加的协调会，研究解决涉及消费者合法权益的突发情况", "受理投诉事项涉及商品和服务质量问题的，可以委托具备资质、资格的检测鉴定机构和人员检测鉴定", "参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会，并发表独立意见", "推动跨境消费争议解决，促进信息互通共享", "法律法规规定的其他公益性职能"]⟩
theorem rule_e9cd50e8c94a_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_e9cd50e8c94a_52.items[k]? = some s) (a : eligible e s) :
    review check_e9cd50e8c94a_52 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e9cd50e8c94a_52 e k s h a
example : tests check_e9cd50e8c94a_52 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第四十七条（节选）　业主委员会应当向业主公开下列情况和资料：（一）业主大会议事规则、管理规约；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）专项维修资金的筹集、使用情况；（五）业主大会和业主委员会工作经费的收支情况；（六）其他应当向业主公开的情况和资料。
清单义务适用
-/
def check_98bb4f2a7df6_47 : Rule := ⟨.duty, "业主委员会应当向业主公开下列情况和资料：", ["业主大会议事规则、管理规约", "业主大会和业主委员会的决定", "物业服务合同", "专项维修资金的筹集、使用情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_98bb4f2a7df6_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_98bb4f2a7df6_47.items[k]? = some s) (a : eligible e s) :
    review check_98bb4f2a7df6_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_98bb4f2a7df6_47 e k s h a
example : tests check_98bb4f2a7df6_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十九条（节选）　在杆塔、拉线基础的上述距离范围外进行取土、堆物、打桩、钻探、开挖活动时，应当遵守下列规定：（一）预留出通往杆塔、拉线基础供巡视和检修人员、车辆通行的道路；（二）不得影响基础的稳定，从事可能引起基础周围土壤、砂石滑坡活动的单位或者个人应当负责修筑护坡加固；（三）不得损坏电力设施接地装置或改变其埋设深度。
清单义务适用
-/
def check_d70b7ebaa6e2_19 : Rule := ⟨.duty, "在杆塔、拉线基础的上述距离范围外进行取土、堆物、打桩、钻探、开挖活动时，应当遵守下列规定：", ["预留出通往杆塔、拉线基础供巡视和检修人员、车辆通行的道路", "不得影响基础的稳定，从事可能引起基础周围土壤、砂石滑坡活动的单位或者个人应当负责修筑护坡加固", "不得损坏电力设施接地装置或改变其埋设深度"]⟩
theorem rule_d70b7ebaa6e2_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_d70b7ebaa6e2_19.items[k]? = some s) (a : eligible e s) :
    review check_d70b7ebaa6e2_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d70b7ebaa6e2_19 e k s h a
example : tests check_d70b7ebaa6e2_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四十条（节选）　应当具备以下内容：（一）发包方、承包方的名称，发包方负责人和承包方代表姓名；（二）承包草原的坐落、面积、质量等级；（三）承包期限和起止日期；（四）承包草原用途；（五）发包方和承包方的权利和义务；（六）草原承包费；（七）解除草原承包合同的条件；（八）违约责任；（九）当事人双方协商约定的其他内容。
清单义务适用
-/
def check_85509be71e2d_40 : Rule := ⟨.duty, "应当具备以下内容：", ["发包方、承包方的名称，发包方负责人和承包方代表姓名", "承包草原的坐落、面积、质量等级", "承包期限和起止日期", "承包草原用途", "发包方和承包方的权利和义务", "草原承包费", "解除草原承包合同的条件", "违约责任", "当事人双方协商约定的其他内容"]⟩
theorem rule_85509be71e2d_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_85509be71e2d_40.items[k]? = some s) (a : eligible e s) :
    review check_85509be71e2d_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_85509be71e2d_40 e k s h a
example : tests check_85509be71e2d_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第二十六条（节选）　申请食品小作坊、小餐饮店、小食杂店登记证，应当向所在地的县级人民政府市场监督管理部门及其派出机构提交下列材料：（一）登记申请书；（二）经营者身份证明；（三）生产加工或者经营场所平面图；（四）法律、法规规定的其他材料。
清单义务适用
-/
def check_3ca79ad0afe8_26 : Rule := ⟨.duty, "申请食品小作坊、小餐饮店、小食杂店登记证，应当向所在地的县级人民政府市场监督管理部门及其派出机构提交下列材料：", ["登记申请书", "经营者身份证明", "生产加工或者经营场所平面图", "法律、法规规定的其他材料"]⟩
theorem rule_3ca79ad0afe8_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_3ca79ad0afe8_26.items[k]? = some s) (a : eligible e s) :
    review check_3ca79ad0afe8_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3ca79ad0afe8_26 e k s h a
example : tests check_3ca79ad0afe8_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十条（节选）　管委会行使下列职权：（一）实行开发区内的行政管理，并依据法律、法规和有关规定制定开发区的各项行政管理规定；（二）编制开发区的总体规划和经济、社会发展计划，经批准后组织实施；（三）负责开发区内土地的规划、征用和开发，管理城市建设；（四）按照国家和省规定的权限，审批或审核在开发区内的投资项目；（五）依法管理开发区的财政、国有资产、税收、金融、劳动人事和工商行政；（六）按照国家规定，管理开发区内的进出口业务；（七）按照国家规定，处理开发区内的涉外事务；（八）兴办和管理开发区的各项公益事业；（九）对开发区内的企业、事业单位依法进行监督；（十）管理、协调、监督市政府各部门设在开发区的分支机构的工作；（十一）上级政府授予的其他职权。
清单职权适用
-/
def check_5cb5a7048bcc_10 : Rule := ⟨.power, "管委会行使下列职权：", ["实行开发区内的行政管理，并依据法律、法规和有关规定制定开发区的各项行政管理规定", "编制开发区的总体规划和经济、社会发展计划，经批准后组织实施", "负责开发区内土地的规划、征用和开发，管理城市建设", "按照国家和省规定的权限，审批或审核在开发区内的投资项目", "依法管理开发区的财政、国有资产、税收、金融、劳动人事和工商行政", "按照国家规定，管理开发区内的进出口业务", "按照国家规定，处理开发区内的涉外事务", "兴办和管理开发区的各项公益事业", "对开发区内的企业、事业单位依法进行监督", "管理、协调、监督市政府各部门设在开发区的分支机构的工作", "上级政府授予的其他职权"]⟩
theorem rule_5cb5a7048bcc_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_5cb5a7048bcc_10.items[k]? = some s) (a : eligible e s) :
    review check_5cb5a7048bcc_10 e (k+1) = resolve .power (e.acted s) :=
  applicable check_5cb5a7048bcc_10 e k s h a
example : tests check_5cb5a7048bcc_10 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十四条（节选）　在开发区投资和经营可以采取下列方式：（一）中外合资经营；（二）中外合作经营；（三）外资经营；（四）国内独立经营和国内联合经营；（五）来料加工、来样加工、来件装配和补偿贸易；（六）租赁；（七）法律、法规允许的其他方式。
清单许可适用
-/
def check_5cb5a7048bcc_14 : Rule := ⟨.option, "在开发区投资和经营可以采取下列方式：", ["中外合资经营", "中外合作经营", "外资经营", "国内独立经营和国内联合经营", "来料加工、来样加工、来件装配和补偿贸易", "租赁", "法律、法规允许的其他方式"]⟩
theorem rule_5cb5a7048bcc_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_5cb5a7048bcc_14.items[k]? = some s) (a : eligible e s) :
    review check_5cb5a7048bcc_14 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5cb5a7048bcc_14 e k s h a
example : tests check_5cb5a7048bcc_14 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
