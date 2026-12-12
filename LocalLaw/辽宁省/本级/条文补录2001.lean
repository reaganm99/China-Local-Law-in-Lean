import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第三十三条（节选）　专利服务机构及其执业人员不得从事下列活动：（一）以不正当手段招揽业务；（二）出具虚假报告；（三）与当事人串通牟取不正当利益；（四）未经当事人同意披露其商业秘密；（五）损害当事人合法权益或者公共利益的其他行为。
清单禁止适用
-/
def check_c68baed0e66b_33 : Rule := ⟨.prohibition, "专利服务机构及其执业人员不得从事下列活动：", ["以不正当手段招揽业务", "出具虚假报告", "与当事人串通牟取不正当利益", "未经当事人同意披露其商业秘密", "损害当事人合法权益或者公共利益的其他行为"]⟩
theorem rule_c68baed0e66b_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_c68baed0e66b_33.items[k]? = some s) (a : eligible e s) :
    review check_c68baed0e66b_33 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_c68baed0e66b_33 e k s h a
example : tests check_c68baed0e66b_33 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十五条（节选）　任何单位和个人不得从事下列活动：（一）侵占、拆除、损毁以及擅自动用工程设施；（二）擅自在工程输变电线路上搭接线路；（三）移动、覆盖、涂改、损毁界桩、标识牌等保护标志和安全警示标志；（四）在设有禁行标志的输水隧洞、地下输水管道上方地面，超限行驶车辆；（五）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_16a55e2d1ea0_15 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列活动：", ["侵占、拆除、损毁以及擅自动用工程设施", "擅自在工程输变电线路上搭接线路", "移动、覆盖、涂改、损毁界桩、标识牌等保护标志和安全警示标志", "在设有禁行标志的输水隧洞、地下输水管道上方地面，超限行驶车辆", "法律、法规禁止的其他行为"]⟩
theorem rule_16a55e2d1ea0_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_16a55e2d1ea0_15.items[k]? = some s) (a : eligible e s) :
    review check_16a55e2d1ea0_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_16a55e2d1ea0_15 e k s h a
example : tests check_16a55e2d1ea0_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第五条（节选）　乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议本级人民代表大会主席团的工作报告；（九）听取和审议乡、镇人民政府的工作报告；（十）撤销乡、镇人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_645dd113abd4_5 : Rule := ⟨.power, "乡、镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议本级人民代表大会主席团的工作报告", "听取和审议乡、镇人民政府的工作报告", "撤销乡、镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_645dd113abd4_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_645dd113abd4_5.items[k]? = some s) (a : eligible e s) :
    review check_645dd113abd4_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_645dd113abd4_5 e k s h a
example : tests check_645dd113abd4_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十六条（节选）　双方协商代表履行以下职责：（一）拟定协商议题；（二）收集、整理与协商有关的情况和资料；（三）如实提供与协商有关的情况和资料；（四）参加工资集体协商；（五）及时公布协商结果并接受询问；（六）参加协商争议的处理；（七）监督工资专项集体合同的履行；（八）保守商业秘密；（九）法律、法规和规章规定的其他职责。
清单职责适用
-/
def check_872e9c994410_16 : Rule := ⟨.responsibility, "双方协商代表履行以下职责：", ["拟定协商议题", "收集、整理与协商有关的情况和资料", "如实提供与协商有关的情况和资料", "参加工资集体协商", "及时公布协商结果并接受询问", "参加协商争议的处理", "监督工资专项集体合同的履行", "保守商业秘密", "法律、法规和规章规定的其他职责"]⟩
theorem rule_872e9c994410_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_872e9c994410_16.items[k]? = some s) (a : eligible e s) :
    review check_872e9c994410_16 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_872e9c994410_16 e k s h a
example : tests check_872e9c994410_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十五条（节选）　区域性、行业性职工代表大会行使下列职权：（一）听取本区域、行业年度发展与集体合同签订、履行情况的报告，并提出意见和建议；（二）审议通过区域性、行业性集体合同和专项集体合同草案；（三）法律、法规规定的其他职权。
清单职权适用
-/
def check_4b53a8c74d37_15 : Rule := ⟨.power, "区域性、行业性职工代表大会行使下列职权：", ["听取本区域、行业年度发展与集体合同签订、履行情况的报告，并提出意见和建议", "审议通过区域性、行业性集体合同和专项集体合同草案", "法律、法规规定的其他职权"]⟩
theorem rule_4b53a8c74d37_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b53a8c74d37_15.items[k]? = some s) (a : eligible e s) :
    review check_4b53a8c74d37_15 e (k+1) = resolve .power (e.acted s) :=
  applicable check_4b53a8c74d37_15 e k s h a
example : tests check_4b53a8c74d37_15 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十条（节选）　应聘辅警应当具备下列基本条件：（一）具有中华人民共和国国籍；（二）拥护中华人民共和国宪法，遵守法律法规；（三）具有良好的政治素质和道德品行；（四）符合国家和本省规定的年龄和学历要求；（五）具有国家和本省规定的履行岗位职责所需的工作能力、专业资质或者专门技能；（六）具备正常履行职责的身体条件和心理素质；（七）法律、法规规定的其他条件。
清单义务适用
-/
def check_5a79a9060513_10 : Rule := ⟨.duty, "应聘辅警应当具备下列基本条件：", ["具有中华人民共和国国籍", "拥护中华人民共和国宪法，遵守法律法规", "具有良好的政治素质和道德品行", "符合国家和本省规定的年龄和学历要求", "具有国家和本省规定的履行岗位职责所需的工作能力、专业资质或者专门技能", "具备正常履行职责的身体条件和心理素质", "法律、法规规定的其他条件"]⟩
theorem rule_5a79a9060513_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a79a9060513_10.items[k]? = some s) (a : eligible e s) :
    review check_5a79a9060513_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5a79a9060513_10 e k s h a
example : tests check_5a79a9060513_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十四条（节选）　动物诊疗单位应当具备下列执业条件：（一）具有执业兽医3人以上；（二）具有固定的营业地点，并应距动物饲养、交易场所1000米以上，不影响居民正常生活；（三）具有国家和省规定的与动物诊疗活动相适应的场所、设施和各项管理制度及措施。
清单义务适用
-/
def check_dd716b4fb974_14 : Rule := ⟨.duty, "动物诊疗单位应当具备下列执业条件：", ["具有执业兽医3人以上", "具有固定的营业地点，并应距动物饲养、交易场所1000米以上，不影响居民正常生活", "具有国家和省规定的与动物诊疗活动相适应的场所、设施和各项管理制度及措施"]⟩
theorem rule_dd716b4fb974_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_dd716b4fb974_14.items[k]? = some s) (a : eligible e s) :
    review check_dd716b4fb974_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dd716b4fb974_14 e k s h a
