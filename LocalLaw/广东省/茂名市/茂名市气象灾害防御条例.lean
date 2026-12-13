import Std

/- 《茂名市气象灾害防御条例》
茂名市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市气象灾害防御条例»

/- 原文
第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展，根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的灾害损失防减。避免损失和减轻损失均为立法目的。 -/
inductive LossGoal | avoid | reduce | compensate
def lossPreventionGoal : LossGoal → Bool
  | .avoid | .reduce => true
  | .compensate => false
theorem lossReductionCovered : lossPreventionGoal .reduce = true := rfl
example : lossPreventionGoal .avoid = true := rfl
example : lossPreventionGoal .compensate = false := rfl

/- 原文
第六条　村（居）民委员会在气象主管机构和有关部门的指导下，协助镇人民政府、街道办事处做好气象灾害防御知识宣传、预警信息传递、灾害防御措施落实、灾情调查和上报等气象灾害防御工作。
-/

/- 村居民委员会协助对象。村居民委员会在指导下协助镇政府、街道办事处开展列明工作。 -/
inductive AssistedOffice | townshipGovernment | streetOffice | municipalGovernment
def receivesCommitteeAssistance : AssistedOffice → Bool
  | .townshipGovernment | .streetOffice => true
  | .municipalGovernment => false
theorem streetOfficeReceivesAssistance : receivesCommitteeAssistance .streetOffice = true := rfl
example : receivesCommitteeAssistance .townshipGovernment = true := rfl
example : receivesCommitteeAssistance .municipalGovernment = false := rfl

/- 原文
第三十一条　市、区（县级市）人民政府及有关部门和单位应当建立健全应急响应联动机制。市、区（县级市）人民政府及有关部门根据气象灾害的严重和紧急程度，按照气象灾害应急预案及时启动应急响应，依法采取以下措施：
（一）根据可能受影响的气象灾害预警级别、影响范围和程度，宣布采取停课、停工、停产、停运、停业等一项或者多项必要措施，并向社会公布；
（二）将可能造成人员伤亡或者重大财产损失的区域临时确定为气象灾害危险区，标明危险区域，划定警戒区，实行交通管制，并向社会公布；
（三）组织可能因气象灾害影响人身安全的人员进行转移、疏散或者撤离；
（四）开放应急避难场所，通过广播电台、电视台、报刊、手机短信、电子显示屏、网络媒体等各类传播媒介，公告应急避难场所的具体地址；
（五）法律、法规规定的其他必要防范性、保护性措施。
-/

/- 第四项避难场所信息公告。依该项开放应急避难场所时，通过传播媒介公告具体地址。 -/
def shelterAddressDutyMet (opened addressAnnounced : Bool) : Bool :=
  !opened || addressAnnounced
theorem openedShelterNeedsAddress : shelterAddressDutyMet true false = false := rfl
example : shelterAddressDutyMet true true = true := rfl
example : shelterAddressDutyMet false false = true := rfl

