import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第六条（节选）　在人民调解活动中，当事人享有下列权利：（一）自主决定接受、不接受或者终止调解；（二）要求有关调解人员回避；（三）表达真实意愿，提出合理要求，不受压制强迫；（四）自愿达成调解协议。
逐项权利核对
-/
def check_b40bb51e2733_6 : Rule := ⟨.right, "在人民调解活动中，当事人享有下列权利：", ["自主决定接受、不接受或者终止调解", "要求有关调解人员回避", "表达真实意愿，提出合理要求，不受压制强迫", "自愿达成调解协议"]⟩
theorem rule_b40bb51e2733_6 (e : Evidence) (k : Nat) (s : String) (h : check_b40bb51e2733_6.items[k]? = some s) :
    (review check_b40bb51e2733_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b40bb51e2733_6 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b40bb51e2733_6 e k s h, applicable check_b40bb51e2733_6 e k s h⟩
example : probes check_b40bb51e2733_6 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第九条（节选）　职工代表大会行使下列职权：（一）听取企业经营管理及发展规划的报告，提出意见和建议；（二）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见和建议；（三）审议通过集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（四）审查监督企业履行劳动合同、集体合同和专项合同的情况，执行最低工资标准和缴纳社会保险费用的情况，执行职工代表大会决议和办理职工代表大会提案的情况，实行厂务公开的情况；（五）监督职工董事、职工监事和参加集体协商的职工方代表履行职责情况；（六）推选和推荐劳动模范和先进工作者;（七）法律、法规规定的其他职权。
逐项职权核对
-/
def check_33061315807e_9 : Rule := ⟨.power, "职工代表大会行使下列职权：", ["听取企业经营管理及发展规划的报告，提出意见和建议", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见和建议", "审议通过集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "审查监督企业履行劳动合同、集体合同和专项合同的情况，执行最低工资标准和缴纳社会保险费用的情况，执行职工代表大会决议和办理职工代表大会提案的情况，实行厂务公开的情况", "监督职工董事、职工监事和参加集体协商的职工方代表履行职责情况", "推选和推荐劳动模范和先进工作者", "法律、法规规定的其他职权"]⟩
theorem rule_33061315807e_9 (e : Evidence) (k : Nat) (s : String) (h : check_33061315807e_9.items[k]? = some s) :
    (review check_33061315807e_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_33061315807e_9 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_33061315807e_9 e k s h, applicable check_33061315807e_9 e k s h⟩
example : probes check_33061315807e_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十五条（节选）　禁止在公路、公路用地范围内从事下列活动：（一）打场晒粮、晒物、种植作物、放养牲畜、焚烧物品；（二）倾倒垃圾，堆放物品或者其他非公路养护维修施工材料；（三）损坏公路排水设施或者利用公路排灌水；（四）挖沟、挖沙、采石、取土和采空作业；（五）摆摊设点，设置维修场、洗车场、加水点及影响公路畅通的障碍物；（六）将公路作为检验车辆制动性能的试车场地；（七）其他影响公路完好、安全和畅通的活动。
逐项禁令核对
-/
def check_15f3f914075c_15 : Rule := ⟨.prohibition, "禁止在公路、公路用地范围内从事下列活动：", ["打场晒粮、晒物、种植作物、放养牲畜、焚烧物品", "倾倒垃圾，堆放物品或者其他非公路养护维修施工材料", "损坏公路排水设施或者利用公路排灌水", "挖沟、挖沙、采石、取土和采空作业", "摆摊设点，设置维修场、洗车场、加水点及影响公路畅通的障碍物", "将公路作为检验车辆制动性能的试车场地", "其他影响公路完好、安全和畅通的活动"]⟩
theorem rule_15f3f914075c_15 (e : Evidence) (k : Nat) (s : String) (h : check_15f3f914075c_15.items[k]? = some s) :
    (review check_15f3f914075c_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_15f3f914075c_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_15f3f914075c_15 e k s h, applicable check_15f3f914075c_15 e k s h⟩
example : probes check_15f3f914075c_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第二十四条（节选）　司法鉴定人享有下列权利：（一）查阅、调取与司法鉴定事项有关的资料，询问有关当事人、证人等；（二）要求委托人无偿提供和补充司法鉴定所需的鉴定材料；（三）进行司法鉴定所必需的检验、检查和模拟实验，参与委托人依法组织的勘查；（四）拒绝承担所在机构指派的不合法、不具备司法鉴定条件或者超出登记执业范围的司法鉴定事项；（五）拒绝解决、回答与司法鉴定无关的问题；（六）司法鉴定意见不一致时，保留不同意见；（七）参加司法鉴定业务培训和继续教育；（八）获得合法报酬；（九）法律、法规和规章规定的其他权利。
逐项权利核对
-/
def check_10e746c3e530_24 : Rule := ⟨.right, "司法鉴定人享有下列权利：", ["查阅、调取与司法鉴定事项有关的资料，询问有关当事人、证人等", "要求委托人无偿提供和补充司法鉴定所需的鉴定材料", "进行司法鉴定所必需的检验、检查和模拟实验，参与委托人依法组织的勘查", "拒绝承担所在机构指派的不合法、不具备司法鉴定条件或者超出登记执业范围的司法鉴定事项", "拒绝解决、回答与司法鉴定无关的问题", "司法鉴定意见不一致时，保留不同意见", "参加司法鉴定业务培训和继续教育", "获得合法报酬", "法律、法规和规章规定的其他权利"]⟩
theorem rule_10e746c3e530_24 (e : Evidence) (k : Nat) (s : String) (h : check_10e746c3e530_24.items[k]? = some s) :
    (review check_10e746c3e530_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_10e746c3e530_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_10e746c3e530_24 e k s h, applicable check_10e746c3e530_24 e k s h⟩
example : probes check_10e746c3e530_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十条（节选）　禁止占用耕地从事下列活动：（一）建窑、建坟；（二）擅自建房、挖砂、采石、采矿、取土等；（三）违规绿化造林、挖湖造景、从事非农业建设；（四）超标准建设绿色通道；（五）法律、法规规定的其他行为。
逐项禁令核对
-/
def check_97e01ac587f5_20 : Rule := ⟨.prohibition, "禁止占用耕地从事下列活动：", ["建窑、建坟", "擅自建房、挖砂、采石、采矿、取土等", "违规绿化造林、挖湖造景、从事非农业建设", "超标准建设绿色通道", "法律、法规规定的其他行为"]⟩
theorem rule_97e01ac587f5_20 (e : Evidence) (k : Nat) (s : String) (h : check_97e01ac587f5_20.items[k]? = some s) :
    (review check_97e01ac587f5_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_97e01ac587f5_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_97e01ac587f5_20 e k s h, applicable check_97e01ac587f5_20 e k s h⟩
example : probes check_97e01ac587f5_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十一条（节选）　禁止占用永久基本农田从事下列活动：（一）发展林果业和挖塘养鱼；（二）建设绿化带；（三）种植苗木、草皮等用于绿化装饰以及其他破坏耕作层的植物；（四）堆放固体废弃物，填埋垃圾；（五）扩大自然保护地；（六）建设畜禽养殖设施、水产养殖设施和破坏耕作层的种植业设施；（七）法律、法规规定的其他行为。
逐项禁令核对
-/
def check_97e01ac587f5_21 : Rule := ⟨.prohibition, "禁止占用永久基本农田从事下列活动：", ["发展林果业和挖塘养鱼", "建设绿化带", "种植苗木、草皮等用于绿化装饰以及其他破坏耕作层的植物", "堆放固体废弃物，填埋垃圾", "扩大自然保护地", "建设畜禽养殖设施、水产养殖设施和破坏耕作层的种植业设施", "法律、法规规定的其他行为"]⟩
theorem rule_97e01ac587f5_21 (e : Evidence) (k : Nat) (s : String) (h : check_97e01ac587f5_21.items[k]? = some s) :
    (review check_97e01ac587f5_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_97e01ac587f5_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_97e01ac587f5_21 e k s h, applicable check_97e01ac587f5_21 e k s h⟩
example : probes check_97e01ac587f5_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_934efe060df5_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_934efe060df5_7 (e : Evidence) (k : Nat) (s : String) (h : check_934efe060df5_7.items[k]? = some s) :
    (review check_934efe060df5_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_934efe060df5_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_934efe060df5_7 e k s h, applicable check_934efe060df5_7 e k s h⟩
example : probes check_934efe060df5_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第三十五条（节选）　业主委员会应当建立信息公开制度，定期在物业管理区域内向业主公布下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同等物业管理中的各项决定和重大事项；（四）专项维修资金的筹集和使用情况；（五）物业共有部分的使用和收益情况；（六）占用业主共有的道路或者其他场地用于停放车辆车位的使用、经营情况；（七）业主大会、业主委员会工作经费和工作补贴的筹集、使用情况；（八）其他应当向业主公开的情况和资料。
逐项履行核对
-/
def check_e5747f0801cf_35 : Rule := ⟨.duty, "业主委员会应当建立信息公开制度，定期在物业管理区域内向业主公布下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同等物业管理中的各项决定和重大事项", "专项维修资金的筹集和使用情况", "物业共有部分的使用和收益情况", "占用业主共有的道路或者其他场地用于停放车辆车位的使用、经营情况", "业主大会、业主委员会工作经费和工作补贴的筹集、使用情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_e5747f0801cf_35 (e : Evidence) (k : Nat) (s : String) (h : check_e5747f0801cf_35.items[k]? = some s) :
    (review check_e5747f0801cf_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e5747f0801cf_35 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e5747f0801cf_35 e k s h, applicable check_e5747f0801cf_35 e k s h⟩
example : probes check_e5747f0801cf_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十条（节选）　矿区范围确定后，采矿权申请人应当在矿区范围预留期内完成下列工作：（一）办理矿山建设项目立项和企业设立手续；（二）编制可行性研究报告或者矿产资源开发利用方案。
逐项履行核对
-/
def check_06a1ef19c08b_30 : Rule := ⟨.duty, "矿区范围确定后，采矿权申请人应当在矿区范围预留期内完成下列工作：", ["办理矿山建设项目立项和企业设立手续", "编制可行性研究报告或者矿产资源开发利用方案"]⟩
theorem rule_06a1ef19c08b_30 (e : Evidence) (k : Nat) (s : String) (h : check_06a1ef19c08b_30.items[k]? = some s) :
    (review check_06a1ef19c08b_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_06a1ef19c08b_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_06a1ef19c08b_30 e k s h, applicable check_06a1ef19c08b_30 e k s h⟩
example : probes check_06a1ef19c08b_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十九条（节选）　行政机构设立时应当制定编制方案，行政机构编制方案包括下列事项：（一）编制定额和人员结构比例；（二）机构领导职数及其内设机构领导职数。
逐项履行核对
-/
def check_889904a46535_19 : Rule := ⟨.duty, "行政机构设立时应当制定编制方案，行政机构编制方案包括下列事项：", ["编制定额和人员结构比例", "机构领导职数及其内设机构领导职数"]⟩
theorem rule_889904a46535_19 (e : Evidence) (k : Nat) (s : String) (h : check_889904a46535_19.items[k]? = some s) :
    (review check_889904a46535_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_889904a46535_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_889904a46535_19 e k s h, applicable check_889904a46535_19 e k s h⟩
example : probes check_889904a46535_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第二十六条（节选）　代表性项目保护单位应当履行下列职责：（一）制定并实施项目保护计划，定期报告项目保护情况并接受监督；（二）收集保管与项目有关的实物、资料，并登记、整理、建档;（三）保护与项目有关的实物、场所和文字、音像等资料;（四）开展项目传承、展示、展演、学术研究等活动;（五）培养、推荐非物质文化遗产代表性传承人；（六）其他依法应当履行的职责。
逐项履行核对
-/
def check_5c83bb455641_26 : Rule := ⟨.duty, "代表性项目保护单位应当履行下列职责：", ["制定并实施项目保护计划，定期报告项目保护情况并接受监督", "收集保管与项目有关的实物、资料，并登记、整理、建档", "保护与项目有关的实物、场所和文字、音像等资料", "开展项目传承、展示、展演、学术研究等活动", "培养、推荐非物质文化遗产代表性传承人", "其他依法应当履行的职责"]⟩
theorem rule_5c83bb455641_26 (e : Evidence) (k : Nat) (s : String) (h : check_5c83bb455641_26.items[k]? = some s) :
    (review check_5c83bb455641_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5c83bb455641_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5c83bb455641_26 e k s h, applicable check_5c83bb455641_26 e k s h⟩
example : probes check_5c83bb455641_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会对预算执行情况应当重点监督下列内容：（一）执行本级人民代表大会及其常务委员会决议、决定情况；（二）重点收支政策贯彻实施、重点领域财政资金分配和使用、重大财税改革和政策调整、重大投资项目落实情况；（三）政府债券的发行和使用情况、举债项目的执行和资金管理情况、重大政策措施的落实落地情况，资金使用绩效等情况；（四）上级转移支付资金的安排和使用情况、对下级转移支付情况；（五）部门预算执行及绩效目标实现程度；（六）预算资金安排及使用绩效情况；（七）其他与预算执行有关的重要情况。
逐项履行核对
-/
def check_0da8de37db15_23 : Rule := ⟨.duty, "县级以上人民代表大会常务委员会对预算执行情况应当重点监督下列内容：", ["执行本级人民代表大会及其常务委员会决议、决定情况", "重点收支政策贯彻实施、重点领域财政资金分配和使用、重大财税改革和政策调整、重大投资项目落实情况", "政府债券的发行和使用情况、举债项目的执行和资金管理情况、重大政策措施的落实落地情况，资金使用绩效等情况", "上级转移支付资金的安排和使用情况、对下级转移支付情况", "部门预算执行及绩效目标实现程度", "预算资金安排及使用绩效情况", "其他与预算执行有关的重要情况"]⟩
theorem rule_0da8de37db15_23 (e : Evidence) (k : Nat) (s : String) (h : check_0da8de37db15_23.items[k]? = some s) :
    (review check_0da8de37db15_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0da8de37db15_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0da8de37db15_23 e k s h, applicable check_0da8de37db15_23 e k s h⟩
example : probes check_0da8de37db15_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十二条（节选）　高速公路建设资金可以采取下列方式筹集:（一）财政拨款，包括依法征税筹集的建设专项资金转为的财政拨款；（二）政府举债；（三）国内外企业或者其他组织、个人的投资、捐款；（四）依法出让高速公路收费权的收入；（五）开发、经营高速公路的企业依法发行的股票、债券；（六）符合法律或者国务院规定的其他方式。
逐项权限核对
-/
def check_32250ed8d37c_12 : Rule := ⟨.option, "高速公路建设资金可以采取下列方式筹集:", ["财政拨款，包括依法征税筹集的建设专项资金转为的财政拨款", "政府举债", "国内外企业或者其他组织、个人的投资、捐款", "依法出让高速公路收费权的收入", "开发、经营高速公路的企业依法发行的股票、债券", "符合法律或者国务院规定的其他方式"]⟩
theorem rule_32250ed8d37c_12 (e : Evidence) (k : Nat) (s : String) (h : check_32250ed8d37c_12.items[k]? = some s) :
    (review check_32250ed8d37c_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32250ed8d37c_12 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_32250ed8d37c_12 e k s h, applicable check_32250ed8d37c_12 e k s h⟩
example : probes check_32250ed8d37c_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