example : tests check_dd716b4fb974_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十条（节选）　农作物种质资源保护单位应当开展下列种质资源保护与利用工作：（一）建立健全农作物种质资源收集、登记、保存、鉴定、评价、更新、交流和共享利用的管理制度，并组织实施；（二）加强农作物种质资源保护基础理论、关键技术研究，开展种质资源鉴定、评价，发掘优异基因；（三）加强农作物种质资源相关专业技术培训，强化技术支撑，稳定壮大专业人才队伍。
清单义务适用
-/
def check_84f422e01734_10 : Rule := ⟨.duty, "农作物种质资源保护单位应当开展下列种质资源保护与利用工作：", ["建立健全农作物种质资源收集、登记、保存、鉴定、评价、更新、交流和共享利用的管理制度，并组织实施", "加强农作物种质资源保护基础理论、关键技术研究，开展种质资源鉴定、评价，发掘优异基因", "加强农作物种质资源相关专业技术培训，强化技术支撑，稳定壮大专业人才队伍"]⟩
theorem rule_84f422e01734_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_84f422e01734_10.items[k]? = some s) (a : eligible e s) :
    review check_84f422e01734_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_84f422e01734_10 e k s h a
example : tests check_84f422e01734_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十一条（节选）　开展城市更新活动，应当遵守以下要求：（一）促进城市留白、留璞、增绿，扩大城市绿色生态空间，推动城市可持续发展；（二）推行绿色低碳的生产生活方式和城市建设运营模式；（三）优先对市政基础设施、公共服务设施等进行提升和改造，推进综合管廊、公共充电桩等新型集约化基础设施建设；（四）按照绿色建筑相关标准进行绿色建筑建设和既有建筑绿色改造，制定绿色低碳激励措施，推动绿色建筑规模化发展，建设绿色生态城区；（五）落实海绵城市建设理念，综合采取措施，增强防洪排涝能力；（六）对地上地下空间进行综合统筹和一体化提升改造，提高城市空间资源利用效率；（七）统筹协调供水、供气、供热、供电、排水、网络通信等工程的新建、改造，避免同一地段反复施工；（八）推进基于数字化、网络化、智能化的新型城市基础设施建设，推动城市建设和治理全面数字化转型；（九）通过对既有建筑、公共空间进行更新，持续改善建筑功能和提升生活环境品质；（十）按照公园城市建设要求，完善城市公园体系，全面提升城市生态环境品质；（十一）加强公共停车场（库）建设，推进轨道交通场站与周边地区一体化更新建设；（十二）尊重城市发展历史，有效保护和合理利用历史文化资源；（十三）国家和本省规定的其他要求。
清单义务适用
-/
def check_5989b6e871b5_11 : Rule := ⟨.duty, "开展城市更新活动，应当遵守以下要求：", ["促进城市留白、留璞、增绿，扩大城市绿色生态空间，推动城市可持续发展", "推行绿色低碳的生产生活方式和城市建设运营模式", "优先对市政基础设施、公共服务设施等进行提升和改造，推进综合管廊、公共充电桩等新型集约化基础设施建设", "按照绿色建筑相关标准进行绿色建筑建设和既有建筑绿色改造，制定绿色低碳激励措施，推动绿色建筑规模化发展，建设绿色生态城区", "落实海绵城市建设理念，综合采取措施，增强防洪排涝能力", "对地上地下空间进行综合统筹和一体化提升改造，提高城市空间资源利用效率", "统筹协调供水、供气、供热、供电、排水、网络通信等工程的新建、改造，避免同一地段反复施工", "推进基于数字化、网络化、智能化的新型城市基础设施建设，推动城市建设和治理全面数字化转型", "通过对既有建筑、公共空间进行更新，持续改善建筑功能和提升生活环境品质", "按照公园城市建设要求，完善城市公园体系，全面提升城市生态环境品质", "加强公共停车场（库）建设，推进轨道交通场站与周边地区一体化更新建设", "尊重城市发展历史，有效保护和合理利用历史文化资源", "国家和本省规定的其他要求"]⟩
theorem rule_5989b6e871b5_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_5989b6e871b5_11.items[k]? = some s) (a : eligible e s) :
    review check_5989b6e871b5_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5989b6e871b5_11 e k s h a
example : tests check_5989b6e871b5_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十五条（节选）　数据处理市场主体应当遵守公平竞争原则，不得实施下列侵害其他市场主体合法权益的行为：（一）使用非法手段获取其他市场主体的数据；（二）利用非法收集的其他市场主体数据提供替代性产品或者服务；（三）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_7cf02a14d973_35 : Rule := ⟨.prohibition, "数据处理市场主体应当遵守公平竞争原则，不得实施下列侵害其他市场主体合法权益的行为：", ["使用非法手段获取其他市场主体的数据", "利用非法收集的其他市场主体数据提供替代性产品或者服务", "法律、法规禁止的其他行为"]⟩
theorem rule_7cf02a14d973_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_7cf02a14d973_35.items[k]? = some s) (a : eligible e s) :
    review check_7cf02a14d973_35 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_7cf02a14d973_35 e k s h a
example : tests check_7cf02a14d973_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十七条（节选）　省、市人民政府应当采取下列措施减少机动车排气污染：（一）提升车用燃油质量；（二）推广使用节能环保型、新能源机动车；（三）逐步淘汰高油耗、高排放机动车；（四）其他减少机动车排气污染的措施。
清单义务适用
-/
def check_c35d5f74b45e_37 : Rule := ⟨.duty, "省、市人民政府应当采取下列措施减少机动车排气污染：", ["提升车用燃油质量", "推广使用节能环保型、新能源机动车", "逐步淘汰高油耗、高排放机动车", "其他减少机动车排气污染的措施"]⟩
theorem rule_c35d5f74b45e_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_c35d5f74b45e_37.items[k]? = some s) (a : eligible e s) :
    review check_c35d5f74b45e_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c35d5f74b45e_37 e k s h a
