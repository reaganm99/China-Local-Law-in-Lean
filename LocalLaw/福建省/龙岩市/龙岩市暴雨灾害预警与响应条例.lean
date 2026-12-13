import Std

/- 《龙岩市暴雨灾害预警与响应条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市暴雨灾害预警与响应条例»

/- 原文
第一条　为了规范暴雨灾害预警与响应活动，避免、减轻暴雨灾害造成的损失，保障人民群众生命财产安全，根据《中华人民共和国突发事件应对法》、《中华人民共和国防洪法》、《中华人民共和国防汛条例》、《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。预警响应规范旨在减少损失并保护生命财产。 -/
def rainPurpose (regulatesResponse reducesLoss protectsLifeAndProperty : Bool) : Bool := regulatesResponse && reducesLoss && protectsLifeAndProperty

theorem rainPurposePasses : rainPurpose true true true = true := by decide

example : rainPurpose true true true = true := by decide
example : rainPurpose true true false = false := by decide

/- 原文
第三条　暴雨灾害预警与响应工作坚持人民至上、生命至上，遵循党委领导、政府主导，预防为主、科学防御，部门联动、社会参与的原则。
-/

/- 协调与参与原则。实行政府主导、部门联动和社会参与。 -/
def rainCoordination (governmentLed agenciesCooperate publicParticipates : Bool) : Bool := governmentLed && agenciesCooperate && publicParticipates

theorem rainCoordinationPasses : rainCoordination true true true = true := by decide

example : rainCoordination true true true = true := by decide
example : rainCoordination true false true = false := by decide

/- 原文
第十二条　暴雨预警由气象主管机构所属气象台站向社会统一发布，并根据天气变化情况及时变更或者解除，同时通报本级人民政府、防汛指挥机构以及相关部门。
-/

/- 暴雨预警的统一发布与通报。所属气象台站统一发布并通报同级政府、防汛指挥机构及有关部门。 -/
def rainNotice (weatherStation unified government command departments : Bool) : Bool := weatherStation && unified && government && command && departments

theorem rainNoticePasses : rainNotice true true true true true = true := by decide

example : rainNotice true true true true true = true := by decide
example : rainNotice true true true false true = false := by decide

/- 原文
第十三条　行业主管部门应当密切研判本行业因暴雨引发的灾害风险，并依照法定职责和相关要求适时发布或者变更、解除本行业灾害预警信息，同时通报本级人民政府、防汛指挥机构以及相关部门：
（一）地质灾害气象风险预警由自然资源主管部门会同气象主管机构发布；
（二）洪水预警由水文机构发布；
（三）山洪灾害风险预警由水行政主管部门发布；
（四）其他行业预警由相应主管部门依职权发布。
-/

/- 地质灾害气象风险预警发布。自然资源主管部门会同气象主管机构发布。 -/
def geologicalWarning (naturalResources meteorology : Bool) : Bool := naturalResources && meteorology

theorem geologicalWarningPasses : geologicalWarning true true = true := by decide

example : geologicalWarning true true = true := by decide
example : geologicalWarning true false = false := by decide

/- 原文
第十七条　各级人民政府及其有关部门、防汛指挥机构及其成员单位应当根据暴雨灾害预警信息以及雨情、险情、灾情发展变化，按照职责和预案及时启动相应级别的响应措施，向社会公布并依法报告。
-/

/- 启动响应后的程序要求。响应启动后向社会公布并依法报告。 -/
def responseDisclosure (started announced lawfullyReported : Bool) : Bool := !started || (announced && lawfullyReported)

theorem responseDisclosurePasses : responseDisclosure true true true = true := by decide

example : responseDisclosure true true true = true := by decide
example : responseDisclosure true false true = false := by decide

/- 原文
第十八条　应急响应启动后，市、县（市、区）人民政府及其防汛指挥机构可以根据应急响应级别、当地暴雨灾害的特点和可能造成的危害，结合预案要求，采取下列一项或者多项应急措施：
（一）划定、标明暴雨灾害危险区域，采取相应封闭措施、启用应急避难场所，组织人员撤离、疏散，开展自救互救；
（二）及时发布避险意见和风险提示；
（三）关闭或者限制使用易受暴雨灾害危害的场所；
（四）停工（业）、停产、停课、休市或者调整工作时间；
（五）组织修建抢险救灾临时工程，保障道路、通信、供电、供水、供气、供热等设施的安全和正常运行；
（六）调集应急救援所需物资、设备，保障基本生活必需品和药品的供应；
（七）依法临时调用房屋、运输工具、设施设备和场地等；
（八）责令有关部门、单位和消防救援队伍、专业应急救援队伍、地方应急救援队伍等进入应急待命状态；
（九）法律、法规规定的其他防护性、保护性措施。
-/

