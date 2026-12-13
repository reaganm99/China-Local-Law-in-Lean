import Std

/- 《金昌市物业管理条例》
金昌市人民代表大会常务委员会 · 索引公布日 2025-10-16，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市物业管理条例»

/- 原文
第三条　本市物业管理纳入基层治理体系，坚持党委领导、政府主导、居民自治、多方参与、协商共建、科技支撑的工作格局。建立健全基层党组织领导下村（居）民委员会、业主委员会或者物业管理委员会、业主、物业服务人等共同参与的治理架构。
-/

/- 基层物业治理架构。基层党组织领导下，村居委会、业主委员会或物业管理委员会、业主及物业服务人共同参与。 -/
def hasJointPropertyGovernance (partyLeadership residentsCommittee ownersCommittee propertyCommittee owners serviceProvider : Bool) : Bool :=
  partyLeadership && residentsCommittee && (ownersCommittee || propertyCommittee) && owners && serviceProvider

theorem hasJointPropertyGovernance_rule (partyLeadership residentsCommittee ownersCommittee propertyCommittee owners serviceProvider : Bool) : hasJointPropertyGovernance partyLeadership residentsCommittee ownersCommittee propertyCommittee owners serviceProvider = (partyLeadership && residentsCommittee && (ownersCommittee || propertyCommittee) && owners && serviceProvider) := by rfl

example : hasJointPropertyGovernance true true false true true true = true := by decide
example : hasJointPropertyGovernance true true false false true true = false := by decide

/- 原文
第四条　市住房和城乡建设主管部门履行下列职责：
（一）制定物业管理相关政策；
（二）组织物业管理培训；
（三）指导监督建筑物及其附属设施的维修资金的交存、使用和管理；
（四）建立普通住宅物业服务等级评价、物业服务人信用评价制度；
（五）指导监督物业服务管理行业协会制定和实施自律性规范；
（六）法律、法规等规定的其他监督管理职责。
县（区）住房和城乡建设主管部门履行下列职责：
（一）组织相关部门划分物业管理区域；
（二）监督指导成立业主大会、选举业主委员会；
（三）组织开展对业主委员会、物业管理委员会委员的培训；
（四）监督管理前期物业招标投标；
（五）监督物业承接查验、交接退出；
（六）监督物业服务企业日常管理；
（七）监督建筑物及其附属设施的维修资金的交存、使用和管理；
（八）组织开展普通住宅物业服务等级评价、物业服务人信用评价工作；
（九）处理物业服务矛盾纠纷投诉；
（十）法律、法规等规定的其他监督管理职责。
市、县（区）人民政府发展改革、公安、应急、市场监管、城管执法等有关主管部门，在各自职责范围内，做好相关监督管理工作。
-/

/- 物业服务矛盾纠纷投诉职责。县区住房和城乡建设主管部门处理物业服务矛盾纠纷投诉。 -/
def handlesPropertyDisputeComplaint (countyHousingAuthority propertyServiceComplaint : Bool) : Bool :=
  countyHousingAuthority && propertyServiceComplaint

theorem handlesPropertyDisputeComplaint_rule (countyHousingAuthority propertyServiceComplaint : Bool) : handlesPropertyDisputeComplaint countyHousingAuthority propertyServiceComplaint = (countyHousingAuthority && propertyServiceComplaint) := by rfl

example : handlesPropertyDisputeComplaint true true = true := by decide
example : handlesPropertyDisputeComplaint false true = false := by decide

/- 原文
第十一条　房屋的所有权人为业主。
本条例所称业主还包括，尚未依法办理所有权登记，但因买卖、赠与、遗赠、继承、合法建造、人民法院及仲裁机构的法律文书或者人民政府的征收决定等旨在转移所有权的法律行为已经合法占有该房屋的单位或者个人。
-/

/- 业主的认定。房屋所有权人为业主，尚未依法登记但因条文所列法律事由合法占有的单位或个人也属于业主。 -/
def isPropertyOwnerUnderRegulation (owner registered lawfulPossession qualifyingLegalBasis : Bool) : Bool :=
  owner || (!registered && lawfulPossession && qualifyingLegalBasis)