/- 原文
第三十二条　气象灾害应急响应启动后，市、区（县级市）有关部门和单位根据职责做好应急处置有关工作：
（一）应急管理部门负责组织多部门综合研判会商；组织指导协调水旱风冻灾害突发事件的应急救援；组织核查灾情，发布灾情及救灾工作情况；组织、协调灾区救灾，调度指导紧急转移和安置受灾群众；
（二）水务部门应当统一组织实施重要江河湖泊和重要水利工程防洪抗旱调度及应急水量调度，严密监视水库、堤围等水利工程的运行情况，组织、协调灾区城市应急供水及抢险工作；
（三）消防救援机构应当组织、指挥消防救援队伍参与抢险救灾工作，协助疏散和营救危险地区的遇险群众；
（四）教育主管部门应当在临灾前组织幼儿园、学校（不含技工学校）落实防灾避险措施；
（五）公安机关负责组织维护灾区社会治安和社会稳定；实施灾区道路交通管制、疏导及车辆分流，保障抢险救灾车辆优先通行；协助组织危险地区群众安全转移；
（六）人力资源和社会保障部门应当指挥、协调受影响地区技工学校落实气象灾害防御措施，必要时组织、指导受影响地区技工学校停课并安全转移师生，同时配合引导异地务工人员有序流动；
（七）自然资源主管部门应当承担地质灾害应急救援的技术支撑工作，参与地质、海洋灾害的应急处置；
（八）住房和城乡建设主管部门应当组织、协调灾区城市应急供气以及抢险工作，督促房屋市政工程建筑工地落实气象灾害安全防范措施，指导城区物业服务人做好物业小区内涝区域人员转移工作；
（九）交通运输部门应当优先运送救灾物资、设备、药物、食品，及时抢修被毁的道路交通设施；
（十）农业农村主管部门应当督促、指导有关地区保护或者抢收农作物，开展渔业防台避险以及海上渔船、渔业设施避险和人员撤离工作，进行相关灾情的调查核实；
（十一）文化广电旅游体育主管部门应当协调旅游安全，提醒旅行社暂勿组团前往受灾地区，督促所主管的旅游景区按照政府有关部门的部署和要求，及时做好游客撤离工作；
（十二）卫生健康主管部门应当组织、指导、参与做好受灾地区紧急医学救援和灾后防疫等工作，在临灾前组织托育机构落实防灾避险措施；
（十三）城市管理和综合执法部门应当指导城区市政设施的防灾减灾工作，及时检查受损市政设施；督促、指导相关单位加强对城区路树、景观照明、广告牌等设施的防护工作；督促、指导城区市政排水设施建设、运行、维护，落实城区排水防涝应急处置措施；组织指导清理灾后城区环境卫生工作；
（十四）海事部门应当组织、指导水上交通管制工作，加强商船防台风分类管理，保障水上交通秩序；协助地方政府落实海上平台、人工岛等所有海上作业人员撤离危险海域；
（十五）供电、供水、通信企业应当优先保障应急指挥、抢险、救治、应急避难等单位和场所的水电供应和通信畅通，及时调配启用移动应急电源、应急备用水源、应急通信系统；
（十六）其他有关部门应当按照气象灾害应急预案做好相关的应急处置工作。
市、区（县级市）人民政府可以根据法律法规及工作需要，调整有关部门工作职责。
-/

/- 第四、第六项启动响应后的学校职责分工。教育主管部门负责临灾前组织幼儿园和非技工学校落实防灾避险措施，受影响地区技工学校由人社部门指挥协调。 -/
inductive Institution | kindergarten | ordinarySchool | technicalSchool
def educationItemCovers : Institution → Bool
  | .kindergarten | .ordinarySchool => true
  | .technicalSchool => false
theorem technicalSchoolOutsideEducationItem : educationItemCovers .technicalSchool = false := rfl
example : educationItemCovers .kindergarten = true := rfl
example : educationItemCovers .technicalSchool = false := rfl

/- 原文
第三十三条　气象灾害应急响应启动后，相关单位、经营管理人或者物业服务人应当采取相应防御措施，减少气象灾害影响：
（一）易燃易爆、有毒有害等危险物品的生产、充装、储存、供应、运输或者销售单位应当根据气象灾害危害程度，做好危险物品、工业废水等管理及防泄漏污染工作；
（二）开展海岛旅游、海上运动、漂流等户外项目以及滨海浴场、旅游景区、游乐场等户外场所的经营管理人，应当及时向游客发出警示信息，适时采取关闭相关区域、停止营业、组织人员避险等措施；
（三）居民小区物业服务人以及地下商场、地下停车场、地下通道等地下或者下沉式建筑、设施的经营管理人，应当设置必要的防风挡水设施，保障供电和排水设施正常运行，督促业主或者经营单位及时做好台风、暴雨等防御措施；
（四）在建工程建设单位、施工单位应当按照预警级别要求，及时停止施工作业，做好施工现场的安全防护措施，并将相关人员转移出施工现场。
-/

/- 第二项户外项目及场所的游客警示。应急响应启动后，所列户外项目或场所经营管理人应及时向游客发出警示。 -/
def outdoorWarningRequired (active coveredOperator : Bool) : Bool :=
  active && coveredOperator
theorem activeOutdoorWarning : outdoorWarningRequired true true = true := rfl
example : outdoorWarningRequired false true = false := rfl
example : outdoorWarningRequired true false = false := rfl

end LocalLaw.«广东省».«茂名市».«茂名市气象灾害防御条例»
