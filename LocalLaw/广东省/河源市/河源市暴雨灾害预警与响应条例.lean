import Std

/- 《河源市暴雨灾害预警与响应条例》
河源市人民代表大会常务委员会 · 索引公布日 2022-11-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
-/

namespace LocalLaw.«广东省».«河源市».«河源市暴雨灾害预警与响应条例»

/- 原文
第三条　暴雨灾害预警与响应活动应当坚持人民至上、生命至上，遵循科学防御、统筹规划、社会参与的原则，实行政府主导、统一指挥、部门联动、分级负责的工作机制。
-/

/- 暴雨预警响应的工作机制。实行政府主导、统一指挥、部门联动、分级负责的工作机制。 -/
def responseGovernance (governmentLed unifiedCommand departmentsCoordinated gradedResponsibility : Bool) : Bool :=
  governmentLed && unifiedCommand && departmentsCoordinated && gradedResponsibility

theorem responseGovernance_accepts : responseGovernance true true true true = true := by decide

example : responseGovernance true true true true = true := by decide
example : responseGovernance true true true false = false := by decide

/- 原文
第五条　气象主管机构负责暴雨天气的监测、预报、预警以及暴雨灾害风险评估；参与暴雨灾害应急处置，协助有关部门做好暴雨天气衍生灾害的监测、预报、预警和减灾等工作。
应急管理部门统筹组织、指挥、协调、监督防汛工作；组织指导暴雨灾害应急救援工作；组织核查灾情，发布灾情及救灾工作情况；组织、协调灾区救灾和救助受灾群众；依法监督、指导和协调抢险救灾时期安全生产工作。
水行政主管部门组织编制洪水灾害防治规划；组织水利工程隐患排查、整改及水毁水利工程修复；组织实施重要水工程防洪调度，提供水利工程抢险技术支撑，监测水利工程的运行情况；协助转移受山洪灾害威胁人员。
自然资源主管部门组织编制地质灾害防治规划及实施，编制削坡建房地质灾害风险防御指引；负责地质灾害监测、预报和预警工作，组织开展隐患点排查工作；提供地质灾害灾情、险情数据及应急救援技术支持；负责削坡建房的用地管理和对违法用地的查处；协助转移受地质灾害威胁人员。
住房城乡建设主管部门负责综合整治存量农村削坡建房风险点，编制农村削坡建房技术指引；督促、指导房屋市政工程安全隐患排查、整改及施工现场人员安全撤离、转移；指导建筑企业做好应急抢险工作。
交通运输主管部门督促、指导本辖区公路建设和管养单位开展公路巡查排查、应急抢险；协助公安交警部门实施交通管制，管控存在通行安全隐患的公路、隧道及桥梁；组织、协调运输力量，做好救援人员、物资及设备的紧急运输工作。
公安机关负责保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行；负责路面巡查和交通引导，实施交通管制并及时向社会公布管制信息；参与抢险救灾工作，协助组织危险地区人员安全转移。
城市管理和综合执法主管部门组织排水防涝设施维护；负责所管辖道路、桥梁、路灯等市政公共设施（不含房屋建筑）安全运行和抢修；落实城市排水防涝应急处置措施和易涝点整改工作。
农业农村主管部门负责农业防汛减灾工作，督促、指导农作物保护和抢收工作；协助转移渔民及有关从业人员，提供农业救灾复产的技术指导；负责农业救灾物资的储备和管理；负责调查核实农业灾害损失信息。
教育主管部门负责指导、协调、组织和监督受影响地区学校和幼儿园落实暴雨灾害防御措施，根据情况做好师生安全转移工作；指导、监督学校和幼儿园开展暴雨灾害防御教育。
消防救援机构负责组织、指挥所属消防救援队伍参与抢险救援工作；协助地方政府疏散和营救危险地区的遇险群众。
发展改革、工业和信息化、民政、财政、人力资源社会保障、文化广电旅游体育、卫生健康、林业、海事、电力、水文等主管部门，应当在各自职责范围内做好暴雨灾害预警与响应相关工作。
-/