example : tests check_c35d5f74b45e_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十三条（节选）　道路与管线施工，除遵守本条例第四十二条的规定外，还应当遵守下列防尘规定：（一）施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施；（二）对已回填后的沟槽，应当采取洒水、覆盖等措施；（三）使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水。
清单义务适用
-/
def check_c35d5f74b45e_43 : Rule := ⟨.duty, "道路与管线施工，除遵守本条例第四十二条的规定外，还应当遵守下列防尘规定：", ["施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施", "对已回填后的沟槽，应当采取洒水、覆盖等措施", "使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水"]⟩
theorem rule_c35d5f74b45e_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_c35d5f74b45e_43.items[k]? = some s) (a : eligible e s) :
    review check_c35d5f74b45e_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c35d5f74b45e_43 e k s h a
example : tests check_c35d5f74b45e_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十六条（节选）　矿山、码头、填埋场和消纳场应当实行分区作业，堆放易产生扬尘物料的，应当遵守下列防尘规定：（一）场坪、路面应当进行硬化处理，并保持路面整洁；（二）周边应当配备高于堆存物料的围挡、防风抑尘网等设施，大型堆场应当配置车辆清洗专用设施；（三）对物料应当采取相应的覆盖、喷淋等防风抑尘措施；（四）露天装卸物料应当采取洒水、喷淋等抑尘措施，密闭输送物料应当在装卸处配备吸尘、喷淋等设施。
清单义务适用
-/
def check_c35d5f74b45e_46 : Rule := ⟨.duty, "矿山、码头、填埋场和消纳场应当实行分区作业，堆放易产生扬尘物料的，应当遵守下列防尘规定：", ["场坪、路面应当进行硬化处理，并保持路面整洁", "周边应当配备高于堆存物料的围挡、防风抑尘网等设施，大型堆场应当配置车辆清洗专用设施", "对物料应当采取相应的覆盖、喷淋等防风抑尘措施", "露天装卸物料应当采取洒水、喷淋等抑尘措施，密闭输送物料应当在装卸处配备吸尘、喷淋等设施"]⟩
theorem rule_c35d5f74b45e_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_c35d5f74b45e_46.items[k]? = some s) (a : eligible e s) :
    review check_c35d5f74b45e_46 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c35d5f74b45e_46 e k s h a
example : tests check_c35d5f74b45e_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十七条（节选）　道路保洁作业应当遵守下列防尘规定：（一）城市主要道路、广场、停车场和其他公共场所，推行清洁动力机械化清扫等低尘作业方式；（二）采用人工方式清扫道路的，应当符合市容环境卫生作业规范；（三）路面破损的，应当采取防尘措施，及时修复；（四）下水管道的清疏污泥应当在当日清运，不得在道路上堆积。
清单义务适用
-/
def check_c35d5f74b45e_47 : Rule := ⟨.duty, "道路保洁作业应当遵守下列防尘规定：", ["城市主要道路、广场、停车场和其他公共场所，推行清洁动力机械化清扫等低尘作业方式", "采用人工方式清扫道路的，应当符合市容环境卫生作业规范", "路面破损的，应当采取防尘措施，及时修复", "下水管道的清疏污泥应当在当日清运，不得在道路上堆积"]⟩
theorem rule_c35d5f74b45e_47 (e : Evidence) (k : Nat) (s : String)
    (h : check_c35d5f74b45e_47.items[k]? = some s) (a : eligible e s) :
    review check_c35d5f74b45e_47 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c35d5f74b45e_47 e k s h a
example : tests check_c35d5f74b45e_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第三十二条（节选）　安全生产管理协议，或者在承包合同、租赁合同中应当包括下列安全生产管理事项：（一）双方安全生产职责、各自管理的区域范围；（二）发包项目、出租场所及相关设备的基本情况和安全生产要求；（三）在安全生产方面各自享有的权利和承担的义务；（四）对安全生产管理奖惩、生产安全事故应急救援和善后赔偿的约定；（五）对生产安全事故的报告、配合事故调查处理的约定；（六）其他应当约定的内容。
清单义务适用
-/
def check_bc112a34703f_32 : Rule := ⟨.duty, "安全生产管理协议，或者在承包合同、租赁合同中应当包括下列安全生产管理事项：", ["双方安全生产职责、各自管理的区域范围", "发包项目、出租场所及相关设备的基本情况和安全生产要求", "在安全生产方面各自享有的权利和承担的义务", "对安全生产管理奖惩、生产安全事故应急救援和善后赔偿的约定", "对生产安全事故的报告、配合事故调查处理的约定", "其他应当约定的内容"]⟩
theorem rule_bc112a34703f_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc112a34703f_32.items[k]? = some s) (a : eligible e s) :
    review check_bc112a34703f_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bc112a34703f_32 e k s h a
example : tests check_bc112a34703f_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十四条（节选）　从事农业技术推广的单位和个人，必须遵守下列规则：（一）向农业劳动者推广农业技术，必须经过当地试验示范证明具有先进性和适用性，不准弄虚作假；（二）示范、引导农业劳动者采用新技术，必须根据自愿的原则，坚持因地制宜，从实际出发，不得强行推广；（三）推广农业技术，必须保证服务质量，遵守职业道德。
清单义务适用
-/
def check_32defba479e6_14 : Rule := ⟨.duty, "从事农业技术推广的单位和个人，必须遵守下列规则：", ["向农业劳动者推广农业技术，必须经过当地试验示范证明具有先进性和适用性，不准弄虚作假", "示范、引导农业劳动者采用新技术，必须根据自愿的原则，坚持因地制宜，从实际出发，不得强行推广", "推广农业技术，必须保证服务质量，遵守职业道德"]⟩
theorem rule_32defba479e6_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_32defba479e6_14.items[k]? = some s) (a : eligible e s) :
    review check_32defba479e6_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_32defba479e6_14 e k s h a
