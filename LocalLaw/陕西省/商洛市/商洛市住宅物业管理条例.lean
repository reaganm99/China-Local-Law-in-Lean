import Std

/- 《商洛市住宅物业管理条例》
商洛市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-09-25
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市住宅物业管理条例»

/- 原文
第十条　已领取房屋所有权证的，房屋所有权证上记载的房屋所有权人为业主。
尚未进行房屋权属登记，但基于买卖、赠与、拆迁补偿等已经合法占有该房屋的人，在物业管理活动中视为业主。
业主应当按照法律、法规、临时管理规约、管理规约或者业主大会议事规则等，实名参加业主自治活动，享有权利、承担义务，不得以放弃权利为由拒不履行义务。
-/

/- 视为业主。尚未登记且基于买卖、赠与、拆迁补偿等合法占有房屋的，在物业管理活动中视为业主 -/
def deemedOwner (propertyManagement unregistered lawfulPossession qualifyingBasis : Bool) : Bool := propertyManagement && unregistered && lawfulPossession && qualifyingBasis
theorem deemedOwnerCase (propertyManagement unregistered qualifyingBasis : Bool) : deemedOwner propertyManagement unregistered false qualifyingBasis = false := by simp [deemedOwner]
example : deemedOwner true true true true = true := by decide
example : deemedOwner true true false true = false := by decide

/- 原文
第四十五条　物业服务企业应当建立和保存与业主权益相关的下列物业服务档案和资料：
（一）小区共有部分经营管理档案；
（二）小区监控系统、电梯、水泵、消防设施等共有部分、共用设施设备档案及其管理、运行、维修、养护记录；
（三）水箱清洗记录及水箱水质检测报告；
（四）住宅装饰装修相关资料；
（五）业主名册及联系方式；
（六）签订的供水、供电、垃圾清运等书面协议；
（七）物业服务活动中形成的与业主权益相关的其他资料。
-/

/- 第一项及第六项。物业服务企业应建立并保存共有部分经营管理档案和所签供水等书面协议 -/
def selectedPropertyRecordsCompliant (createdCommonOperationArchive keptCommonOperationArchive createdServiceAgreementsRecord keptServiceAgreementsRecord : Bool) : Bool := createdCommonOperationArchive && keptCommonOperationArchive && createdServiceAgreementsRecord && keptServiceAgreementsRecord
theorem selectedPropertyRecordsCompliantCase (createdCommonOperationArchive keptCommonOperationArchive createdServiceAgreementsRecord : Bool) : selectedPropertyRecordsCompliant createdCommonOperationArchive keptCommonOperationArchive createdServiceAgreementsRecord false = false := by simp [selectedPropertyRecordsCompliant]
example : selectedPropertyRecordsCompliant true true true true = true := by decide
example : selectedPropertyRecordsCompliant true true true false = false := by decide

/- 原文
第四十九条　物业服务企业应当将下列信息在物业服务区域内显著位置公示并及时更新：
（一）物业企业法定代表人、物业管理项目负责人的基本情况、联系方式，客服、工程维修电话；
（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
（三）物业服务费用和经营设施收益收支情况；
（四）电梯、消防、监控、安防等专项设施设备的日常维修保养单位的名称、运行维护费、资质、联系方式和应急处置方案等；
（五）受委托代收代缴事项；
（六）水、电、热、电梯等公共能耗总量、明细及费用分摊方式；
（七）共用部位和共用设施设备经营所得收益明细；
（八）法律、法规规定及物业服务合同约定应当公示的其他信息。
-/

/- 第二项及公示方式。物业合同服务内容、标准、收费等信息在物业服务区域内显著位置公示并及时更新 -/
def contractDisclosureCompliant (contractTermsPosted conspicuousOnSite timelyUpdated : Bool) : Bool := contractTermsPosted && conspicuousOnSite && timelyUpdated
theorem contractDisclosureCompliantCase (contractTermsPosted conspicuousOnSite : Bool) : contractDisclosureCompliant contractTermsPosted conspicuousOnSite false = false := by simp [contractDisclosureCompliant]
example : contractDisclosureCompliant true true true = true := by decide
example : contractDisclosureCompliant true true false = false := by decide

