import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第五条（节选）　乡镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行；（二）在职权范围内通过和发布决议；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的财政预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议乡镇人民政府的工作报告；（九）听取和审议乡镇人民代表大会主席团的工作报告；（十）撤销乡镇人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
清单职权适用
-/
def check_42ec4a660a56_5 : Rule := ⟨.power, "乡镇人民代表大会行使下列职权：", ["在本行政区域内，保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行", "在职权范围内通过和发布决议", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的财政预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议乡镇人民政府的工作报告", "听取和审议乡镇人民代表大会主席团的工作报告", "撤销乡镇人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_42ec4a660a56_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_42ec4a660a56_5.items[k]? = some s) (a : eligible e s) :
    review check_42ec4a660a56_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_42ec4a660a56_5 e k s h a
example : tests check_42ec4a660a56_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十七条（节选）　县级以上人民政府人力资源社会保障部门对人力资源市场实施监督检查时，可以采取下列措施：（一）进入被检查单位的生产经营场所进行检查；（二）就监督检查事项询问有关人员；（三）要求提供与监督检查事项有关的文件资料并作出说明；（四）采取记录、录音、录像、照相或者复制等方式收集证据；（五）法律、法规规定可以采取的其他监督检查措施。
清单许可适用
-/
def check_06004adb6b71_27 : Rule := ⟨.option, "县级以上人民政府人力资源社会保障部门对人力资源市场实施监督检查时，可以采取下列措施：", ["进入被检查单位的生产经营场所进行检查", "就监督检查事项询问有关人员", "要求提供与监督检查事项有关的文件资料并作出说明", "采取记录、录音、录像、照相或者复制等方式收集证据", "法律、法规规定可以采取的其他监督检查措施"]⟩
theorem rule_06004adb6b71_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_06004adb6b71_27.items[k]? = some s) (a : eligible e s) :
    review check_06004adb6b71_27 e (k+1) = resolve .option (e.acted s) :=
  applicable check_06004adb6b71_27 e k s h a
example : tests check_06004adb6b71_27 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第三十二条（节选）　县级以上人民政府价格主管部门进行价格监督检查时，依法行使下列职权：（一）询问当事人和有关人员，并要求其提供证明材料和有关其他资料；（二）查询、复制账簿、单据、凭证、文件、计算机存储信息及其他资料，核对与价格违法行为有关的银行资料；（三）检查与价格违法行为有关的财物，必要时经价格主管部门负责人同意，可以责令当事人暂停相关营业；（四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存。
清单职权适用
-/
def check_44b241a4025d_32 : Rule := ⟨.power, "县级以上人民政府价格主管部门进行价格监督检查时，依法行使下列职权：", ["询问当事人和有关人员，并要求其提供证明材料和有关其他资料", "查询、复制账簿、单据、凭证、文件、计算机存储信息及其他资料，核对与价格违法行为有关的银行资料", "检查与价格违法行为有关的财物，必要时经价格主管部门负责人同意，可以责令当事人暂停相关营业", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存"]⟩
theorem rule_44b241a4025d_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_44b241a4025d_32.items[k]? = some s) (a : eligible e s) :
    review check_44b241a4025d_32 e (k+1) = resolve .power (e.acted s) :=
  applicable check_44b241a4025d_32 e k s h a
example : tests check_44b241a4025d_32 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十四条（节选）　县级以上人民政府营商环境主管部门可以采取下列方式开展优化营商环境监督工作：（一）开展督查检查、明察暗访；（二）向有关单位和个人了解情况，收集、调取证据；（三）约谈有关单位负责人；（四）向有关机关提出处理建议；（五）法律、法规、规章规定的其他监督方式。
清单许可适用
-/
def check_383ee5cc2574_54 : Rule := ⟨.option, "县级以上人民政府营商环境主管部门可以采取下列方式开展优化营商环境监督工作：", ["开展督查检查、明察暗访", "向有关单位和个人了解情况，收集、调取证据", "约谈有关单位负责人", "向有关机关提出处理建议", "法律、法规、规章规定的其他监督方式"]⟩
theorem rule_383ee5cc2574_54 (e : Evidence) (k : Nat) (s : String)
    (h : check_383ee5cc2574_54.items[k]? = some s) (a : eligible e s) :
    review check_383ee5cc2574_54 e (k+1) = resolve .option (e.acted s) :=
  applicable check_383ee5cc2574_54 e k s h a
