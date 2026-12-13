import Std

/- 《商丘市气象灾害防御条例》
商丘市人民代表大会常务委员会 · 索引公布日 2024-07-09，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市气象灾害防御条例»

/- 原文
第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》和《河南省气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 气象灾害损失防控目的。避免并减轻气象灾害造成的损失 -/
def lossPreventionPurpose (avoidLoss reduceLoss : Bool) : Bool :=
  avoidLoss && reduceLoss
theorem lossPreventionPurposeRequiresSecond (avoidLoss reduceLoss : Bool)
    (h : lossPreventionPurpose avoidLoss reduceLoss = true) : reduceLoss = true :=
  (Bool.and_eq_true_iff.mp h).2
example : lossPreventionPurpose true true = true := by decide
example : lossPreventionPurpose true false = false := by decide

/- 原文
第四条　市、县（市）、区气象主管机构负责本行政区域灾害性天气的监测、预报、预警，组织开展气象灾害风险评估、气候可行性论证和人工影响天气等工作，协同有关部门依法做好气象衍生、次生灾害的防御工作。
市、县（市）、区应急管理部门负责职责范围内的气象防灾减灾工作，指导、协调气象灾害救助，统筹气象灾害应急救援。
发展改革、教育体育、工业和信息化、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、商务、文化广电和旅游、卫生健康、粮食和物资储备等部门和供电、通信等单位应当按照各自职责共同做好气象灾害防御工作。
-/

/- 第一款气象主管机构职责。气象主管机构在本行政区域负责监测和预报并发布预警 -/
def weatherServices (monitoredAndForecast warningIssued : Bool) : Bool :=
  monitoredAndForecast && warningIssued
theorem weatherServicesRequiresSecond (monitoredAndForecast warningIssued : Bool)
    (h : weatherServices monitoredAndForecast warningIssued = true) : warningIssued = true :=
  (Bool.and_eq_true_iff.mp h).2
example : weatherServices true true = true := by decide
example : weatherServices true false = false := by decide

/- 原文
第十九条　市、县（市）、区人民政府及其有关部门根据气象灾害应急处置工作需要，可以依法采取下列一项或者多项应急处置措施：
（一）标明危险区域，划定警戒区，实行交通管制；
（二）决定停工、停产、停课、停业、停运；
（三）转移、撤离或者疏散易受气象灾害危害的人员并予以妥善安置，转移重要财产，向受到危害的人员提供避难场所，实施医疗救护和卫生防疫等保障措施；
（四）保障食品、饮用水、燃料等基本生活必需品的供应；
（五）临时征用房屋、物料、运输工具和通信设备等；
（六）采取措施防止发生衍生、次生灾害；
（七）抢修被损坏的供水、排水、供电、供气、供热、交通、通信等公共设施；
（八）组织单位和个人参加应急救援和处置工作，要求具有特定专长的人员提供救助服务；
（九）从严惩处哄抢财物、散布谣言信息、干扰破坏应急处置工作等扰乱社会秩序的行为，维护社会治安；
（十）法律、法规规定的其他应急处置措施。
临时征用的房屋、物料、运输工具和其他设施设备，使用后应当及时返还，并依法给予补偿。
遇有突发气象灾害情况紧急时，村（居）民委员会、企业、学校等单位应当及时动员并组织受到灾害威胁的人员转移、疏散；物业服务人应当积极采取应急处置措施，组织业主开展自救、互救。
-/

/- 第二款临时征用后续义务。临时征用物使用后应及时返还并依法补偿 -/
def requisitionFollowup (returnedPromptly compensatedLawfully : Bool) : Bool :=
  returnedPromptly && compensatedLawfully
theorem requisitionFollowupRequiresSecond (returnedPromptly compensatedLawfully : Bool)
    (h : requisitionFollowup returnedPromptly compensatedLawfully = true) : compensatedLawfully = true :=
  (Bool.and_eq_true_iff.mp h).2
example : requisitionFollowup true true = true := by decide
example : requisitionFollowup true false = false := by decide