example : tests check_32defba479e6_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十五条（节选）　在农业第一线工作的农业技术推广人员享受下列待遇：（一）凡设在县城以下的（不含县城）农业技术推广机构，具有技术员以上技术职称的人员，按照有关规定享受岗位浮动工资；（二）在乡农业技术推广机构工作满25年的农业科技人员，由省人民政府颁发荣誉证书，并给予一定的物质奖励；（三）对在乡从事农业技术推广的专业技术人员的职称评定时，应当以考核其推广工作的业务技术水平和实绩为主，具体评聘条件按照有关规定执行；（四）大中专毕业生分配到乡农业技术推广机构工作的，直接执行定级工资，户口可落在县城；（五）国家规定的其他待遇。
清单权利适用
-/
def check_32defba479e6_25 : Rule := ⟨.right, "在农业第一线工作的农业技术推广人员享受下列待遇：", ["凡设在县城以下的（不含县城）农业技术推广机构，具有技术员以上技术职称的人员，按照有关规定享受岗位浮动工资", "在乡农业技术推广机构工作满25年的农业科技人员，由省人民政府颁发荣誉证书，并给予一定的物质奖励", "对在乡从事农业技术推广的专业技术人员的职称评定时，应当以考核其推广工作的业务技术水平和实绩为主，具体评聘条件按照有关规定执行", "大中专毕业生分配到乡农业技术推广机构工作的，直接执行定级工资，户口可落在县城", "国家规定的其他待遇"]⟩
theorem rule_32defba479e6_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_32defba479e6_25.items[k]? = some s) (a : eligible e s) :
    review check_32defba479e6_25 e (k+1) = resolve .right (e.acted s) :=
  applicable check_32defba479e6_25 e k s h a
example : tests check_32defba479e6_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第十一条（节选）　村民会议行使下列职权：（一）制定、修改村民自治章程、村规民约；（二）讨论决定本村的发展规划和年度计划；（三）审议村民委员会工作报告、村财务收支情况报告，评议村民委员会成员的工作；（四）撤销或者改变村民代表会议、村民委员会不适当的决定。
清单职权适用
-/
def check_c28e43681fd5_11 : Rule := ⟨.power, "村民会议行使下列职权：", ["制定、修改村民自治章程、村规民约", "讨论决定本村的发展规划和年度计划", "审议村民委员会工作报告、村财务收支情况报告，评议村民委员会成员的工作", "撤销或者改变村民代表会议、村民委员会不适当的决定"]⟩
theorem rule_c28e43681fd5_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_c28e43681fd5_11.items[k]? = some s) (a : eligible e s) :
    review check_c28e43681fd5_11 e (k+1) = resolve .power (e.acted s) :=
  applicable check_c28e43681fd5_11 e k s h a
example : tests check_c28e43681fd5_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十一条（节选）　献血者享受下列待遇：（一）自献血之日起5年内无偿使用血液，5年后无偿使用献血量等量的血液；（二）累计献血800毫升以上的，由市人民政府和红十字会给予奖励，并终生无偿使用血液。
清单权利适用
-/
def check_cb6714bc0a13_11 : Rule := ⟨.right, "献血者享受下列待遇：", ["自献血之日起5年内无偿使用血液，5年后无偿使用献血量等量的血液", "累计献血800毫升以上的，由市人民政府和红十字会给予奖励，并终生无偿使用血液"]⟩
theorem rule_cb6714bc0a13_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_cb6714bc0a13_11.items[k]? = some s) (a : eligible e s) :
    review check_cb6714bc0a13_11 e (k+1) = resolve .right (e.acted s) :=
  applicable check_cb6714bc0a13_11 e k s h a
example : tests check_cb6714bc0a13_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十八条（节选）　矿山开采必须具备下列图纸资料：（一）工程地质和水文地质图；（二）矿山总布置图和采掘（采剥）工程平面图；（三）井上井下对照图；（四）矿井巷道、采场布置图；（五）工艺流程图；（六）矿山生产和安全保障的各主要系统图。
清单义务适用
-/
def check_8b7aaf407bf8_18 : Rule := ⟨.duty, "矿山开采必须具备下列图纸资料：", ["工程地质和水文地质图", "矿山总布置图和采掘（采剥）工程平面图", "井上井下对照图", "矿井巷道、采场布置图", "工艺流程图", "矿山生产和安全保障的各主要系统图"]⟩
theorem rule_8b7aaf407bf8_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_8b7aaf407bf8_18.items[k]? = some s) (a : eligible e s) :
    review check_8b7aaf407bf8_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8b7aaf407bf8_18 e k s h a
example : tests check_8b7aaf407bf8_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十八条（节选）　在河道管理范围内，禁止下列活动：（一）修建套堤、围堤、阻水渠道、阻水道路；（二）弃置矿渣、石渣、煤灰、泥土、垃圾等；（三）种植高秆农作物、芦苇、杞柳、荻柴和树木（不含护堤护岸林）；（四）设置拦河渔具。
清单禁止适用
-/
def check_74cae7631d21_18 : Rule := ⟨.prohibition, "在河道管理范围内，禁止下列活动：", ["修建套堤、围堤、阻水渠道、阻水道路", "弃置矿渣、石渣、煤灰、泥土、垃圾等", "种植高秆农作物、芦苇、杞柳、荻柴和树木（不含护堤护岸林）", "设置拦河渔具"]⟩
theorem rule_74cae7631d21_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_74cae7631d21_18.items[k]? = some s) (a : eligible e s) :
    review check_74cae7631d21_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_74cae7631d21_18 e k s h a
example : tests check_74cae7631d21_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第十二条（节选）　从事巡游车运营服务的经营者，应当具备下列条件：（一）有符合规定要求的客运车辆；（二）有与经营规模相适应的资金、经营场所和停车场地；（三）有符合规定要求的管理人员和驾驶员；（四）有与经营方式相配套的运营管理、安全生产管理制度；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_88b55be550a7_12 : Rule := ⟨.duty, "从事巡游车运营服务的经营者，应当具备下列条件：", ["有符合规定要求的客运车辆", "有与经营规模相适应的资金、经营场所和停车场地", "有符合规定要求的管理人员和驾驶员", "有与经营方式相配套的运营管理、安全生产管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_88b55be550a7_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_88b55be550a7_12.items[k]? = some s) (a : eligible e s) :
    review check_88b55be550a7_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_88b55be550a7_12 e k s h a
example : tests check_88b55be550a7_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第十三条（节选）　从事巡游车运营服务的车辆，应当具备下列条件：（一）七座及以下乘用车；（二）车辆符合运营安全相关标准要求；（三）安装顶灯、待租和计程计价设备等营运设施、标志；（四）设置营运标志，在显著位置标明收费标准、经营者名称、监督电话等内容；（五）市、县人民政府规定的其他条件。
清单义务适用
-/
def check_88b55be550a7_13 : Rule := ⟨.duty, "从事巡游车运营服务的车辆，应当具备下列条件：", ["七座及以下乘用车", "车辆符合运营安全相关标准要求", "安装顶灯、待租和计程计价设备等营运设施、标志", "设置营运标志，在显著位置标明收费标准、经营者名称、监督电话等内容", "市、县人民政府规定的其他条件"]⟩
theorem rule_88b55be550a7_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_88b55be550a7_13.items[k]? = some s) (a : eligible e s) :
    review check_88b55be550a7_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_88b55be550a7_13 e k s h a