example : tests check_383ee5cc2574_54 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第十条（节选）　省、自治州、设区的市人民政府编制的土地利用总体规划应当包括以下主要内容：（一）土地利用现状和土地供需趋势分析；（二）土地利用目标；（三）土地利用结构调整和布局方案；（四）各类、各区域用地控制指标；（五）基本农田保护面积；（六）实施土地利用总体规划的措施。
清单义务适用
-/
def check_7d17c1adf523_10 : Rule := ⟨.duty, "省、自治州、设区的市人民政府编制的土地利用总体规划应当包括以下主要内容：", ["土地利用现状和土地供需趋势分析", "土地利用目标", "土地利用结构调整和布局方案", "各类、各区域用地控制指标", "基本农田保护面积", "实施土地利用总体规划的措施"]⟩
theorem rule_7d17c1adf523_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_7d17c1adf523_10.items[k]? = some s) (a : eligible e s) :
    review check_7d17c1adf523_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7d17c1adf523_10 e k s h a
example : tests check_7d17c1adf523_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第十一条（节选）　县级人民政府编制的土地利用总体规划应当包括以下主要内容：（一）土地利用总体规划目标和任务；（二）土地利用现状、结构和区域布局；（三）土地利用区的划分和土地用途的确定；（四）基本农田保护区的划定；（五）土地利用指标的分解；（六）预留能源、交通、水利等重点建设项目用地；（七）土地整理、复垦、开发、保护的阶段目标；（八）实施土地利用总体规划的措施。
清单义务适用
-/
def check_7d17c1adf523_11 : Rule := ⟨.duty, "县级人民政府编制的土地利用总体规划应当包括以下主要内容：", ["土地利用总体规划目标和任务", "土地利用现状、结构和区域布局", "土地利用区的划分和土地用途的确定", "基本农田保护区的划定", "土地利用指标的分解", "预留能源、交通、水利等重点建设项目用地", "土地整理、复垦、开发、保护的阶段目标", "实施土地利用总体规划的措施"]⟩
theorem rule_7d17c1adf523_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_7d17c1adf523_11.items[k]? = some s) (a : eligible e s) :
    review check_7d17c1adf523_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7d17c1adf523_11 e k s h a
example : tests check_7d17c1adf523_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第十三条（节选）　地方金融组织不得从事下列活动：（一）吸收或者变相吸收公众存款；（二）出借、出租或者变相出借、出租经营许可证或者相关审批文件；（三）非法开展受托投资、自营贷款、受托发放贷款等业务；（四）非法发行或者代理销售理财、信托计划等资产管理产品；（五）超出核准的业务范围开展金融业务；（六）法律、法规和国家规定禁止从事的其他活动。
清单禁止适用
-/
def check_3267d4dc36fb_13 : Rule := ⟨.prohibition, "地方金融组织不得从事下列活动：", ["吸收或者变相吸收公众存款", "出借、出租或者变相出借、出租经营许可证或者相关审批文件", "非法开展受托投资、自营贷款、受托发放贷款等业务", "非法发行或者代理销售理财、信托计划等资产管理产品", "超出核准的业务范围开展金融业务", "法律、法规和国家规定禁止从事的其他活动"]⟩
theorem rule_3267d4dc36fb_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_3267d4dc36fb_13.items[k]? = some s) (a : eligible e s) :
    review check_3267d4dc36fb_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_3267d4dc36fb_13 e k s h a