/- 原文
第五十二条　本市实行物业服务重大事件报告制度，物业服务区域内发生下列情形之一的，物业服务企业应当及时采取应急措施，向县（区）物业管理行政主管部门及相关单位报告，并协助做好救助工作：
（一）发生火灾、爆炸或者自然灾害等危及人身安全、建筑物安全的；
（二）建筑物及其附属设施设备发生安全隐患，且在八小时以内难以排除，严重危及业主、使用人及建筑物安全的；
（三）物业服务人员擅自撤离物业服务区域，造成物业服务中断，严重影响业主和使用人正常生活的；
（四）发生群体性突发事件，影响社会稳定的；
（五）发生重大伤亡事件的；
（六）其他影响业主、物业使用人正常生活的事件。
-/

/- 第三项报告情形。物业服务人员擅自撤离，造成服务中断且严重影响正常生活时，触发本条报告义务 -/
def withdrawalReportTriggered (inServiceArea unauthorizedWithdrawal serviceInterrupted dailyLifeSeriouslyAffected : Bool) : Bool := inServiceArea && unauthorizedWithdrawal && serviceInterrupted && dailyLifeSeriouslyAffected
theorem withdrawalReportTriggeredCase (inServiceArea unauthorizedWithdrawal dailyLifeSeriouslyAffected : Bool) : withdrawalReportTriggered inServiceArea unauthorizedWithdrawal false dailyLifeSeriouslyAffected = false := by simp [withdrawalReportTriggered]
example : withdrawalReportTriggered true true true true = true := by decide
example : withdrawalReportTriggered true true false true = false := by decide

/- 原文
第七十条　发生下列危及人身财产、房屋使用安全等紧急情况，需要立即对物业服务区域内共有部分、共用设施设备进行维修和更新、改造的，依照国家和省、市应急使用维修资金的有关规定办理。
（一）电梯故障；
（二）消防设施故障；
（三）屋顶、外墙渗漏；
（四）二次供水水泵运行中断；
（五）排水设施堵塞、爆裂；
（六）楼体外立面存在脱落危险；
（七）其他危及人身财产、房屋使用安全的紧急情况。
-/

/- 第三项及维修资金程序。屋顶或外墙渗漏形成紧急情况且需立即维修共有部分或共用设施设备的，依应急使用维修资金规定办理 -/
def leakEmergencyFundingProcedure (emergency roofOrExteriorLeak immediateCommonRepair : Bool) : Bool := emergency && roofOrExteriorLeak && immediateCommonRepair
theorem leakEmergencyFundingProcedureCase (emergency roofOrExteriorLeak : Bool) : leakEmergencyFundingProcedure emergency roofOrExteriorLeak false = false := by simp [leakEmergencyFundingProcedure]
example : leakEmergencyFundingProcedure true true true = true := by decide
example : leakEmergencyFundingProcedure true true false = false := by decide

/- 原文
第七十六条　市、县（区）相关部门应当按照各自职责，负责下列工作：
（一）发展改革部门会同住房和城乡建设部门、市场监督管理部门负责实行政府指导价的物业服务收费政策的制定；
（二）公安机关负责监督检查治安管理等相关工作；
（三）司法行政部门依法负责或者指导物业管理矛盾纠纷人民调解、行业性专业性调解和行政调解工作，会同有关部门开展业务培训；
（四）民政部门负责指导社区居民委员会、村民委员会发挥对业主大会、业主委员会、物业管理委员会和物业服务企业的指导和监督作用；
（五）应急管理部门负责消防和其他应急救援工作，消防救援机构负责具体实施；
（六）卫生健康部门负责突发公共卫生事件的预防和应对处置；
（七）自然资源部门负责对违反规划建筑的认定；
（八）生态环境部门负责监督检查污染环境的行为；
（九）城市管理综合执法部门负责依法查处违规搭建，损坏绿地，任意涂写刻画、贴挂广告等影响城市市容环境的行为；
（十）市场监督管理部门负责监督检查价格公示、违规收费、特种设备安全、市场计量等行为；
（十一）国防动员部门负责查处破坏、侵占人民防空工程设施的行为，监督检查使用单位履行人民防空工程设施维护管理责任；
（十二）水、电、气、暖、通信等公共服务监管部门负责做好相关监督检查工作；
（十三）其他有关部门按照各自职责，做好物业服务区域内的相关监督管理工作。
-/