example : tests check_88b55be550a7_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十四条（节选）　志愿服务协议应当包括以下主要内容：（一）服务内容、方式、时间和地点；（二）参加志愿服务的工作条件；（三）安全保障措施；（四）需要明确的其他事项。
清单义务适用
-/
def check_64cbf5323ab4_24 : Rule := ⟨.duty, "志愿服务协议应当包括以下主要内容：", ["服务内容、方式、时间和地点", "参加志愿服务的工作条件", "安全保障措施", "需要明确的其他事项"]⟩
theorem rule_64cbf5323ab4_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_64cbf5323ab4_24.items[k]? = some s) (a : eligible e s) :
    review check_64cbf5323ab4_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_64cbf5323ab4_24 e k s h a
example : tests check_64cbf5323ab4_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第九条（节选）　对纳入联合惩戒对象名单的严重失信行为市场主体，除按照法律、行政法规和国家有关规定进行联合惩戒外，还应当实施以下联合惩戒：（一）对国有及国有控股企业法定代表人、主要负责人和直接责任人，限制晋升，降低职务或者岗位等级，降低薪酬待遇；（二）限制参加政府采购活动、国有及国有控股企业采购活动。
清单义务适用
-/
def check_57b5101e62f8_9 : Rule := ⟨.duty, "对纳入联合惩戒对象名单的严重失信行为市场主体，除按照法律、行政法规和国家有关规定进行联合惩戒外，还应当实施以下联合惩戒：", ["对国有及国有控股企业法定代表人、主要负责人和直接责任人，限制晋升，降低职务或者岗位等级，降低薪酬待遇", "限制参加政府采购活动、国有及国有控股企业采购活动"]⟩
theorem rule_57b5101e62f8_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_57b5101e62f8_9.items[k]? = some s) (a : eligible e s) :
    review check_57b5101e62f8_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_57b5101e62f8_9 e k s h a
example : tests check_57b5101e62f8_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第八条（节选）　技术贸易单位或者技术贸易服务单位可以从事下列活动：（一）开展技术贸易或者技术贸易服务活动；（二）开展技术成果的推广和应用；（三）生产、试销科研中试产品和新产品；（四）符合开展中介业务条件的，可以进行中介服务；（五）法律、法规允许的其他经济活动。
清单许可适用
-/
def check_7edd109c8392_8 : Rule := ⟨.option, "技术贸易单位或者技术贸易服务单位可以从事下列活动：", ["开展技术贸易或者技术贸易服务活动", "开展技术成果的推广和应用", "生产、试销科研中试产品和新产品", "符合开展中介业务条件的，可以进行中介服务", "法律、法规允许的其他经济活动"]⟩
theorem rule_7edd109c8392_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_7edd109c8392_8.items[k]? = some s) (a : eligible e s) :
    review check_7edd109c8392_8 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7edd109c8392_8 e k s h a
example : tests check_7edd109c8392_8 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十四条（节选）　在水利工程管理范围内，除执行本条例第二十三条规定外，还禁止从事下列活动：（一）倾倒土、石、矿渣等废弃物，堆放杂物或者掩埋污染水体的物体；（二）兴建影响水利工程安全与正常运行的建筑物、构筑物；（三）开垦造地、修建池塘；（四）法律、法规禁止的其他活动。
清单禁止适用
-/
def check_9e757a629462_24 : Rule := ⟨.prohibition, "在水利工程管理范围内，除执行本条例第二十三条规定外，还禁止从事下列活动：", ["倾倒土、石、矿渣等废弃物，堆放杂物或者掩埋污染水体的物体", "兴建影响水利工程安全与正常运行的建筑物、构筑物", "开垦造地、修建池塘", "法律、法规禁止的其他活动"]⟩
theorem rule_9e757a629462_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_9e757a629462_24.items[k]? = some s) (a : eligible e s) :
    review check_9e757a629462_24 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9e757a629462_24 e k s h a
example : tests check_9e757a629462_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第十五条（节选）　公民申请法律援助的，应当向法律援助机构提交下列材料：（一）居民身份证或者其他有效身份证明，申请代理人还应当提交有代理权的证明；（二）符合经济困难条件的证明；（三）与所申请法律援助事项有关的其他材料。
清单义务适用
-/
def check_0d78b7c20544_15 : Rule := ⟨.duty, "公民申请法律援助的，应当向法律援助机构提交下列材料：", ["居民身份证或者其他有效身份证明，申请代理人还应当提交有代理权的证明", "符合经济困难条件的证明", "与所申请法律援助事项有关的其他材料"]⟩
theorem rule_0d78b7c20544_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_0d78b7c20544_15.items[k]? = some s) (a : eligible e s) :
    review check_0d78b7c20544_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0d78b7c20544_15 e k s h a
example : tests check_0d78b7c20544_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十二条（节选）　海洋渔业船舶所有者或者经营者对船舶安全生产负主体责任，应当履行下列安全职责：（一）建立健全和落实安全生产管理制度及责任制，组织实施安全教育；（二）配备安全生产管理人员；（三）按照标准配备安全设施设备，确保船舶符合安全适航要求；（四）依法办理安全生产责任保险；（五）制定应急预案并组织应急演练；（六）法律、法规规定的其他职责。
清单义务适用
-/
def check_5b40b9fb44f8_12 : Rule := ⟨.duty, "海洋渔业船舶所有者或者经营者对船舶安全生产负主体责任，应当履行下列安全职责：", ["建立健全和落实安全生产管理制度及责任制，组织实施安全教育", "配备安全生产管理人员", "按照标准配备安全设施设备，确保船舶符合安全适航要求", "依法办理安全生产责任保险", "制定应急预案并组织应急演练", "法律、法规规定的其他职责"]⟩
theorem rule_5b40b9fb44f8_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_5b40b9fb44f8_12.items[k]? = some s) (a : eligible e s) :
    review check_5b40b9fb44f8_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5b40b9fb44f8_12 e k s h a