theorem isPropertyOwnerUnderRegulation_rule (owner registered lawfulPossession qualifyingLegalBasis : Bool) : isPropertyOwnerUnderRegulation owner registered lawfulPossession qualifyingLegalBasis = (owner || (!registered && lawfulPossession && qualifyingLegalBasis)) := by rfl

example : isPropertyOwnerUnderRegulation false false true true = true := by decide
example : isPropertyOwnerUnderRegulation false false true false = false := by decide

/- 原文
第十二条　物业管理区域内的以下部分属于业主共有：
（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于私人所有的除外；
（二）占用业主共有的道路或者其他场地用于停放汽车的车位；
（三）建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，消防、公共照明等附属设施、设备，避难层、架空层、设备层或者设备间等；
（四）物业服务用房和其他公共场所、共用设施；
（五）法律法规规定或者房屋买卖合同依法约定的其他共有部分。
业主对其建筑物专有部分享有占有、使用、收益和处分的权利；对专有部分以外的共有部分享有共有和共同管理的权利，并承担相应的义务，不得以放弃权利为由不履行义务。
-/

/- 物业区域内道路与绿地的共有归属。物业区域内的道路及绿地归业主共有，城镇公共道路绿地或明示私人所有除外。 -/
def roadOrGreenSpaceIsCommon (inPropertyArea roadOrGreenSpace urbanPublic explicitlyPrivate : Bool) : Bool :=
  inPropertyArea && roadOrGreenSpace && !(urbanPublic || explicitlyPrivate)

theorem roadOrGreenSpaceIsCommon_rule (inPropertyArea roadOrGreenSpace urbanPublic explicitlyPrivate : Bool) : roadOrGreenSpaceIsCommon inPropertyArea roadOrGreenSpace urbanPublic explicitlyPrivate = (inPropertyArea && roadOrGreenSpace && !(urbanPublic || explicitlyPrivate)) := by rfl

example : roadOrGreenSpaceIsCommon true true false false = true := by decide
example : roadOrGreenSpaceIsCommon true true true false = false := by decide

/- 原文
第十四条　业主在物业服务管理活动中，履行下列义务：
（一）遵守管理规约和业主大会议事规则；
（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的要求；
（三）执行业主大会、业主大会授权业主委员会或者物业管理委员会作出的决定；
（四）配合物业服务人实施物业服务管理；
（五）按照国家有关规定交纳建筑物及其附属设施的维修资金；
（六）按时交纳物业服务费；
（七）履行房屋安全使用责任；
（八）按照规定分类投放生活垃圾和危险废物；
（九）法律、法规规定的其他义务。
-/

/- 物业服务费义务。业主应按时交纳物业服务费。 -/
def propertyFeeDutyBreached (owner payable paidOnTime : Bool) : Bool :=
  owner && payable && !paidOnTime

theorem propertyFeeDutyBreached_rule (owner payable paidOnTime : Bool) : propertyFeeDutyBreached owner payable paidOnTime = (owner && payable && !paidOnTime) := by rfl

example : propertyFeeDutyBreached true true false = true := by decide
example : propertyFeeDutyBreached true false false = false := by decide

/- 原文
第三十三条　前期物业服务合同可以约定期限，期限届满，由业主共同决定是否继续使用前期物业服务人；期限未满或者未约定前期物业服务期限，业主与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
-/

/- 前期物业合同提前终止。期限未满或未约定期限且与新服务人签订的合同生效，前期物业服务合同终止。 -/
def preliminaryContractEnds (termSpecified termExpired newContractEffective : Bool) : Bool :=
  (!termSpecified || !termExpired) && newContractEffective

theorem preliminaryContractEnds_rule (termSpecified termExpired newContractEffective : Bool) : preliminaryContractEnds termSpecified termExpired newContractEffective = ((!termSpecified || !termExpired) && newContractEffective) := by rfl

example : preliminaryContractEnds false false true = true := by decide
example : preliminaryContractEnds true false false = false := by decide