example : tests check_3267d4dc36fb_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十条（节选）　申请引入外来物种的，应当提交下列材料：（一）申请书及引入外来物种的目的说明；（二）申请人身份的有效证明文件；（三）引入合同或者协议，属于委托引入的，还应当提供委托代理合同或者协议。
清单义务适用
-/
def check_a23e6517915b_10 : Rule := ⟨.duty, "申请引入外来物种的，应当提交下列材料：", ["申请书及引入外来物种的目的说明", "申请人身份的有效证明文件", "引入合同或者协议，属于委托引入的，还应当提供委托代理合同或者协议"]⟩
theorem rule_a23e6517915b_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_a23e6517915b_10.items[k]? = some s) (a : eligible e s) :
    review check_a23e6517915b_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a23e6517915b_10 e k s h a
example : tests check_a23e6517915b_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第八条（节选）　移民工作应当遵循以下原则：（一）以人为本，保障移民的合法权益，满足移民生存与发展的需求；（二）顾全大局，服从国家整体安排，兼顾国家、集体和个人的利益；（三）节约利用土地，合理规划工程占地，控制移民规模；（四）可持续发展，与资源综合开发利用、生态环境保护相协调；（五）因地制宜，统筹规划。
清单义务适用
-/
def check_154248f7cd84_8 : Rule := ⟨.duty, "移民工作应当遵循以下原则：", ["以人为本，保障移民的合法权益，满足移民生存与发展的需求", "顾全大局，服从国家整体安排，兼顾国家、集体和个人的利益", "节约利用土地，合理规划工程占地，控制移民规模", "可持续发展，与资源综合开发利用、生态环境保护相协调", "因地制宜，统筹规划"]⟩
theorem rule_154248f7cd84_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_154248f7cd84_8.items[k]? = some s) (a : eligible e s) :
    review check_154248f7cd84_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_154248f7cd84_8 e k s h a
example : tests check_154248f7cd84_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十九条（节选）　城镇移民房屋搬迁，可以采取下列方式：（一）统一规划，限额用地，补偿到户，由移民联户自建；（二）经移民本人申请，实行货币安置；（三）依照规划集中统一建设，实行产权调换，结构和面积价差找补结算。
清单许可适用
-/
def check_154248f7cd84_19 : Rule := ⟨.option, "城镇移民房屋搬迁，可以采取下列方式：", ["统一规划，限额用地，补偿到户，由移民联户自建", "经移民本人申请，实行货币安置", "依照规划集中统一建设，实行产权调换，结构和面积价差找补结算"]⟩
theorem rule_154248f7cd84_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_154248f7cd84_19.items[k]? = some s) (a : eligible e s) :
    review check_154248f7cd84_19 e (k+1) = resolve .option (e.acted s) :=
  applicable check_154248f7cd84_19 e k s h a
example : tests check_154248f7cd84_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第十二条（节选）　生产经营单位的主要负责人应当履行下列安全生产职责：（一）建立健全并落实本单位全员安全生产责任制，对其他负责人履行安全生产职责情况进行监督检查和考核；（二）定期召开安全生产会议，分析安全生产形势，研究解决安全生产重大问题；（三）定期组织安全生产检查，及时排查、治理事故隐患，落实事故防范措施；（四）每年至少组织并参与一次本单位生产安全事故应急救援演练；（五）《中华人民共和国安全生产法》等法律法规规定的其他安全生产职责。
清单义务适用
-/
def check_a33ab50857a3_12 : Rule := ⟨.duty, "生产经营单位的主要负责人应当履行下列安全生产职责：", ["建立健全并落实本单位全员安全生产责任制，对其他负责人履行安全生产职责情况进行监督检查和考核", "定期召开安全生产会议，分析安全生产形势，研究解决安全生产重大问题", "定期组织安全生产检查，及时排查、治理事故隐患，落实事故防范措施", "每年至少组织并参与一次本单位生产安全事故应急救援演练", "《中华人民共和国安全生产法》等法律法规规定的其他安全生产职责"]⟩
theorem rule_a33ab50857a3_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a33ab50857a3_12.items[k]? = some s) (a : eligible e s) :
    review check_a33ab50857a3_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a33ab50857a3_12 e k s h a