/- 发布避险意见和风险提示。响应启动后，有权的市县政府及其防汛指挥机构可结合预案等发布避险意见和风险提示。 -/
def riskAdvisory (started competentAuthority consistentWithPlan : Bool) : Bool := started && competentAuthority && consistentWithPlan

theorem riskAdvisoryPasses : riskAdvisory true true true = true := by decide

example : riskAdvisory true true true = true := by decide
example : riskAdvisory false true true = false := by decide

/- 原文
第二十条　城区发生暴雨时，城市管理、公安、住房和城乡建设等有关部门应当按照各自职责及时对易积水区域、路段开展巡查、排水作业，采取交通疏导、管制等措施，避免或者减少交通拥堵、安全事故的发生。
易涝区域的地下停车场或者下沉式建筑、设施的所有者或者管理者，应当设置符合防御暴雨需要的挡水和排水设施、警示标志以及群众应急避险疏散的安全指引。
-/

/- 易涝设施的警示与指引。易涝区域地下停车场或下沉设施的所有者或者管理者需设置警示标志和应急疏散安全指引。 -/
def facilityWarning (coveredFacility responsibleParty signs evacuationGuidance : Bool) : Bool := !(coveredFacility && responsibleParty) || (signs && evacuationGuidance)

theorem facilityWarningPasses : facilityWarning true true true true = true := by decide

example : facilityWarning true true true true = true := by decide
example : facilityWarning true true true false = false := by decide

/- 原文
第二十四条　学校、幼儿园、托育机构、校外培训机构应当关注暴雨发展变化情况，接到暴雨灾害预警信息后，采取适当措施，保障幼儿和学生安全。
-/

/- 教育托育机构接收预警后的义务。相关机构接到预警后应采取适当措施保障幼儿和学生安全。 -/
def studentProtection (coveredInstitution warningReceived appropriateMeasures : Bool) : Bool := !(coveredInstitution && warningReceived) || appropriateMeasures

theorem studentProtectionPasses : studentProtection true true true = true := by decide

example : studentProtection true true true = true := by decide
example : studentProtection true true false = false := by decide

/- 原文
第二十六条　矿山、金属冶炼以及危险化学品企业，应当根据暴雨预警信号级别及时调整生产经营活动，避免发生生产安全事故。
建筑施工单位应当加强对建筑施工工地基坑支护、起重机械、脚手架、临建板房稳固情况和用电设施安全性能的检查维护，停止高空作业，必要时停止其他相关作业。
-/

/- 相关企业的生产经营调整。适用企业应按暴雨预警信号级别及时调整生产经营。 -/
def productionAdjustment (coveredEnterprise adjustedPromptly matchesSignalLevel : Bool) : Bool := !coveredEnterprise || (adjustedPromptly && matchesSignalLevel)

theorem productionAdjustmentPasses : productionAdjustment true true true = true := by decide

example : productionAdjustment true true true = true := by decide
example : productionAdjustment true true false = false := by decide

/- 原文
第二十八条　公众应当注意收听、收看暴雨灾害预警信息，随时了解暴雨动态，主动采取避险措施，避免到暴雨发生的区域活动，尽量减少外出，户外人员应当寻找安全地带避雨、避险。
-/

/- 公众获取暴雨预警信息。公众注意收听、收看暴雨预警并随时了解暴雨动态。 -/
def publicWarningAwareness (followsWarnings followsDevelopments : Bool) : Bool := followsWarnings && followsDevelopments

theorem publicWarningAwarenessPasses : publicWarningAwareness true true = true := by decide

example : publicWarningAwareness true true = true := by decide
example : publicWarningAwareness true false = false := by decide

/- 原文
第四十条　市、县（市、区）人民政府根据各自地形特征、水系分布特点，加强与梅州市以外的周边市、县（市、区）在暴雨灾害预警与响应工作上的区域协作，提高暴雨灾害防御能力，共同做好区域联防联控。
-/

/- 区域协作的对象。区域协作条款所述对象是梅州市以外的周边市、县（市、区）。 -/
def rainRegionalPartner (neighboring coveredJurisdiction isMeizhou : Bool) : Bool := neighboring && coveredJurisdiction && !isMeizhou

theorem rainRegionalPartnerPasses : rainRegionalPartner true true false = true := by decide

example : rainRegionalPartner true true false = true := by decide
example : rainRegionalPartner true true true = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市暴雨灾害预警与响应条例»