/- 原文
第二十条　根据防御暴雨气象灾害的需要，下列单位应当在各自职责范围内做好以下工作：
（一）应急管理部门组织指导暴雨灾害应急救援，核查发布灾情，协调受灾区域救灾和救助受灾群众等。
（二）教育体育部门组织对学校、体育场馆开展安全隐患排查，根据暴雨等级指导学校、幼儿园停课以及教职员工、学生安全转移等。
（三）公安机关保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，路面巡查和交通引导，实施交通管制并及时向社会发布管制信息，参与抢险救灾，协助组织危险地区人员安全转移等。
（四）民政部门指导民政服务机构做好灾害应对，适时开放民政服务机构作为应急避灾场所，灾害应急期救助和过渡期救助后，及时将符合条件的受灾群众纳入社会救助保障范围等。
（五）住房城乡建设、城市管理（市政建设）部门按照各自职责组织城市排水防涝设施维护，对所管辖道路、桥梁、路灯、窨井等市政公共设施和户外广告牌开展安全隐患排查和抢修，落实城市排水防涝应急处置措施和易涝积水点的疏通；督促建设单位和施工单位对在建工地的临时建筑及构筑物、基坑、地下空间、挡土墙、塔吊等开展安全隐患排查、整改以及施工现场人员安全撤离、转移，指导建筑企业做好应急抢险等。
（六）交通运输部门督促、指导所管辖公路、运输场站管养单位开展巡查排查、应急抢险，协助公安交警部门实施交通管制，管控存在通行安全隐患的公路、涵洞、桥梁，组织、协调运输力量做好救援人员、物资、设备的紧急运输等。
（七）水利部门开展河道、水库、堤防、闸坝等重点设施的巡查和洪水监测、预测、预警，科学调度水工程，指导有关单位疏浚河道沟渠、应急泄洪，为加固病险水库、险工险段、水闸、堤坝等提供抢险技术指导等。
（八）农业农村部门督促、指导农作物保护和抢收，调查核实农业灾害损失信息，提供农业救灾复产的技术指导等。
（九）卫生健康部门组织受灾区域卫生防疫和医疗救护工作，提供受灾区域疫情与防治信息，防止、控制疾病发生和疫情蔓延等。
（十）消防救援机构组织、指挥所属消防救援队伍参与抢险救援工作，疏散和营救危险地区的遇险群众等。
（十一）供电企业加强电网运营监控，开展所属的电力设施检查，及时排查故障、排除隐患等。
其他有关部门应当在各自职责范围内做好暴雨灾害预警响应和应急处置相关工作。
地下商城、地下车库、地下通道等低洼易涝地点经营管理单位，应当做好排涝设施的完善和维护，配备沙袋、挡水板、排水泵等应急物资和设备，并根据暴雨等级采取相应措施疏散群众。
-/

/- 第八项农业农村部门职责。调查核实农业灾害损失信息并提供农业救灾复产技术指导 -/
def agriculturalRecovery (lossVerified recoveryGuidance : Bool) : Bool :=
  lossVerified && recoveryGuidance
theorem agriculturalRecoveryRequiresSecond (lossVerified recoveryGuidance : Bool)
    (h : agriculturalRecovery lossVerified recoveryGuidance = true) : recoveryGuidance = true :=
  (Bool.and_eq_true_iff.mp h).2
example : agriculturalRecovery true true = true := by decide
example : agriculturalRecovery true false = false := by decide

/- 原文
第二十七条　商丘市城乡一体化示范区管委会，依照本条例做好本辖区气象灾害防御工作。
-/

/- 示范区管委会职责的地域和事项。示范区管委会依条例负责本辖区的气象灾害防御 -/
def committeeDefenseScope (weatherDisasterDefense inDemonstrationArea : Bool) : Bool :=
  weatherDisasterDefense && inDemonstrationArea
theorem committeeDefenseScopeRequiresSecond (weatherDisasterDefense inDemonstrationArea : Bool)
    (h : committeeDefenseScope weatherDisasterDefense inDemonstrationArea = true) : inDemonstrationArea = true :=
  (Bool.and_eq_true_iff.mp h).2
example : committeeDefenseScope true true = true := by decide
example : committeeDefenseScope true false = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市气象灾害防御条例»