example : tests check_a33ab50857a3_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第十五条（节选）　生产经营单位的安全生产管理机构和安全生产管理人员应当履行下列安全生产职责：（一）参与本单位涉及安全生产的经营决策，提出改进安全生产的建议，督促落实安全生产投入；（二）组织全员安全生产责任制度的制定和考核；（三）组织落实本单位安全风险分级管控和事故隐患排查治理制度；（四）监督本单位劳动防护用品的采购、发放、使用和管理，督促劳动防护措施的执行；（五）参与本单位新建、改建、扩建工程项目的安全设施的设计审查、竣工验收；（六）负责审核承包、承租单位的安全生产资质和条件，督促承包、承租单位履行安全生产职责；（七）《中华人民共和国安全生产法》等法律法规规定的其他安全生产职责。
清单义务适用
-/
def check_a33ab50857a3_15 : Rule := ⟨.duty, "生产经营单位的安全生产管理机构和安全生产管理人员应当履行下列安全生产职责：", ["参与本单位涉及安全生产的经营决策，提出改进安全生产的建议，督促落实安全生产投入", "组织全员安全生产责任制度的制定和考核", "组织落实本单位安全风险分级管控和事故隐患排查治理制度", "监督本单位劳动防护用品的采购、发放、使用和管理，督促劳动防护措施的执行", "参与本单位新建、改建、扩建工程项目的安全设施的设计审查、竣工验收", "负责审核承包、承租单位的安全生产资质和条件，督促承包、承租单位履行安全生产职责", "《中华人民共和国安全生产法》等法律法规规定的其他安全生产职责"]⟩
theorem rule_a33ab50857a3_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a33ab50857a3_15.items[k]? = some s) (a : eligible e s) :
    review check_a33ab50857a3_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a33ab50857a3_15 e k s h a
example : tests check_a33ab50857a3_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二十二条（节选）　委托合同除应当具备合同的一般条款外，还应当载明以下事项：（一）双方对会计资料合法、真实、准确、完整应当承担的责任；（二）会计凭证传送和签收手续；（三）编制和提供会计报表的要求；（四）会计档案的保管要求。
清单义务适用
-/
def check_a645d43621d8_22 : Rule := ⟨.duty, "委托合同除应当具备合同的一般条款外，还应当载明以下事项：", ["双方对会计资料合法、真实、准确、完整应当承担的责任", "会计凭证传送和签收手续", "编制和提供会计报表的要求", "会计档案的保管要求"]⟩
theorem rule_a645d43621d8_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_a645d43621d8_22.items[k]? = some s) (a : eligible e s) :
    review check_a645d43621d8_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a645d43621d8_22 e k s h a
example : tests check_a645d43621d8_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十三条（节选）　对严格管控类农用地地块，县级以上人民政府农业农村、林业主管部门应当依法采取下列风险管控措施：（一）划定特定农产品禁止生产区域；（二）引导农业生产经营主体合理选择和调整种植结构，有序开展退耕还湿、还林、还草；（三）法律法规规定的其他风险管控措施。
清单义务适用
-/
def check_08778ddacb4f_13 : Rule := ⟨.duty, "对严格管控类农用地地块，县级以上人民政府农业农村、林业主管部门应当依法采取下列风险管控措施：", ["划定特定农产品禁止生产区域", "引导农业生产经营主体合理选择和调整种植结构，有序开展退耕还湿、还林、还草", "法律法规规定的其他风险管控措施"]⟩
theorem rule_08778ddacb4f_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_08778ddacb4f_13.items[k]? = some s) (a : eligible e s) :
    review check_08778ddacb4f_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_08778ddacb4f_13 e k s h a