/- 第一项部门职责。对实行政府指导价的物业服务收费政策，由发展改革部门会同住建、市场监管部门制定 -/
def guidedPricingPolicyTask (propertyServicePricing governmentGuidedPrice : Bool) : Bool := propertyServicePricing && governmentGuidedPrice
theorem guidedPricingPolicyTaskCase (propertyServicePricing : Bool) : guidedPricingPolicyTask propertyServicePricing false = false := by simp [guidedPricingPolicyTask]
example : guidedPricingPolicyTask true true = true := by decide
example : guidedPricingPolicyTask true false = false := by decide

/- 原文
第八十一条　违反本条例第十六条第一款、第二款，第十七条，第三十六条第二款、第三款，第四十条第一款、第三款，第四十一条第三款，第四十二条，第四十五条，第四十七条第三款，第四十八条第三款，第五十四条第二款，第五十五条，第五十八条第一款第一项、第二项、第三项、第四项、第五项、第六项、第七项、第八项、第九项、第十项、第十一项，第五十九条第二款、第三款、第四款，第六十二条第二款，第六十七条，第六十八条第二款规定，由有权机关依照《陕西省物业服务管理条例》的规定处罚。
-/

/- 所列违法行为的转致处罚。违反本条所列规定，由有权机关依照陕西省物业服务管理条例处罚 -/
def provincialPenaltyReferral (listedProvision violationEstablished : Bool) : Bool := listedProvision && violationEstablished
theorem provincialPenaltyReferralCase (violationEstablished : Bool) : provincialPenaltyReferral false violationEstablished = false := by simp [provincialPenaltyReferral]
example : provincialPenaltyReferral true true = true := by decide
example : provincialPenaltyReferral false true = false := by decide

/- 原文
第八十五条　本条例中有关专业用语的含义：
（一）专用部位：是指门户以内的业主使用的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；
（二）专用设备：是指门户以内，业主自用的门窗、卫生洁具和通向总管的供水、排水、燃气管道、电线以及水、电、气户表等设备；
（三）共用部位：是指属于业主共有共用的房屋主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、公共门厅、公共走廊、公共楼梯间、内天井、户外墙壁、屋面、传达室、治安监控室、消防监控室等；
（四）共用设施设备：是指物业服务区域内业主共同使用的绿地、道路、化粪池、污水井、雨水井、垃圾中转站、水泵、水箱、电梯、业主楼层间的供排水总管、信报箱、消防设施、安防设施、公共照明设施、监控设施、避雷设施、公用天线、露天停车场、非机动车库、公益性文体、公用设施设备用房等设施设备；
（五）专有部分：是指建筑区划内具有构造上的独立性，能够明确区分，或者具有利用上的独立性，可以排他使用，或者能够登记成为特定业主所有权的房屋（包括整栋建筑物），以及车位、摊位等特定空间。规划上专属于特定房屋，且建设单位销售时已经根据规划列入该特定房屋买卖合同中的露台等；
（六）公共收益，是指公共区域的广告收益、停车收益、租赁摊位收益、利用公共配套设施的经营收入、部分通信运营管理费、因小区公共设施损坏所得赔偿、物业服务用房等利用物业服务区域内业主共有部分、共用设施设备经营所取得的收益。
-/

/- 第五项中的露台。露台在规划上专属于特定房屋且建设单位售房时已按规划列入该房屋买卖合同的，纳入专有部分 -/
def terraceExclusivePart (plannedForSpecificHome includedInSaleContractAsPlanned : Bool) : Bool := plannedForSpecificHome && includedInSaleContractAsPlanned
theorem terraceExclusivePartCase (plannedForSpecificHome : Bool) : terraceExclusivePart plannedForSpecificHome false = false := by simp [terraceExclusivePart]
example : terraceExclusivePart true true = true := by decide
example : terraceExclusivePart true false = false := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市住宅物业管理条例»