/- 原文
第四十三条　物业服务人应当按照物业服务合同的约定提供物业服务，并遵守下列规定：
（一）提供的物业服务符合国家和省、市规定的标准、规范；
（二）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（三）定期听取业主的意见和建议，接受业主监督，改进和完善服务；
（四）对违法建设、违规出租房屋、违规停放电动车及充电、占用消防通道等行为进行劝阻、制止，并及时报告有关部门；
（五）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
（六）对业主、物业使用人违反管理规约的行为进行劝阻、制止，并及时报告业主委员会或者物业管理委员会；
（七）履行生活垃圾分类管理责任人责任，指导、监督业主和物业使用人分类投放生活垃圾；
（八）配合乡（镇）人民政府或者街道办事处、行政执法部门等做好物业服务管理相关工作。
-/

/- 定期听取业主意见的服务要求。物业服务人应定期听取业主的意见和建议。 -/
def ownerConsultationDutyBreached (serviceProvider regularlyHearsOwners : Bool) : Bool :=
  serviceProvider && !regularlyHearsOwners

theorem ownerConsultationDutyBreached_rule (serviceProvider regularlyHearsOwners : Bool) : ownerConsultationDutyBreached serviceProvider regularlyHearsOwners = (serviceProvider && !regularlyHearsOwners) := by rfl

example : ownerConsultationDutyBreached true false = true := by decide
example : ownerConsultationDutyBreached true true = false := by decide

/- 原文
第四十七条　物业管理区域内，供水、供电、供气、供热、通信、有线电视等单位应当向最终用户收取有关费用：
（一）业主专有部分以单个业主作为最终用户；
（二）业主共有部分以共有业主作为最终用户。
物业服务人接受委托代收前款费用的，不得向业主收取手续费、服务费等额外费用。
-/

/- 代收公用服务费用的额外收费限制。物业服务人受托代收公用服务费用时不得向业主收取手续费、服务费等额外费用。 -/
def utilityCollectionSurchargeForbidden (entrustedCollection extraChargeToOwners : Bool) : Bool :=
  entrustedCollection && extraChargeToOwners

theorem utilityCollectionSurchargeForbidden_rule (entrustedCollection extraChargeToOwners : Bool) : utilityCollectionSurchargeForbidden entrustedCollection extraChargeToOwners = (entrustedCollection && extraChargeToOwners) := by rfl

example : utilityCollectionSurchargeForbidden true true = true := by decide
example : utilityCollectionSurchargeForbidden true false = false := by decide

/- 原文
第四十九条　原物业服务人退出时，应当向业主委员会或者物业管理委员会移交下列资料：
（一）物业承接查验资料；
（二）物业服务期间形成的物业及电梯、消防、监控等设施设备运行、保养、维修、改造、更新的有关资料和物业服务档案；
（三）物业服务用房、物业共用部位、共用设施设备；
（四）预收、代收有关费用的相关账册、票据，业主共有资金结余，以及利用共有物业经营的相关资料、公共水电分摊费用交纳记录等资料；
（五）法律、法规规定和物业服务合同约定的其他资料。
-/

/- 退出物业服务时移交承接查验资料。原物业服务人退出时应向业主委员会或物业管理委员会移交物业承接查验资料。 -/
def inspectionRecordsTransferBreached (exiting transferredToOwnersCommittee transferredToPropertyCommittee : Bool) : Bool :=
  exiting && !(transferredToOwnersCommittee || transferredToPropertyCommittee)

theorem inspectionRecordsTransferBreached_rule (exiting transferredToOwnersCommittee transferredToPropertyCommittee : Bool) : inspectionRecordsTransferBreached exiting transferredToOwnersCommittee transferredToPropertyCommittee = (exiting && !(transferredToOwnersCommittee || transferredToPropertyCommittee)) := by rfl

example : inspectionRecordsTransferBreached true false false = true := by decide
example : inspectionRecordsTransferBreached true false true = false := by decide

/- 原文
第五十五条　物业管理区域内，供水、供电、供气、供热等专业经营单位，在接收物业管理区域内专业设施设备后，应当按照国家和省有关规定承担物业管理区域内相关设施设备（业主自行增加的设施设备除外）的维修、养护和更新等责任及费用。
-/

/- 专业经营单位接收设施后的责任。专业经营单位接收专业设施后承担服务区域内设施的维修、养护、更新责任和费用，业主自行增加的设施除外。 -/
def utilityMaintenanceResponsibility (professionalOperator acceptedEquipment ownerAdded : Bool) : Bool :=
  professionalOperator && acceptedEquipment && !ownerAdded