example : tests check_08778ddacb4f_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第十八条（节选）　县级以上人民政府应当采取下列助学措施：（一）对困难残疾幼儿发放入园补助；（二）对义务教育阶段残疾学生免除学杂费、教科书费、住宿费，对寄宿的困难残疾学生补助生活费；（三）对高中阶段困难残疾学生免除学杂费；（四）对高中阶段和普通高等学校、特殊教育学校的残疾学生给予资助；（五）将普通高等学校全日制和中等职业学校一、二年级在校残疾学生，普通高中和特殊教育学校职业高中班（部）就读的残疾学生，优先纳入国家助学金资助范围。
清单义务适用
-/
def check_8ff6bb81b949_18 : Rule := ⟨.duty, "县级以上人民政府应当采取下列助学措施：", ["对困难残疾幼儿发放入园补助", "对义务教育阶段残疾学生免除学杂费、教科书费、住宿费，对寄宿的困难残疾学生补助生活费", "对高中阶段困难残疾学生免除学杂费", "对高中阶段和普通高等学校、特殊教育学校的残疾学生给予资助", "将普通高等学校全日制和中等职业学校一、二年级在校残疾学生，普通高中和特殊教育学校职业高中班（部）就读的残疾学生，优先纳入国家助学金资助范围"]⟩
theorem rule_8ff6bb81b949_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_8ff6bb81b949_18.items[k]? = some s) (a : eligible e s) :
    review check_8ff6bb81b949_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8ff6bb81b949_18 e k s h a
example : tests check_8ff6bb81b949_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当采取下列措施保障残疾人基本生活：（一）将符合条件的残疾人家庭纳入最低生活保障范围，并适当提高最低生活保障标准；（二）对家庭生活困难且无法单独立户的成年无业重度残疾人，经本人或者监护人申请，按照单人户纳入最低生活保障范围；（三）对重度残疾、一户多残、老残一体等特殊困难家庭或者低收入残疾人家庭进行救助，并适当提高救助标准；（四）对智力、精神以及重度肢体残疾人提供居家服务或者集中托养服务，按照规定标准给予扶持和补贴；（五）对困难残疾人发放生活补贴，对重度残疾人发放护理补贴，并逐步提高标准；（六）将符合条件的残疾人纳入医疗救助范围，并将纳入最低生活保障范围残疾人的大病保险补偿起付线降低百分之五十。
清单义务适用
-/
def check_8ff6bb81b949_31 : Rule := ⟨.duty, "县级以上人民政府及其有关部门应当采取下列措施保障残疾人基本生活：", ["将符合条件的残疾人家庭纳入最低生活保障范围，并适当提高最低生活保障标准", "对家庭生活困难且无法单独立户的成年无业重度残疾人，经本人或者监护人申请，按照单人户纳入最低生活保障范围", "对重度残疾、一户多残、老残一体等特殊困难家庭或者低收入残疾人家庭进行救助，并适当提高救助标准", "对智力、精神以及重度肢体残疾人提供居家服务或者集中托养服务，按照规定标准给予扶持和补贴", "对困难残疾人发放生活补贴，对重度残疾人发放护理补贴，并逐步提高标准", "将符合条件的残疾人纳入医疗救助范围，并将纳入最低生活保障范围残疾人的大病保险补偿起付线降低百分之五十"]⟩
theorem rule_8ff6bb81b949_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_8ff6bb81b949_31.items[k]? = some s) (a : eligible e s) :
    review check_8ff6bb81b949_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8ff6bb81b949_31 e k s h a
example : tests check_8ff6bb81b949_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第十条（节选）　申请使用港口岸线，应当向港口所在地港口管理机构提交下列材料：（一）港口岸线使用申请书，包括岸线的使用人、使用范围、使用期限、使用功能等内容；（二）法人证明及法定代表人身份证明；（三）由法定机构审定的有关港口岸线地段的1∶500至1∶2000的地形图；（四）使用港口岸线对其他建设项目、防洪、航道及环境可能产生影响的论证、评价报告；（五）建设项目可行性研究报告；（六）法律法规规定的其他有关材料。
清单义务适用
-/
def check_45418695b22d_10 : Rule := ⟨.duty, "申请使用港口岸线，应当向港口所在地港口管理机构提交下列材料：", ["港口岸线使用申请书，包括岸线的使用人、使用范围、使用期限、使用功能等内容", "法人证明及法定代表人身份证明", "由法定机构审定的有关港口岸线地段的1∶500至1∶2000的地形图", "使用港口岸线对其他建设项目、防洪、航道及环境可能产生影响的论证、评价报告", "建设项目可行性研究报告", "法律法规规定的其他有关材料"]⟩
theorem rule_45418695b22d_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_45418695b22d_10.items[k]? = some s) (a : eligible e s) :
    review check_45418695b22d_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_45418695b22d_10 e k s h a