/- 气象主管机构的主要职责。对暴雨天气监测、预报、预警并开展暴雨灾害风险评估。 -/
def weatherAuthorityDuties (monitoring forecasting warning riskAssessment : Bool) : Bool :=
  monitoring && forecasting && warning && riskAssessment

theorem weatherAuthorityDuties_accepts : weatherAuthorityDuties true true true true = true := by decide

example : weatherAuthorityDuties true true true true = true := by decide
example : weatherAuthorityDuties true true true false = false := by decide

/- 原文
第十三条　气象主管机构所属的气象台站、有关行业主管部门等应当按照职责及时向本级三防指挥部、有关驻地部队、暴雨灾害防御救助部门通报暴雨天气相关警报和预警信息。
-/

/- 按职责及时通报。向本级三防指挥部、有关驻地部队和暴雨灾害防御救助部门及时通报。 -/
def weatherNotice (timely localCommandNotified relevantGarrisonNotified reliefDepartmentsNotified : Bool) : Bool :=
  timely && localCommandNotified && relevantGarrisonNotified && reliefDepartmentsNotified

theorem weatherNotice_accepts : weatherNotice true true true true = true := by decide

example : weatherNotice true true true true = true := by decide
example : weatherNotice true true true false = false := by decide

/- 原文
第十九条　受暴雨灾害严重威胁的单位，根据应急预案，可以主动采取停课、停工、停产、停运、停业等必要的紧急避险措施，确保人员安全。
-/

/- 受严重威胁单位采取紧急避险。单位受暴雨灾害严重威胁时，可以根据预案主动采取必要的紧急避险措施。 -/
def emergencySuspensionPermitted (severelyThreatened consistentWithPlan necessaryForSafety : Bool) : Bool :=
  severelyThreatened && consistentWithPlan && necessaryForSafety

theorem emergencySuspensionPermitted_accepts : emergencySuspensionPermitted true true true = true := by decide

example : emergencySuspensionPermitted true true true = true := by decide
example : emergencySuspensionPermitted true true false = false := by decide

/- 原文
第二十二条　商场、市场、车站、医院、学校等人员密集场所应当配备排水、通信、照明等必要的应急设施，标明安全撤离的通道、线路，保障安全通道、出口的畅通，并根据险情组织人员有序撤离危险区域。
-/

/- 人员密集场所的撤离义务。配备必要设施、标明撤离路径并保持安全通道和出口畅通；随险情组织撤离。 -/
def crowdedVenueReadiness (facilities routeMarked passagesClear exitsClear dangerRequiresEvacuation orderedEvacuation : Bool) : Bool :=
  facilities && routeMarked && passagesClear && exitsClear && (!dangerRequiresEvacuation || orderedEvacuation)

theorem crowdedVenueReadiness_accepts : crowdedVenueReadiness true true true true false false = true := by decide

example : crowdedVenueReadiness true true true true false false = true := by decide
example : crowdedVenueReadiness true true true true true false = false := by decide

/- 原文
第二十九条　水行政、自然资源、住房城乡建设、交通运输、教育、农业农村、文化广电旅游体育、城市管理和综合执法等主管部门应当制定相关行业暴雨灾害防御指引并督促落实。
暴雨灾害防御指引应当明确部门职责，根据不同的预警信号，明确相关单位、个人应采取的安全防范措施、人员撤离和避险方案、应急抢险救灾预备工作等内容。
-/

/- 主管部门暴雨防御指引。制定并督促落实指引，明确部门职责及不同预警信号下的防范、撤离避险和抢险救灾准备。 -/
def rainGuidanceContent (implementationSupervised responsibilitiesDefined precautionsBySignal evacuationAndShelterBySignal rescuePreparationBySignal : Bool) : Bool :=
  implementationSupervised && responsibilitiesDefined && precautionsBySignal && evacuationAndShelterBySignal && rescuePreparationBySignal

theorem rainGuidanceContent_accepts : rainGuidanceContent true true true true true = true := by decide

example : rainGuidanceContent true true true true true = true := by decide
example : rainGuidanceContent true true true true false = false := by decide

end LocalLaw.«广东省».«河源市».«河源市暴雨灾害预警与响应条例»