theorem utilityMaintenanceResponsibility_rule (professionalOperator acceptedEquipment ownerAdded : Bool) : utilityMaintenanceResponsibility professionalOperator acceptedEquipment ownerAdded = (professionalOperator && acceptedEquipment && !ownerAdded) := by rfl

example : utilityMaintenanceResponsibility true true false = true := by decide
example : utilityMaintenanceResponsibility true true true = false := by decide

/- 原文
第六十二条　物业管理区域内规划用于停放车辆的车位、车库，应当首先满足业主的需要，其归属由当事人通过出售、附赠、出租等方式约定。
-/

/- 规划车位与车库的业主优先。物业管理区域内规划停车的车位与车库应当首先满足业主需要。 -/
def ownerParkingPriorityApplies (inPropertyArea plannedParkingSpace plannedParkingGarage : Bool) : Bool :=
  inPropertyArea && (plannedParkingSpace || plannedParkingGarage)

theorem ownerParkingPriorityApplies_rule (inPropertyArea plannedParkingSpace plannedParkingGarage : Bool) : ownerParkingPriorityApplies inPropertyArea plannedParkingSpace plannedParkingGarage = (inPropertyArea && (plannedParkingSpace || plannedParkingGarage)) := by rfl

example : ownerParkingPriorityApplies true false true = true := by decide
example : ownerParkingPriorityApplies false true false = false := by decide

/- 原文
第六十四条　发生下列紧急情形需要维修建筑物及其附属设施的，业主大会或者业主委员会可以依法申请使用建筑物及其附属设施的维修资金：
（一）楼顶屋面防水严重损坏造成渗漏的；
（二）电梯故障危及人身安全的；
（三）楼体单侧外立面有脱落危险的；
（四）高层住宅水泵损坏导致供水中断的；
（五）管道设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身财产安全的；
（六）消防系统出现功能障碍，消防设施设备需要维修、更新、改造的；
（七）其他危及人身和房屋使用安全的情况。
前款第四项和第五项情形中已经按照相关规定移交专业经营单位维护管理的除外。
-/

/- 紧急维修资金申请及供水和管道例外。需紧急维修时业主大会或业委会可依法申请使用维修资金，第四项及第五项设施已移交专业经营单位维护管理的除外。 -/
def emergencyRepairFundApplicationAllowed (ownersAssembly ownersCommittee listedEmergency needsRepair pumpOrPipeCase alreadyTransferred : Bool) : Bool :=
  (ownersAssembly || ownersCommittee) && listedEmergency && needsRepair && !(pumpOrPipeCase && alreadyTransferred)

theorem emergencyRepairFundApplicationAllowed_rule (ownersAssembly ownersCommittee listedEmergency needsRepair pumpOrPipeCase alreadyTransferred : Bool) : emergencyRepairFundApplicationAllowed ownersAssembly ownersCommittee listedEmergency needsRepair pumpOrPipeCase alreadyTransferred = ((ownersAssembly || ownersCommittee) && listedEmergency && needsRepair && !(pumpOrPipeCase && alreadyTransferred)) := by rfl

example : emergencyRepairFundApplicationAllowed true false true true false true = true := by decide
example : emergencyRepairFundApplicationAllowed false true true true true true = false := by decide

/- 原文
第七十条　违反本条例第五十八条规定，乱搭乱建、违规饲养动物、任意弃置垃圾、排放污染物、毁坏（侵占）绿地的，由相关行政执法部门依照养犬管理、文明行为促进、城市市容和环境卫生管理等相关法律法规予以处罚。
-/

/- 任意弃置垃圾的行政处罚转介。违反第五十八条任意弃置垃圾的，由相关行政执法部门依据相关法律法规处罚。 -/
def litteringEnforcementApplies (violatesArticle58 dumpedWasteIndiscriminately : Bool) : Bool :=
  violatesArticle58 && dumpedWasteIndiscriminately

theorem litteringEnforcementApplies_rule (violatesArticle58 dumpedWasteIndiscriminately : Bool) : litteringEnforcementApplies violatesArticle58 dumpedWasteIndiscriminately = (violatesArticle58 && dumpedWasteIndiscriminately) := by rfl

example : litteringEnforcementApplies true true = true := by decide
example : litteringEnforcementApplies false true = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市物业管理条例»