example : tests check_45418695b22d_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第二十九条（节选）　乡镇人民政府、城市街道办事处和社区戒毒（康复）工作小组应当采取下列措施管理、帮助社区戒毒（康复）人员：（一）戒毒（康复）知识辅导；（二）教育、劝诫；（三）职业技能培训，职业指导，就学、就业、就医援助；（四）其他帮教措施。
清单义务适用
-/
def check_796b1feae33f_29 : Rule := ⟨.duty, "乡镇人民政府、城市街道办事处和社区戒毒（康复）工作小组应当采取下列措施管理、帮助社区戒毒（康复）人员：", ["戒毒（康复）知识辅导", "教育、劝诫", "职业技能培训，职业指导，就学、就业、就医援助", "其他帮教措施"]⟩
theorem rule_796b1feae33f_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_796b1feae33f_29.items[k]? = some s) (a : eligible e s) :
    review check_796b1feae33f_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_796b1feae33f_29 e k s h a
example : tests check_796b1feae33f_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第十三条（节选）　教育督导可以采取下列方式：（一）听取情况汇报；（二）查阅有关文件、档案、资料；（三）召开座谈会；（四）进行调查和测试；（五）参加有关会议和教育、教学活动；（六）进行现场调查，核实有关情况；（七）进行综合测评；（八）其他方式。
清单许可适用
-/
def check_af5d1b19f8e4_13 : Rule := ⟨.option, "教育督导可以采取下列方式：", ["听取情况汇报", "查阅有关文件、档案、资料", "召开座谈会", "进行调查和测试", "参加有关会议和教育、教学活动", "进行现场调查，核实有关情况", "进行综合测评", "其他方式"]⟩
theorem rule_af5d1b19f8e4_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_af5d1b19f8e4_13.items[k]? = some s) (a : eligible e s) :
    review check_af5d1b19f8e4_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_af5d1b19f8e4_13 e k s h a
example : tests check_af5d1b19f8e4_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第五条（节选）　湘江保护协调委员会由省人民政府有关部门、湘江流域设区的市人民政府组成，由省人民政府主要负责人担任湘江保护协调委员会主要负责人，履行以下职责：（一）组织协调湘江保护的综合规划和相关专业规划的制定与实施；（二）研究、制定湘江保护年度工作计划和措施；（三）组织有关部门开展湘江保护联合执法；（四）组织协调湘江保护综合评价考核；（五）协调处理湘江保护中部门之间、地区之间的重大争议；（六）需要统筹协调的其他重大事项。
清单职责适用
-/
def check_e44140fc931c_5 : Rule := ⟨.responsibility, "湘江保护协调委员会由省人民政府有关部门、湘江流域设区的市人民政府组成，由省人民政府主要负责人担任湘江保护协调委员会主要负责人，履行以下职责：", ["组织协调湘江保护的综合规划和相关专业规划的制定与实施", "研究、制定湘江保护年度工作计划和措施", "组织有关部门开展湘江保护联合执法", "组织协调湘江保护综合评价考核", "协调处理湘江保护中部门之间、地区之间的重大争议", "需要统筹协调的其他重大事项"]⟩
theorem rule_e44140fc931c_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_e44140fc931c_5.items[k]? = some s) (a : eligible e s) :
    review check_e44140fc931c_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_e44140fc931c_5 e k s h a