example : tests check_5b40b9fb44f8_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十条（节选）　住房和城乡建设部门应当依法履行下列消防安全职责：（一）按照国家和省有关规定开展建设工程消防设计审查、消防验收、备案及抽查；（二）监督建设工程建设、设计、施工、工程监理等单位遵守法律、法规和建设工程消防技术标准；（三）协助消防救援机构开展建设工程火灾事故调查工作；（四）处理建设工程消防设计审查、消防验收、备案及抽查中的违法行为；（五）法律、法规规定的其他工作职责。
清单义务适用
-/
def check_7de84bb45287_10 : Rule := ⟨.duty, "住房和城乡建设部门应当依法履行下列消防安全职责：", ["按照国家和省有关规定开展建设工程消防设计审查、消防验收、备案及抽查", "监督建设工程建设、设计、施工、工程监理等单位遵守法律、法规和建设工程消防技术标准", "协助消防救援机构开展建设工程火灾事故调查工作", "处理建设工程消防设计审查、消防验收、备案及抽查中的违法行为", "法律、法规规定的其他工作职责"]⟩
theorem rule_7de84bb45287_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_7de84bb45287_10.items[k]? = some s) (a : eligible e s) :
    review check_7de84bb45287_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7de84bb45287_10 e k s h a
example : tests check_7de84bb45287_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第二十二条（节选）　筹备组成员应当符合下列相关条件：（一）具有完全民事行为能力；（二）本人、配偶及其亲属未在为本物业管理区域提供服务的物业服务企业任职；（三）无索取、非法收受建设单位、物业服务企业的利益或者报酬的行为；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_c717c743a0b1_22 : Rule := ⟨.duty, "筹备组成员应当符合下列相关条件：", ["具有完全民事行为能力", "本人、配偶及其亲属未在为本物业管理区域提供服务的物业服务企业任职", "无索取、非法收受建设单位、物业服务企业的利益或者报酬的行为", "法律、法规规定的其他条件"]⟩
theorem rule_c717c743a0b1_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_c717c743a0b1_22.items[k]? = some s) (a : eligible e s) :
    review check_c717c743a0b1_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c717c743a0b1_22 e k s h a
example : tests check_c717c743a0b1_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第二十条（节选）　学校、幼儿园以及医院、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构等公众聚集场所的电梯使用单位，应当在人流高峰期设置专人负责下列工作：（一）宣传安全乘梯知识、倡导文明乘梯行为；（二）引导乘客有序乘梯；（三）帮扶老、幼、孕、弱、残人员安全乘梯；（四）制止影响电梯安全运行的行为；（五）保持电梯清洁；（六）及时处置突发情况。
清单义务适用
-/
def check_e5f1bc90fe6c_20 : Rule := ⟨.duty, "学校、幼儿园以及医院、车站、机场、客运码头、商场、餐饮场所、体育场馆、展览馆、公园、宾馆、影剧院、图书馆、儿童活动中心、公共浴池、养老机构等公众聚集场所的电梯使用单位，应当在人流高峰期设置专人负责下列工作：", ["宣传安全乘梯知识、倡导文明乘梯行为", "引导乘客有序乘梯", "帮扶老、幼、孕、弱、残人员安全乘梯", "制止影响电梯安全运行的行为", "保持电梯清洁", "及时处置突发情况"]⟩
theorem rule_e5f1bc90fe6c_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5f1bc90fe6c_20.items[k]? = some s) (a : eligible e s) :
    review check_e5f1bc90fe6c_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e5f1bc90fe6c_20 e k s h a
example : tests check_e5f1bc90fe6c_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第三十条（节选）　畜牧兽医行政主管部门依法对畜禽屠宰活动进行监督检查，可以采取下列措施：（一）进入畜禽屠宰等有关场所实施现场检查；（二）向有关单位和个人了解有关情况；（三）查阅、复制有关记录、票据以及其他资料；（四）查封与违法畜禽屠宰活动有关的场所、设施，扣押与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备。
清单许可适用
-/
def check_c7178334f4ab_30 : Rule := ⟨.option, "畜牧兽医行政主管部门依法对畜禽屠宰活动进行监督检查，可以采取下列措施：", ["进入畜禽屠宰等有关场所实施现场检查", "向有关单位和个人了解有关情况", "查阅、复制有关记录、票据以及其他资料", "查封与违法畜禽屠宰活动有关的场所、设施，扣押与违法畜禽屠宰活动有关的畜禽、畜禽产品以及屠宰工具和设备"]⟩
theorem rule_c7178334f4ab_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7178334f4ab_30.items[k]? = some s) (a : eligible e s) :
    review check_c7178334f4ab_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_c7178334f4ab_30 e k s h a
example : tests check_c7178334f4ab_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四十三条（节选）　对自然人、法人和非法人组织的失信行为，应当实施下列惩戒措施：（一）禁止或者限制其承接政府投资项目、参加政府招标投标；（二）禁止或者限制其享受有关费用减免、政府资金扶持等优惠政策；（三）取消其进入知识产权快速授权、快速维权通道资格；（四）取消其参加政府知识产权表彰评比资格；（五）法律、法规和国家政策规定的其他惩戒措施。
清单义务适用
-/
def check_250f920bf3a6_43 : Rule := ⟨.duty, "对自然人、法人和非法人组织的失信行为，应当实施下列惩戒措施：", ["禁止或者限制其承接政府投资项目、参加政府招标投标", "禁止或者限制其享受有关费用减免、政府资金扶持等优惠政策", "取消其进入知识产权快速授权、快速维权通道资格", "取消其参加政府知识产权表彰评比资格", "法律、法规和国家政策规定的其他惩戒措施"]⟩
theorem rule_250f920bf3a6_43 (e : Evidence) (k : Nat) (s : String)
    (h : check_250f920bf3a6_43.items[k]? = some s) (a : eligible e s) :
    review check_250f920bf3a6_43 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_250f920bf3a6_43 e k s h a
example : tests check_250f920bf3a6_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第十一条（节选）　探矿权申请人申请勘查登记，应当报送下列材料：（一）申请登记书和区块范围图；（二）地质勘查单位资格证书复印件；（三）地质勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查项目所需资金证明；（五）勘查项目的设计审批意见或专家论证意见材料；（六）需要提交的其它材料。
清单义务适用
-/
def check_4d35f96b8c0c_11 : Rule := ⟨.duty, "探矿权申请人申请勘查登记，应当报送下列材料：", ["申请登记书和区块范围图", "地质勘查单位资格证书复印件", "地质勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查项目所需资金证明", "勘查项目的设计审批意见或专家论证意见材料", "需要提交的其它材料"]⟩
theorem rule_4d35f96b8c0c_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d35f96b8c0c_11.items[k]? = some s) (a : eligible e s) :
    review check_4d35f96b8c0c_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4d35f96b8c0c_11 e k s h a
