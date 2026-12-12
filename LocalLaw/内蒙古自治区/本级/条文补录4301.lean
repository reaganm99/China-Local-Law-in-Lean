import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十二条（节选）　各级各类学校应当建立民族团结进步创建工作长效机制，全面加强民族团结进步教育，开展下列工作：（一）构建课堂教学、社会实践、家庭教育为一体的民族团结教育平台，深入开展中国革命历史教育、中国特色社会主义教育、中国梦教育；（二）开展各民族学生共同参与的文体活动，推动中华优秀传统文化融入日常学习生活；（三）使用统一规范的民族团结进步教育教材，规范课程设置，将民族理论政策纳入教职工教育培训范围；（四）高等院校应当加强中华民族共同体历史、中华民族多元一体格局的研究，开展民族团结进步教育教研活动和课题研究。
逐项履行核对
-/
def check_097263a8fa0a_42 : Rule := ⟨.duty, "各级各类学校应当建立民族团结进步创建工作长效机制，全面加强民族团结进步教育，开展下列工作：", ["构建课堂教学、社会实践、家庭教育为一体的民族团结教育平台，深入开展中国革命历史教育、中国特色社会主义教育、中国梦教育", "开展各民族学生共同参与的文体活动，推动中华优秀传统文化融入日常学习生活", "使用统一规范的民族团结进步教育教材，规范课程设置，将民族理论政策纳入教职工教育培训范围", "高等院校应当加强中华民族共同体历史、中华民族多元一体格局的研究，开展民族团结进步教育教研活动和课题研究"]⟩
theorem rule_097263a8fa0a_42 (e : Evidence) (k : Nat) (s : String) (h : check_097263a8fa0a_42.items[k]? = some s) :
    (review check_097263a8fa0a_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_097263a8fa0a_42 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_097263a8fa0a_42 e k s h, applicable check_097263a8fa0a_42 e k s h⟩
example : probes check_097263a8fa0a_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第二十五条（节选）　辅警享有下列权利：（一）获得履行职责必要的工作条件和劳动安全、卫生保护等职业保障；（二）依法获得劳动报酬，享受休息休假、社会保险和福利待遇；（三）参加岗位培训；（四）对本单位工作提出意见和建议；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_44d81e1be872_25 : Rule := ⟨.right, "辅警享有下列权利：", ["获得履行职责必要的工作条件和劳动安全、卫生保护等职业保障", "依法获得劳动报酬，享受休息休假、社会保险和福利待遇", "参加岗位培训", "对本单位工作提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_44d81e1be872_25 (e : Evidence) (k : Nat) (s : String) (h : check_44d81e1be872_25.items[k]? = some s) :
    (review check_44d81e1be872_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44d81e1be872_25 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_44d81e1be872_25 e k s h, applicable check_44d81e1be872_25 e k s h⟩
example : probes check_44d81e1be872_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第四十条（节选）　任何单位或者个人不得有下列行为:（一）改变已经登记的农牧业机械的型号、发动机号、车架号或者机车识别代号；（二）擅自改变已经登记的农牧业机械的结构、构造、传动比或者特征；（三）伪造、变造或者使用伪造、变造的农牧业机械号牌、行驶证、检验合格标志；（四）使用其他农牧业机械的号牌、行驶证、检验合格标志；（五）使用过期、失效的农牧业机械牌证。
逐项禁令核对
-/
def check_f030eb92fbd2_40 : Rule := ⟨.prohibition, "任何单位或者个人不得有下列行为:", ["改变已经登记的农牧业机械的型号、发动机号、车架号或者机车识别代号", "擅自改变已经登记的农牧业机械的结构、构造、传动比或者特征", "伪造、变造或者使用伪造、变造的农牧业机械号牌、行驶证、检验合格标志", "使用其他农牧业机械的号牌、行驶证、检验合格标志", "使用过期、失效的农牧业机械牌证"]⟩
theorem rule_f030eb92fbd2_40 (e : Evidence) (k : Nat) (s : String) (h : check_f030eb92fbd2_40.items[k]? = some s) :
    (review check_f030eb92fbd2_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f030eb92fbd2_40 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f030eb92fbd2_40 e k s h, applicable check_f030eb92fbd2_40 e k s h⟩
example : probes check_f030eb92fbd2_40 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第十九条（节选）　以出让方式取得土地使用权的房地产开发项目转让时，应当符合下列条件：（一）转让人已支付全部土地使用权出让金，并取得不动产权证书;（二）按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的百分之二十五以上，属于成片开发土地的，形成工业用地或者其他建设用地条件。
逐项履行核对
-/
def check_d7887108c40f_19 : Rule := ⟨.duty, "以出让方式取得土地使用权的房地产开发项目转让时，应当符合下列条件：", ["转让人已支付全部土地使用权出让金，并取得不动产权证书", "按照出让合同约定进行投资开发，属于房屋建设工程的，完成开发投资总额的百分之二十五以上，属于成片开发土地的，形成工业用地或者其他建设用地条件"]⟩
theorem rule_d7887108c40f_19 (e : Evidence) (k : Nat) (s : String) (h : check_d7887108c40f_19.items[k]? = some s) :
    (review check_d7887108c40f_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d7887108c40f_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d7887108c40f_19 e k s h, applicable check_d7887108c40f_19 e k s h⟩
example : probes check_d7887108c40f_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第三十七条（节选）　建筑工程施工应当遵守下列防尘规定：（一）施工工地周围应当按照有关规定设置连续、密闭的围挡；（二）施工工地地面、车行道路应当进行硬化等降尘处理；（三）易产生扬尘的土方工程等施工时，应当采取洒水等抑尘措施；（四）建筑垃圾、工程渣土等在四十八小时内未能清运的，应当在施工工地内设置临时堆放场并采取遮盖等防尘措施；（五）运输车辆在除泥、冲洗干净后方可驶出施工工地；（六）需使用混凝土的，应当使用预拌混凝土或者进行密闭搅拌并采取相应的扬尘防治措施，禁止现场露天搅拌；（七）施工工地内堆放的粉状物料堆场采取封闭措施，其他工程材料、砂石、土方等易产生扬尘的物料，应当采取覆盖防尘网或者防尘布等措施。
逐项履行核对
-/
def check_d4b55fb3a4a9_37 : Rule := ⟨.duty, "建筑工程施工应当遵守下列防尘规定：", ["施工工地周围应当按照有关规定设置连续、密闭的围挡", "施工工地地面、车行道路应当进行硬化等降尘处理", "易产生扬尘的土方工程等施工时，应当采取洒水等抑尘措施", "建筑垃圾、工程渣土等在四十八小时内未能清运的，应当在施工工地内设置临时堆放场并采取遮盖等防尘措施", "运输车辆在除泥、冲洗干净后方可驶出施工工地", "需使用混凝土的，应当使用预拌混凝土或者进行密闭搅拌并采取相应的扬尘防治措施，禁止现场露天搅拌", "施工工地内堆放的粉状物料堆场采取封闭措施，其他工程材料、砂石、土方等易产生扬尘的物料，应当采取覆盖防尘网或者防尘布等措施"]⟩
theorem rule_d4b55fb3a4a9_37 (e : Evidence) (k : Nat) (s : String) (h : check_d4b55fb3a4a9_37.items[k]? = some s) :
    (review check_d4b55fb3a4a9_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d4b55fb3a4a9_37 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d4b55fb3a4a9_37 e k s h, applicable check_d4b55fb3a4a9_37 e k s h⟩
example : probes check_d4b55fb3a4a9_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第四十二条（节选）　旗县级以上人民政府应急管理部门，依法履行下列安全生产综合监督管理职责：（一）综合分析本地区安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议，发布安全生产信息；（二）编制安全生产规划；（三）组织实施本级人民政府对本级人民政府有关部门和下级人民政府的安全生产工作综合考核；（四）组织实施本行政区域内安全生产综合督查和专项检查；（五）依法开展应急救援管理、生产安全事故调查处理；（六）法律、法规和规章规定的其他职责。
逐项分工核对
-/
def check_fafc701849f9_42 : Rule := ⟨.responsibility, "旗县级以上人民政府应急管理部门，依法履行下列安全生产综合监督管理职责：", ["综合分析本地区安全生产形势，定期向本级人民政府报告安全生产工作，提出安全生产工作的意见和建议，发布安全生产信息", "编制安全生产规划", "组织实施本级人民政府对本级人民政府有关部门和下级人民政府的安全生产工作综合考核", "组织实施本行政区域内安全生产综合督查和专项检查", "依法开展应急救援管理、生产安全事故调查处理", "法律、法规和规章规定的其他职责"]⟩
theorem rule_fafc701849f9_42 (e : Evidence) (k : Nat) (s : String) (h : check_fafc701849f9_42.items[k]? = some s) :
    (review check_fafc701849f9_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fafc701849f9_42 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_fafc701849f9_42 e k s h, applicable check_fafc701849f9_42 e k s h⟩
example : probes check_fafc701849f9_42 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第八条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_527de15b9cc5_8 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_527de15b9cc5_8 (e : Evidence) (k : Nat) (s : String) (h : check_527de15b9cc5_8.items[k]? = some s) :
    (review check_527de15b9cc5_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_527de15b9cc5_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_527de15b9cc5_8 e k s h, applicable check_527de15b9cc5_8 e k s h⟩
example : probes check_527de15b9cc5_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十条（节选）　各级公共就业服务机构应当为劳动者免费提供下列服务：（一）就业政策法规咨询；（二）职业供求信息、市场工资指导价位信息和职业培训信息；（三）职业指导和职业介绍；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）其他公共就业服务。
逐项履行核对
-/
def check_2f69495977ac_30 : Rule := ⟨.duty, "各级公共就业服务机构应当为劳动者免费提供下列服务：", ["就业政策法规咨询", "职业供求信息、市场工资指导价位信息和职业培训信息", "职业指导和职业介绍", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "其他公共就业服务"]⟩
theorem rule_2f69495977ac_30 (e : Evidence) (k : Nat) (s : String) (h : check_2f69495977ac_30.items[k]? = some s) :
    (review check_2f69495977ac_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2f69495977ac_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2f69495977ac_30 e k s h, applicable check_2f69495977ac_30 e k s h⟩
example : probes check_2f69495977ac_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第十七条（节选）　工会开展劳动法律监督，依法享有下列权利：（一）监督用人单位遵守劳动法律法规的情况；（二）调查侵犯职工合法权益的问题；（三）提出意见并要求依法改正；（四）提请政府或者有关执法部门依法处理；（五）支持和帮助职工依法行使劳动法律监督权利；（六）法律法规规定的其他劳动法律监督权利。
逐项权利核对
-/
def check_2def0354ec73_17 : Rule := ⟨.right, "工会开展劳动法律监督，依法享有下列权利：", ["监督用人单位遵守劳动法律法规的情况", "调查侵犯职工合法权益的问题", "提出意见并要求依法改正", "提请政府或者有关执法部门依法处理", "支持和帮助职工依法行使劳动法律监督权利", "法律法规规定的其他劳动法律监督权利"]⟩
theorem rule_2def0354ec73_17 (e : Evidence) (k : Nat) (s : String) (h : check_2def0354ec73_17.items[k]? = some s) :
    (review check_2def0354ec73_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2def0354ec73_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2def0354ec73_17 e k s h, applicable check_2def0354ec73_17 e k s h⟩
example : probes check_2def0354ec73_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十三条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿参与与其自身能力相适应的志愿服务活动；（三）获知所参与志愿服务活动的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险；（四）参加与志愿服务有关的知识、技能培训和安全教育培训；（五）获得所参与志愿服务活动必要的物质条件和安全保障；（六）无偿获得志愿服务记录证明；（七）对志愿服务工作提出意见和建议；（八）法律、法规和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_14c79919037a_13 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿参与与其自身能力相适应的志愿服务活动", "获知所参与志愿服务活动的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险", "参加与志愿服务有关的知识、技能培训和安全教育培训", "获得所参与志愿服务活动必要的物质条件和安全保障", "无偿获得志愿服务记录证明", "对志愿服务工作提出意见和建议", "法律、法规和志愿服务组织章程规定的其他权利"]⟩
theorem rule_14c79919037a_13 (e : Evidence) (k : Nat) (s : String) (h : check_14c79919037a_13.items[k]? = some s) :
    (review check_14c79919037a_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14c79919037a_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_14c79919037a_13 e k s h, applicable check_14c79919037a_13 e k s h⟩
example : probes check_14c79919037a_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四十二条（节选）　禁止国有文物收藏单位从事下列活动：（一）将馆藏文物赠与、出租、出售或者抵押、质押给其他单位或者个人；（二）未经依法批准擅自将国有馆藏文物借用给非国有文物收藏单位或者其他单位；（三）篡改、损毁、伪造或者擅自销毁馆藏文物档案；（四）未经依法批准擅自修复、复制、拓印珍贵文物；（五）违法处置馆藏文物或者擅自改变馆藏文物管理用途；（六）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_7a8372014cb8_42 : Rule := ⟨.prohibition, "禁止国有文物收藏单位从事下列活动：", ["将馆藏文物赠与、出租、出售或者抵押、质押给其他单位或者个人", "未经依法批准擅自将国有馆藏文物借用给非国有文物收藏单位或者其他单位", "篡改、损毁、伪造或者擅自销毁馆藏文物档案", "未经依法批准擅自修复、复制、拓印珍贵文物", "违法处置馆藏文物或者擅自改变馆藏文物管理用途", "法律、法规禁止的其他活动"]⟩
theorem rule_7a8372014cb8_42 (e : Evidence) (k : Nat) (s : String) (h : check_7a8372014cb8_42.items[k]? = some s) :
    (review check_7a8372014cb8_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7a8372014cb8_42 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7a8372014cb8_42 e k s h, applicable check_7a8372014cb8_42 e k s h⟩
example : probes check_7a8372014cb8_42 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十二条（节选）　旗县级以上人民政府应当统筹相关部门推进下列机构、场所的无障碍设施建设、改造：（一）特殊教育、康复、福利、养老、残疾人服务等机构；（二）行政机关、事业单位、基层社区的公共服务场所；（三）城市的主要道路及其附属的人行天桥、人行地下通道，广场、公园、绿地、景区、公共卫生间等公共场所；（四）学校、医院、体育馆、图书馆、博物馆、文化馆、影剧院等公共服务场所；（五）机场、车站、轨道交通、客运码头等公共交通服务场所；（六）金融、邮政、公用事业、商业、旅游等营业服务场所；（七）与残疾人、老年人生活、工作密切相关的其他机构、服务场所。
逐项履行核对
-/
def check_98fb0441b9e6_12 : Rule := ⟨.duty, "旗县级以上人民政府应当统筹相关部门推进下列机构、场所的无障碍设施建设、改造：", ["特殊教育、康复、福利、养老、残疾人服务等机构", "行政机关、事业单位、基层社区的公共服务场所", "城市的主要道路及其附属的人行天桥、人行地下通道，广场、公园、绿地、景区、公共卫生间等公共场所", "学校、医院、体育馆、图书馆、博物馆、文化馆、影剧院等公共服务场所", "机场、车站、轨道交通、客运码头等公共交通服务场所", "金融、邮政、公用事业、商业、旅游等营业服务场所", "与残疾人、老年人生活、工作密切相关的其他机构、服务场所"]⟩
theorem rule_98fb0441b9e6_12 (e : Evidence) (k : Nat) (s : String) (h : check_98fb0441b9e6_12.items[k]? = some s) :
    (review check_98fb0441b9e6_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_98fb0441b9e6_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_98fb0441b9e6_12 e k s h, applicable check_98fb0441b9e6_12 e k s h⟩
example : probes check_98fb0441b9e6_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第八条（节选）　旗县级以上档案主管部门依法履行下列职责：（一）宣传贯彻执行有关法律、法规和国家有关方针政策；（二）制定本行政区域档案事业发展规划和档案工作制度并组织实施；（三）组织、指导本行政区域档案理论与科学技术研究、档案宣传教育以及档案工作人员培训；（四）组织、推动本行政区域档案信息化建设；（五）开展监督检查活动,查处档案违法行为;（六）法律、法规规定的其他职责。
逐项分工核对
-/
def check_83290b3f8b79_8 : Rule := ⟨.responsibility, "旗县级以上档案主管部门依法履行下列职责：", ["宣传贯彻执行有关法律、法规和国家有关方针政策", "制定本行政区域档案事业发展规划和档案工作制度并组织实施", "组织、指导本行政区域档案理论与科学技术研究、档案宣传教育以及档案工作人员培训", "组织、推动本行政区域档案信息化建设", "开展监督检查活动,查处档案违法行为", "法律、法规规定的其他职责"]⟩
theorem rule_83290b3f8b79_8 (e : Evidence) (k : Nat) (s : String) (h : check_83290b3f8b79_8.items[k]? = some s) :
    (review check_83290b3f8b79_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_83290b3f8b79_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_83290b3f8b79_8 e k s h, applicable check_83290b3f8b79_8 e k s h⟩
example : probes check_83290b3f8b79_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二十一条（节选）　各级人民政府应当组织有关部门和单位按照森林草原防火规划的要求，进行下列森林草原防火基础建设：（一）在森林草原防火区的国界内侧以及林牧区的集中居民点、工矿企业、仓库、学校、部队营房、重要设施、自然保护区、名胜古迹和革命纪念地周围，设置防火隔离带或者营造防火林带；（二）配备防火交通运输工具、灭火装备器具、瞭望和通讯设施设备等；（三）在森林草原防火区，建设防火瞭望塔（台）；（四）在重点防火地区建设机械防火站，修筑防火道路，建立防火物资储备库，储备必要的防火物资；（五）在森林草原重点防火区，建立火险监测预警系统和预报站点；（六）建立森林草原防火信息网络和指挥系统；（七）开通森林草原防火报警电话12119。
逐项履行核对
-/
def check_462d6246078b_21 : Rule := ⟨.duty, "各级人民政府应当组织有关部门和单位按照森林草原防火规划的要求，进行下列森林草原防火基础建设：", ["在森林草原防火区的国界内侧以及林牧区的集中居民点、工矿企业、仓库、学校、部队营房、重要设施、自然保护区、名胜古迹和革命纪念地周围，设置防火隔离带或者营造防火林带", "配备防火交通运输工具、灭火装备器具、瞭望和通讯设施设备等", "在森林草原防火区，建设防火瞭望塔（台）", "在重点防火地区建设机械防火站，修筑防火道路，建立防火物资储备库，储备必要的防火物资", "在森林草原重点防火区，建立火险监测预警系统和预报站点", "建立森林草原防火信息网络和指挥系统", "开通森林草原防火报警电话12119"]⟩
theorem rule_462d6246078b_21 (e : Evidence) (k : Nat) (s : String) (h : check_462d6246078b_21.items[k]? = some s) :
    (review check_462d6246078b_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_462d6246078b_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_462d6246078b_21 e k s h, applicable check_462d6246078b_21 e k s h⟩
example : probes check_462d6246078b_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第十二条（节选）　消防救援机构应当依法行使消防安全综合监管职能，履行下列职责：（一）定期分析本行政区域消防安全形势，向本级人民政府或者有关部门提出改进消防工作的建议和意见；（二）加强消防法律、法规和消防安全知识的宣传，督促、指导、协助有关单位做好消防宣传教育工作；（三）依法对投入使用、营业前的公众聚集场所消防安全进行检查或者核查；（四）依法进行消防监督检查，确定本行政区域内的消防安全重点单位，监督火灾隐患整改，及时报告、通报重大火灾隐患；（五）依法对专职消防队、志愿消防队等消防组织进行业务指导；（六）调查火灾原因，统计火灾损失，处理火灾事故责任；（七）依法承担重大灾害事故和其他以抢救人员生命为主的应急救援工作;（八）法律、法规规定的其他消防职责。
逐项履行核对
-/
def check_f1006d1b24f5_12 : Rule := ⟨.duty, "消防救援机构应当依法行使消防安全综合监管职能，履行下列职责：", ["定期分析本行政区域消防安全形势，向本级人民政府或者有关部门提出改进消防工作的建议和意见", "加强消防法律、法规和消防安全知识的宣传，督促、指导、协助有关单位做好消防宣传教育工作", "依法对投入使用、营业前的公众聚集场所消防安全进行检查或者核查", "依法进行消防监督检查，确定本行政区域内的消防安全重点单位，监督火灾隐患整改，及时报告、通报重大火灾隐患", "依法对专职消防队、志愿消防队等消防组织进行业务指导", "调查火灾原因，统计火灾损失，处理火灾事故责任", "依法承担重大灾害事故和其他以抢救人员生命为主的应急救援工作", "法律、法规规定的其他消防职责"]⟩
theorem rule_f1006d1b24f5_12 (e : Evidence) (k : Nat) (s : String) (h : check_f1006d1b24f5_12.items[k]? = some s) :
    (review check_f1006d1b24f5_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f1006d1b24f5_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f1006d1b24f5_12 e k s h, applicable check_f1006d1b24f5_12 e k s h⟩
example : probes check_f1006d1b24f5_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十一条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人的服务；（二）提议召开业主大会会议，就物业服务的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权、监督权和收益权；（九）监督住宅专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_3a4804a65aff_11 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同的约定，接受物业服务人的服务", "提议召开业主大会会议，就物业服务的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权、监督权和收益权", "监督住宅专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_3a4804a65aff_11 (e : Evidence) (k : Nat) (s : String) (h : check_3a4804a65aff_11.items[k]? = some s) :
    (review check_3a4804a65aff_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a4804a65aff_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3a4804a65aff_11 e k s h, applicable check_3a4804a65aff_11 e k s h⟩
example : probes check_3a4804a65aff_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第五十二条（节选）　物业服务人享有下列权利：（一）依照物业服务合同和管理制度对物业实行管理；（二）依照物业服务合同的约定收取物业服务费用；（三）可以将物业管理区域内的专项服务业务委托给专业服务企业，但不得将该区域内的全部物业服务一并委托给他人；（四）法律、法规规定和物业服务合同约定的其他权利。
逐项权利核对
-/
def check_3a4804a65aff_52 : Rule := ⟨.right, "物业服务人享有下列权利：", ["依照物业服务合同和管理制度对物业实行管理", "依照物业服务合同的约定收取物业服务费用", "可以将物业管理区域内的专项服务业务委托给专业服务企业，但不得将该区域内的全部物业服务一并委托给他人", "法律、法规规定和物业服务合同约定的其他权利"]⟩
theorem rule_3a4804a65aff_52 (e : Evidence) (k : Nat) (s : String) (h : check_3a4804a65aff_52.items[k]? = some s) :
    (review check_3a4804a65aff_52 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a4804a65aff_52 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3a4804a65aff_52 e k s h, applicable check_3a4804a65aff_52 e k s h⟩
example : probes check_3a4804a65aff_52 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第七条（节选）　旗县级以上社会科学界联合会或者负责社会科学普及工作的机构，履行下列社会科学普及工作职责：（一）协助本级人民政府制定社会科学普及规划和工作计划；（二）组织、协调有关单位和个人开展社会科学普及活动；（三）开展社会科学普及学术研究、队伍建设、人才培训和对外交流合作工作；（四）承担与社会科学普及相关的其他工作。
逐项分工核对
-/
def check_2b2d1807d4ea_7 : Rule := ⟨.responsibility, "旗县级以上社会科学界联合会或者负责社会科学普及工作的机构，履行下列社会科学普及工作职责：", ["协助本级人民政府制定社会科学普及规划和工作计划", "组织、协调有关单位和个人开展社会科学普及活动", "开展社会科学普及学术研究、队伍建设、人才培训和对外交流合作工作", "承担与社会科学普及相关的其他工作"]⟩
theorem rule_2b2d1807d4ea_7 (e : Evidence) (k : Nat) (s : String) (h : check_2b2d1807d4ea_7.items[k]? = some s) :
    (review check_2b2d1807d4ea_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b2d1807d4ea_7 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_2b2d1807d4ea_7 e k s h, applicable check_2b2d1807d4ea_7 e k s h⟩
example : probes check_2b2d1807d4ea_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十四条（节选）　市场监督管理部门进行监督检查时，可以行使下列职权：（一）询问有关当事人，调查与被监督的计量行为有关的活动；（二）进入生产、经营场所或者被监督物品存放地进行现场勘验、检查，按照规定抽取样品；（三）查阅、复制、摘录与计量有关的凭证、账册、票据、合同、文件或者图纸等资料；（四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁。
逐项职权核对
-/
def check_67c8054eef66_24 : Rule := ⟨.power, "市场监督管理部门进行监督检查时，可以行使下列职权：", ["询问有关当事人，调查与被监督的计量行为有关的活动", "进入生产、经营场所或者被监督物品存放地进行现场勘验、检查，按照规定抽取样品", "查阅、复制、摘录与计量有关的凭证、账册、票据、合同、文件或者图纸等资料", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁"]⟩
theorem rule_67c8054eef66_24 (e : Evidence) (k : Nat) (s : String) (h : check_67c8054eef66_24.items[k]? = some s) :
    (review check_67c8054eef66_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_67c8054eef66_24 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_67c8054eef66_24 e k s h, applicable check_67c8054eef66_24 e k s h⟩
example : probes check_67c8054eef66_24 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二十条（节选）　保护单位享有下列权利：（一）合理利用非物质文化遗产代表性项目，提供相关产品和服务；（二）参加非公益性活动并获取相应的报酬；（三）推荐非物质文化遗产代表性项目的代表性传承人。
逐项权利核对
-/
def check_6aff1fe5dfaf_20 : Rule := ⟨.right, "保护单位享有下列权利：", ["合理利用非物质文化遗产代表性项目，提供相关产品和服务", "参加非公益性活动并获取相应的报酬", "推荐非物质文化遗产代表性项目的代表性传承人"]⟩
theorem rule_6aff1fe5dfaf_20 (e : Evidence) (k : Nat) (s : String) (h : check_6aff1fe5dfaf_20.items[k]? = some s) :
    (review check_6aff1fe5dfaf_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6aff1fe5dfaf_20 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6aff1fe5dfaf_20 e k s h, applicable check_6aff1fe5dfaf_20 e k s h⟩
example : probes check_6aff1fe5dfaf_20 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二十六条（节选）　代表性传承人享有下列权利：（一）合理利用非物质文化遗产代表性项目，提供相关产品和服务；（二）向相关部门或者机构申请支持，提出保护建议；（三）取得与传承、传播工作或者其他活动相应的报酬。
逐项权利核对
-/
def check_6aff1fe5dfaf_26 : Rule := ⟨.right, "代表性传承人享有下列权利：", ["合理利用非物质文化遗产代表性项目，提供相关产品和服务", "向相关部门或者机构申请支持，提出保护建议", "取得与传承、传播工作或者其他活动相应的报酬"]⟩
theorem rule_6aff1fe5dfaf_26 (e : Evidence) (k : Nat) (s : String) (h : check_6aff1fe5dfaf_26.items[k]? = some s) :
    (review check_6aff1fe5dfaf_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6aff1fe5dfaf_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6aff1fe5dfaf_26 e k s h, applicable check_6aff1fe5dfaf_26 e k s h⟩
example : probes check_6aff1fe5dfaf_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十一条（节选）　旗县级以上人民代表大会应当加强对转移支付资金的审查，重点审查下列内容：（一）转移支付政策是否体现各地区财政平衡及基本公共服务均等化原则；（二）转移支付资金结构是否优化；（三）财政部门是否依法及时足额下达转移支付资金额度；（四）财政部门是否将上级提前下达的转移支付编入预算。
逐项履行核对
-/
def check_2d1d29bf5950_21 : Rule := ⟨.duty, "旗县级以上人民代表大会应当加强对转移支付资金的审查，重点审查下列内容：", ["转移支付政策是否体现各地区财政平衡及基本公共服务均等化原则", "转移支付资金结构是否优化", "财政部门是否依法及时足额下达转移支付资金额度", "财政部门是否将上级提前下达的转移支付编入预算"]⟩
theorem rule_2d1d29bf5950_21 (e : Evidence) (k : Nat) (s : String) (h : check_2d1d29bf5950_21.items[k]? = some s) :
    (review check_2d1d29bf5950_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2d1d29bf5950_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2d1d29bf5950_21 e k s h, applicable check_2d1d29bf5950_21 e k s h⟩
example : probes check_2d1d29bf5950_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十二条（节选）　旗县级以上人民代表大会应当加强对部门预算草案和开发区（园区）预算草案的审查，重点审查下列内容：（一）部门预算和开发区（园区）预算的编制是否合法、科学、真实和完整；（二）支出预算安排是否与支出政策相衔接；（三）非税收入预算编制是否科学合理；（四）项目库建设情况，项目支出预算绩效目标的设定、评价及运用情况；（五）完成预算的保障措施是否具体适当；（六）应当重点审查的其他内容。
逐项履行核对
-/
def check_2d1d29bf5950_22 : Rule := ⟨.duty, "旗县级以上人民代表大会应当加强对部门预算草案和开发区（园区）预算草案的审查，重点审查下列内容：", ["部门预算和开发区（园区）预算的编制是否合法、科学、真实和完整", "支出预算安排是否与支出政策相衔接", "非税收入预算编制是否科学合理", "项目库建设情况，项目支出预算绩效目标的设定、评价及运用情况", "完成预算的保障措施是否具体适当", "应当重点审查的其他内容"]⟩
theorem rule_2d1d29bf5950_22 (e : Evidence) (k : Nat) (s : String) (h : check_2d1d29bf5950_22.items[k]? = some s) :
    (review check_2d1d29bf5950_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2d1d29bf5950_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2d1d29bf5950_22 e k s h, applicable check_2d1d29bf5950_22 e k s h⟩
example : probes check_2d1d29bf5950_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