example : tests check_e44140fc931c_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十六条（节选）　生态环境主管部门和其他负有环境保护监督管理职责的部门，应当依法公开以下环境信息：（一）环境质量状况；（二）环境监测情况，重点排污单位监测及不定期抽查、检查、明察暗访等情况；（三）环境行政许可、行政处罚、行政强制等行政执法情况；（四）企业事业单位和其他生产经营者环境违法情况及环境违法典型案例；（五）环境保护督察情况；（六）其他应当公开的信息。
清单义务适用
-/
def check_42e9a6b7bb1e_36 : Rule := ⟨.duty, "生态环境主管部门和其他负有环境保护监督管理职责的部门，应当依法公开以下环境信息：", ["环境质量状况", "环境监测情况，重点排污单位监测及不定期抽查、检查、明察暗访等情况", "环境行政许可、行政处罚、行政强制等行政执法情况", "企业事业单位和其他生产经营者环境违法情况及环境违法典型案例", "环境保护督察情况", "其他应当公开的信息"]⟩
theorem rule_42e9a6b7bb1e_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_42e9a6b7bb1e_36.items[k]? = some s) (a : eligible e s) :
    review check_42e9a6b7bb1e_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_42e9a6b7bb1e_36 e k s h a
example : tests check_42e9a6b7bb1e_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第八条（节选）　探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：（一）申请登记书和申请的区块范围图；（二）勘查单位的资格证书复印件；（三）勘查工作计划、勘查合同或者委托勘查的证明文件；（四）勘查工作实施方案及附件；（五）该项勘查项目资金来源的证明；（六）国家规定应当提交的其他资料。
清单义务适用
-/
def check_f909db27834b_8 : Rule := ⟨.duty, "探矿权申请人申请探矿权时，应当向登记管理机关提交下列资料：", ["申请登记书和申请的区块范围图", "勘查单位的资格证书复印件", "勘查工作计划、勘查合同或者委托勘查的证明文件", "勘查工作实施方案及附件", "该项勘查项目资金来源的证明", "国家规定应当提交的其他资料"]⟩
theorem rule_f909db27834b_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_f909db27834b_8.items[k]? = some s) (a : eligible e s) :
    review check_f909db27834b_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f909db27834b_8 e k s h a
example : tests check_f909db27834b_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十九条（节选）　采矿权申请人申请采矿权时，应当向有管辖权的地质矿产主管部门提交下列资料：（一）申请登记书和划定的矿区范围图；（二）采矿权申请人资质条件的证明；（三）矿产资源开发利用方案；（四）开采矿产资源的环境影响评价报告；（五）依法设立矿山企业的批准文件；（六）国家规定应当提交的其他资料。
清单义务适用
-/
def check_f909db27834b_19 : Rule := ⟨.duty, "采矿权申请人申请采矿权时，应当向有管辖权的地质矿产主管部门提交下列资料：", ["申请登记书和划定的矿区范围图", "采矿权申请人资质条件的证明", "矿产资源开发利用方案", "开采矿产资源的环境影响评价报告", "依法设立矿山企业的批准文件", "国家规定应当提交的其他资料"]⟩
theorem rule_f909db27834b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_f909db27834b_19.items[k]? = some s) (a : eligible e s) :
    review check_f909db27834b_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f909db27834b_19 e k s h a