example : tests check_4d35f96b8c0c_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二十三条（节选）　采矿权申请人申请办理采矿登记，应当提交下列有关材料：（一）采矿申请登记书和划定矿区范围的批复；（二）占用矿产储量登记表；（三）企业法人营业执照；（四）环境影响评价报告及生态环境部门批准文件；（五）安全预评价报告；（六）矿产资源开发利用方案；（七）矿山地质环境保护与治理恢复方案；（八）土地复垦方案；（九）自然资源主管部门要求的其他材料。
清单义务适用
-/
def check_4d35f96b8c0c_23 : Rule := ⟨.duty, "采矿权申请人申请办理采矿登记，应当提交下列有关材料：", ["采矿申请登记书和划定矿区范围的批复", "占用矿产储量登记表", "企业法人营业执照", "环境影响评价报告及生态环境部门批准文件", "安全预评价报告", "矿产资源开发利用方案", "矿山地质环境保护与治理恢复方案", "土地复垦方案", "自然资源主管部门要求的其他材料"]⟩
theorem rule_4d35f96b8c0c_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d35f96b8c0c_23.items[k]? = some s) (a : eligible e s) :
    review check_4d35f96b8c0c_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4d35f96b8c0c_23 e k s h a
example : tests check_4d35f96b8c0c_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十二条（节选）　对信用状况良好的信用主体，有关部门和单位在法定权限范围内可以采取下列激励措施：（一）在行政管理和公共服务过程中，实施绿色通道、容缺受理等便利化措施；（二）在财政性资金和项目支持中，给予优先考虑；（三）在有关公共资源交易活动中，依法依约采取信用加分等措施；（四）在教育、就业、创业、社会保障等领域，给予重点支持和优先便利；（五）在信用网站或者相关媒体上宣传推介；（六）法律、法规以及国家规定的其他激励措施。
清单许可适用
-/
def check_3605e77d032a_22 : Rule := ⟨.option, "对信用状况良好的信用主体，有关部门和单位在法定权限范围内可以采取下列激励措施：", ["在行政管理和公共服务过程中，实施绿色通道、容缺受理等便利化措施", "在财政性资金和项目支持中，给予优先考虑", "在有关公共资源交易活动中，依法依约采取信用加分等措施", "在教育、就业、创业、社会保障等领域，给予重点支持和优先便利", "在信用网站或者相关媒体上宣传推介", "法律、法规以及国家规定的其他激励措施"]⟩
theorem rule_3605e77d032a_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_3605e77d032a_22.items[k]? = some s) (a : eligible e s) :
    review check_3605e77d032a_22 e (k+1) = resolve .option (e.acted s) :=
  applicable check_3605e77d032a_22 e k s h a
example : tests check_3605e77d032a_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十六条（节选）　省、市、县人民政府在组织处置突发事件期间行使下列职权：（一）根据应急处置的需要，调集救援力量和储备物资，征用单位和个人的交通工具以及相关的设备、设施，指定救治单位和避难场所，必要时对有关人员、区域进行疏散或者隔离；（二）要求生产、供应生活必需品和应急救援物资的企业组织生产，保障供给。
清单职权适用
-/
def check_d8ce8b1f2201_36 : Rule := ⟨.power, "省、市、县人民政府在组织处置突发事件期间行使下列职权：", ["根据应急处置的需要，调集救援力量和储备物资，征用单位和个人的交通工具以及相关的设备、设施，指定救治单位和避难场所，必要时对有关人员、区域进行疏散或者隔离", "要求生产、供应生活必需品和应急救援物资的企业组织生产，保障供给"]⟩
theorem rule_d8ce8b1f2201_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8ce8b1f2201_36.items[k]? = some s) (a : eligible e s) :
    review check_d8ce8b1f2201_36 e (k+1) = resolve .power (e.acted s) :=
  applicable check_d8ce8b1f2201_36 e k s h a
example : tests check_d8ce8b1f2201_36 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十一条（节选）　用人单位应当向全体职工公示下列事项：（一）职工培训计划和职工教育经费的提取、支出情况，用人单位单方解除劳动关系、奖励处分职工的情况；（二）工作作息时间、劳动纪律、奖惩制度和工资支付等规章制度；（三）集体协商情况和集体合同文本；（四）集体合同履行情况，养老、医疗、失业、工伤、生育等社会保险费的缴纳情况，职工福利基金的使用情况等直接涉及职工切身利益的重大事项；（五）法律、法规规定应当向职工通报的其他情况。
清单义务适用
-/
def check_8c9a21e0286c_21 : Rule := ⟨.duty, "用人单位应当向全体职工公示下列事项：", ["职工培训计划和职工教育经费的提取、支出情况，用人单位单方解除劳动关系、奖励处分职工的情况", "工作作息时间、劳动纪律、奖惩制度和工资支付等规章制度", "集体协商情况和集体合同文本", "集体合同履行情况，养老、医疗、失业、工伤、生育等社会保险费的缴纳情况，职工福利基金的使用情况等直接涉及职工切身利益的重大事项", "法律、法规规定应当向职工通报的其他情况"]⟩
theorem rule_8c9a21e0286c_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_8c9a21e0286c_21.items[k]? = some s) (a : eligible e s) :
    review check_8c9a21e0286c_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8c9a21e0286c_21 e k s h a
example : tests check_8c9a21e0286c_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第三十八条（节选）　对被市场监督管理部门列入经营异常名录和严重违法失信企业名单、被行业主管部门列入失信中介服务机构管理名单的中介服务机构，可以采取以下措施：（一）在网上中介服务交易平台和中介服务信息管理平台公示违法失信行为；（二）移出中介服务机构名录库；（三）不予委托使用财政性资金项目的中介服务业务；（四）不予采信中介服务结论。
清单许可适用
-/
def check_01a393f85d34_38 : Rule := ⟨.option, "对被市场监督管理部门列入经营异常名录和严重违法失信企业名单、被行业主管部门列入失信中介服务机构管理名单的中介服务机构，可以采取以下措施：", ["在网上中介服务交易平台和中介服务信息管理平台公示违法失信行为", "移出中介服务机构名录库", "不予委托使用财政性资金项目的中介服务业务", "不予采信中介服务结论"]⟩
theorem rule_01a393f85d34_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_01a393f85d34_38.items[k]? = some s) (a : eligible e s) :
    review check_01a393f85d34_38 e (k+1) = resolve .option (e.acted s) :=
  applicable check_01a393f85d34_38 e k s h a