example : tests check_f909db27834b_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第七条（节选）　企业职工代表大会行使下列职权：（一）审议通过经平等协商提出的集体合同草案和劳动安全卫生、女职工权益保护、工资集体协议等专项集体合同草案，未成年工特殊权益保护措施；（二）选举参加平等协商的职工方协商代表和职工董事、职工监事，听取其履行职责情况报告；（三）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、职工奖惩办法以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见；（四）围绕企业经营管理和职工生活福利等事项，提出合理化建议；（五）监督企业执行劳动法律法规、参加社会保险和缴纳社会保险费、签订和履行集体合同和劳动合同、实行厂务公开的情况；（六）法律法规规定的其他职权。
清单职权适用
-/
def check_ea90f1dccf19_7 : Rule := ⟨.power, "企业职工代表大会行使下列职权：", ["审议通过经平等协商提出的集体合同草案和劳动安全卫生、女职工权益保护、工资集体协议等专项集体合同草案，未成年工特殊权益保护措施", "选举参加平等协商的职工方协商代表和职工董事、职工监事，听取其履行职责情况报告", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律、职工奖惩办法以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见", "围绕企业经营管理和职工生活福利等事项，提出合理化建议", "监督企业执行劳动法律法规、参加社会保险和缴纳社会保险费、签订和履行集体合同和劳动合同、实行厂务公开的情况", "法律法规规定的其他职权"]⟩
theorem rule_ea90f1dccf19_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_ea90f1dccf19_7.items[k]? = some s) (a : eligible e s) :
    review check_ea90f1dccf19_7 e (k+1) = resolve .power (e.acted s) :=
  applicable check_ea90f1dccf19_7 e k s h a
example : tests check_ea90f1dccf19_7 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第八条（节选）　国有、集体企业以及国有、集体控股企业职工代表大会除行使本条例第七条规定的职权外，还行使下列职权：（一）听取和审议企业年度工作计划，企业生产经营管理重大决策，企业重组、改制、破产的实施方案，企业经营者报酬实施方案，大额资产处置方案的报告；（二）通过企业有关劳动报酬、企业年金、工作时间、休息休假、生活福利、职工奖惩、裁员分流、企业改制中的职工安置等涉及职工切身利益重大事项的方案；（三）评议和监督企业中层以上管理人员，提出意见和建议；（四）法律法规规定的其他职权。
清单职权适用
-/
def check_ea90f1dccf19_8 : Rule := ⟨.power, "国有、集体企业以及国有、集体控股企业职工代表大会除行使本条例第七条规定的职权外，还行使下列职权：", ["听取和审议企业年度工作计划，企业生产经营管理重大决策，企业重组、改制、破产的实施方案，企业经营者报酬实施方案，大额资产处置方案的报告", "通过企业有关劳动报酬、企业年金、工作时间、休息休假、生活福利、职工奖惩、裁员分流、企业改制中的职工安置等涉及职工切身利益重大事项的方案", "评议和监督企业中层以上管理人员，提出意见和建议", "法律法规规定的其他职权"]⟩
theorem rule_ea90f1dccf19_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_ea90f1dccf19_8.items[k]? = some s) (a : eligible e s) :
    review check_ea90f1dccf19_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_ea90f1dccf19_8 e k s h a
example : tests check_ea90f1dccf19_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第十五条（节选）　县级以上人民政府财政部门实施监督，可以依法采取下列措施：（一）调取、查阅、复制与监督事项有关的资料；（二）核查与监督事项有关的现金、有价证券、实物资产等；（三）调查、询问、核实与监督事项有关的经济活动及其会计核算情况；（四）经财政部门负责人批准，向与被监督单位有经济业务往来的单位查询有关情况，向金融机构查询被监督单位的存款、贷款以及其他相关金融资产情况；（五）经财政部门负责人批准，对可能灭失或者以后难以取得的证据予以先行登记保存；（六）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_08176057a61a_15 : Rule := ⟨.option, "县级以上人民政府财政部门实施监督，可以依法采取下列措施：", ["调取、查阅、复制与监督事项有关的资料", "核查与监督事项有关的现金、有价证券、实物资产等", "调查、询问、核实与监督事项有关的经济活动及其会计核算情况", "经财政部门负责人批准，向与被监督单位有经济业务往来的单位查询有关情况，向金融机构查询被监督单位的存款、贷款以及其他相关金融资产情况", "经财政部门负责人批准，对可能灭失或者以后难以取得的证据予以先行登记保存", "法律、法规、规章规定的其他措施"]⟩
theorem rule_08176057a61a_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_08176057a61a_15.items[k]? = some s) (a : eligible e s) :
    review check_08176057a61a_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_08176057a61a_15 e k s h a
example : tests check_08176057a61a_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