example : tests check_01a393f85d34_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第十三条（节选）　货运经营者应当遵守下列规定：（一）对所属货运车辆驾驶人进行依法装载和安全知识培训；（二）载运不可解体物品在公路上超限运输的，应当依法取得超限运输车辆通行证。
清单义务适用
-/
def check_1d06e046d1dc_13 : Rule := ⟨.duty, "货运经营者应当遵守下列规定：", ["对所属货运车辆驾驶人进行依法装载和安全知识培训", "载运不可解体物品在公路上超限运输的，应当依法取得超限运输车辆通行证"]⟩
theorem rule_1d06e046d1dc_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_1d06e046d1dc_13.items[k]? = some s) (a : eligible e s) :
    review check_1d06e046d1dc_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1d06e046d1dc_13 e k s h a
example : tests check_1d06e046d1dc_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十九条（节选）　推荐代表性传承人的，应当向所在地的县以上文化主管部门提交下列材料：（一）被推荐人的自然情况；（二）项目的传承谱系以及被推荐人的学艺与传承经历；（三）被推荐人的技艺特点、成就及相关的证明材料；（四）被推荐人持有项目的相关实物、资料情况；（五）其他说明被推荐人的有关材料。
清单义务适用
-/
def check_2465e5b3a339_19 : Rule := ⟨.duty, "推荐代表性传承人的，应当向所在地的县以上文化主管部门提交下列材料：", ["被推荐人的自然情况", "项目的传承谱系以及被推荐人的学艺与传承经历", "被推荐人的技艺特点、成就及相关的证明材料", "被推荐人持有项目的相关实物、资料情况", "其他说明被推荐人的有关材料"]⟩
theorem rule_2465e5b3a339_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_2465e5b3a339_19.items[k]? = some s) (a : eligible e s) :
    review check_2465e5b3a339_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2465e5b3a339_19 e k s h a
example : tests check_2465e5b3a339_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十八条（节选）　预算报告应当重点说明以下内容：（一）贯彻落实国家重大方针政策和决策部署的主要情况；（二）重大收入和支出政策调整变化情况；（三）收入、支出安排等财政总量政策与本地区年度经济社会发展目标、宏观调控要求的一致性情况；（四）上一年度本地区和本级政府债券发行、资金使用和偿还、债务风险评估情况，本年度本级政府举借政府债务的主要用途、偿还计划等情况；（五）重大投资项目的安排及绩效目标情况；（六）其他需要重点说明的内容。
清单义务适用
-/
def check_1310e570443d_18 : Rule := ⟨.duty, "预算报告应当重点说明以下内容：", ["贯彻落实国家重大方针政策和决策部署的主要情况", "重大收入和支出政策调整变化情况", "收入、支出安排等财政总量政策与本地区年度经济社会发展目标、宏观调控要求的一致性情况", "上一年度本地区和本级政府债券发行、资金使用和偿还、债务风险评估情况，本年度本级政府举借政府债务的主要用途、偿还计划等情况", "重大投资项目的安排及绩效目标情况", "其他需要重点说明的内容"]⟩
theorem rule_1310e570443d_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_1310e570443d_18.items[k]? = some s) (a : eligible e s) :
    review check_1310e570443d_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1310e570443d_18 e k s h a
example : tests check_1310e570443d_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十八条（节选）　对预算调整方案应当重点审查下列内容：（一）是否符合法律、法规的规定；（二）预算调整方案是否完整、细化；（三）提出预算调整的理由和依据是否充分，预算调整的项目和数额是否符合本地区经济社会发展实际；（四）预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源；（五）预算调整提出增加举借政府债务的，是否符合国家政府债务限额管理的规定；（六）执行预算调整方案的措施是否具体、可行；（七）与预算调整有关重要事项的说明是否清晰；（八）其他需要重点审查的内容。
清单义务适用
-/
def check_1310e570443d_28 : Rule := ⟨.duty, "对预算调整方案应当重点审查下列内容：", ["是否符合法律、法规的规定", "预算调整方案是否完整、细化", "提出预算调整的理由和依据是否充分，预算调整的项目和数额是否符合本地区经济社会发展实际", "预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源", "预算调整提出增加举借政府债务的，是否符合国家政府债务限额管理的规定", "执行预算调整方案的措施是否具体、可行", "与预算调整有关重要事项的说明是否清晰", "其他需要重点审查的内容"]⟩
theorem rule_1310e570443d_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_1310e570443d_28.items[k]? = some s) (a : eligible e s) :
    review check_1310e570443d_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1310e570443d_28 e k s h a
example : tests check_1310e570443d_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十一条（节选）　决算报告应当重点说明以下内容：（一）贯彻落实国家重大方针政策和决策部署的主要情况；（二）重大收入和支出政策调整变化情况；（三）收入、支出安排等财政总量政策，与本区域年度经济社会发展目标、宏观调控要求的一致性情况；（四）支出预算、决算和政策落实的主要情况；（五）重大投资项目的安排和实施情况；（六）支出预算调整情况及原因；（七）支出完成预算情况；（八）重大项目的资金使用绩效与政策落实效果情况；（九）政府债务规模、期限、结构、使用、偿还、风险等情况；（十）预备费、预算周转金和预算稳定调节基金的使用情况；（十一）其他需要重点说明的内容。
清单义务适用
-/
def check_1310e570443d_31 : Rule := ⟨.duty, "决算报告应当重点说明以下内容：", ["贯彻落实国家重大方针政策和决策部署的主要情况", "重大收入和支出政策调整变化情况", "收入、支出安排等财政总量政策，与本区域年度经济社会发展目标、宏观调控要求的一致性情况", "支出预算、决算和政策落实的主要情况", "重大投资项目的安排和实施情况", "支出预算调整情况及原因", "支出完成预算情况", "重大项目的资金使用绩效与政策落实效果情况", "政府债务规模、期限、结构、使用、偿还、风险等情况", "预备费、预算周转金和预算稳定调节基金的使用情况", "其他需要重点说明的内容"]⟩
theorem rule_1310e570443d_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_1310e570443d_31.items[k]? = some s) (a : eligible e s) :
    review check_1310e570443d_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1310e570443d_31 e k s h a
example : tests check_1310e570443d_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
