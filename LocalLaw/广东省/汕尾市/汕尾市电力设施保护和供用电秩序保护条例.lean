import Std

/- 《汕尾市电力设施保护和供用电秩序保护条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2021-01-21，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市电力设施保护和供用电秩序保护条例»

/- 原文
第三条　电力设施保护和供用电秩序维护坚持安全第一、高效有序、综合治理的方针，实行政府、企业和群众相结合的原则。
-/

/- 行政管理方针。统合安全优先、高效有序、综合治理，并结合政府、企业及群众。 -/
def powerManagementPrinciples (safetyFirst efficientAndOrderly comprehensiveGovernance governmentParticipates enterprisesParticipate publicParticipates : Bool) : Bool :=
  safetyFirst && efficientAndOrderly && comprehensiveGovernance && governmentParticipates && enterprisesParticipate && publicParticipates

theorem powerManagementPrinciples_requirements (safetyFirst efficientAndOrderly comprehensiveGovernance governmentParticipates enterprisesParticipate publicParticipates : Bool) :
    powerManagementPrinciples safetyFirst efficientAndOrderly comprehensiveGovernance governmentParticipates enterprisesParticipate publicParticipates = true ↔ (safetyFirst && efficientAndOrderly && comprehensiveGovernance && governmentParticipates && enterprisesParticipate && publicParticipates) = true := Iff.rfl

example : powerManagementPrinciples true true true true true true = true := by decide
example : powerManagementPrinciples true true true true true false = false := by decide

/- 原文
第七条　任何单位和个人都有保护电力设施的义务，对危害电力设施和供用电安全的行为，有权制止并向电力行政主管部门、公安部门举报。
-/

/- 制止及举报权。单位或个人针对危害电力设施和供用电安全的行为享有制止及举报权。 -/
def powerHazardReportRight (unitOrIndividual endangersFacilitiesOrPowerSafety : Bool) : Bool :=
  unitOrIndividual && endangersFacilitiesOrPowerSafety

theorem powerHazardReportRight_requirements (unitOrIndividual endangersFacilitiesOrPowerSafety : Bool) :
    powerHazardReportRight unitOrIndividual endangersFacilitiesOrPowerSafety = true ↔ (unitOrIndividual && endangersFacilitiesOrPowerSafety) = true := Iff.rfl

example : powerHazardReportRight true true = true := by decide
example : powerHazardReportRight true false = false := by decide

/- 原文
第十六条　新建、改建或者扩建电力设施，需要损害农作物，砍伐树木、竹子等高杆植物，或者拆迁建筑物、构筑物及其他设施的，建设单位与有关权属人签订协议后，按照有关补偿标准对有关权属人给予一次性经济补偿，有关权属人不得再种植危及电力设施的植物或者建设建筑物、构筑物及其他设施。
-/

/- 一次性经济补偿。建设、改建或扩建引起列明的损害、砍伐或拆迁需要时，签订协议后按照标准给予权属人一次性经济补偿。 -/
def powerProjectCompensationDue (isCoveredProject needsListedImpact agreementSigned : Bool) : Bool :=
  isCoveredProject && needsListedImpact && agreementSigned

theorem powerProjectCompensationDue_requirements (isCoveredProject needsListedImpact agreementSigned : Bool) :
    powerProjectCompensationDue isCoveredProject needsListedImpact agreementSigned = true ↔ (isCoveredProject && needsListedImpact && agreementSigned) = true := Iff.rfl

example : powerProjectCompensationDue true true true = true := by decide
example : powerProjectCompensationDue true true false = false := by decide

/- 原文
第十八条　电力设施与公用工程、城市绿化工程和其他工程在新建、改建或者扩建中相互妨碍时，双方应当按照国家有关规定协商，或共同委托有法定资质的第三方就迁移、采取必要的防护措施提出方案和预算，并在达成协议后，采取拆迁复建或资金补偿的方式进行处理。
-/

/- 相互妨碍工程的处理。双方协商或共同委托有资质第三方提出方案和预算，协议后采取拆迁复建或资金补偿。 -/
def powerProjectConflictResolved (directConsultation jointQualifiedPlan agreement replacesFacilities paysCompensation : Bool) : Bool :=
  (directConsultation || jointQualifiedPlan) && agreement && (replacesFacilities || paysCompensation)

theorem powerProjectConflictResolved_requirements (directConsultation jointQualifiedPlan agreement replacesFacilities paysCompensation : Bool) :
    powerProjectConflictResolved directConsultation jointQualifiedPlan agreement replacesFacilities paysCompensation = true ↔ ((directConsultation || jointQualifiedPlan) && agreement && (replacesFacilities || paysCompensation)) = true := Iff.rfl

example : powerProjectConflictResolved false true true false true = true := by decide
example : powerProjectConflictResolved false true false false true = false := by decide

/- 原文
第二十二条　电力行政主管部门、公安机关和电力企业应当建立电力设施保护联防制度，可以在电力企业设置建立实体化运作的联防协作专班，做好以下电力设施安全保卫工作：
（一）组织、协调打击破坏或盗窃电力设施、盗窃电能等违法犯罪活动；
（二）依法实施电力行政执法，维护正常的供用电秩序；
（三）开展电力线路巡查等工作；
（四）维护电力建设秩序，保障重点电力工程建设正常进行；
（五）其他与电力设施保护有关的工作。
-/

/- 行政协作和工程秩序。电力行政主管部门、公安机关及电力企业建立联防制度，维护建设秩序并保障重点工程。 -/
def powerProtectionCoordination (administrationParticipates policeParticipate enterprisesParticipate hasJointSystem maintainsConstructionOrder protectsKeyProjects : Bool) : Bool :=
  administrationParticipates && policeParticipate && enterprisesParticipate && hasJointSystem && maintainsConstructionOrder && protectsKeyProjects

theorem powerProtectionCoordination_requirements (administrationParticipates policeParticipate enterprisesParticipate hasJointSystem maintainsConstructionOrder protectsKeyProjects : Bool) :
    powerProtectionCoordination administrationParticipates policeParticipate enterprisesParticipate hasJointSystem maintainsConstructionOrder protectsKeyProjects = true ↔ (administrationParticipates && policeParticipate && enterprisesParticipate && hasJointSystem && maintainsConstructionOrder && protectsKeyProjects) = true := Iff.rfl

example : powerProtectionCoordination true true true true true true = true := by decide
example : powerProtectionCoordination true true true true true false = false := by decide

/- 原文
第二十四条　任何单位和个人不得在变电设施、电力线路设施及电力线路保护区范围内实施下列行为：
（一）破坏、哄抢、盗窃发电设施、变电设施的器材或者损坏其建筑物、构筑物，或者扰乱其运行秩序；
（二）擅自攀登、拆卸变压器及其附属设施；
（三）利用变电设施、发电设施的围墙搭建铁皮屋等建筑物、构筑物，或者挖掘沟渠危害其安全；
（四）损坏、封堵变电设施的进站、检修道路，或者在其附近堆放、焚烧谷物、草料、稻草等物品；
（五）在变电设施、发电设施及其辅助设施周围或者架空电力线路导线两侧各三百米的区域内施放风筝、气球、孔明灯等空中飘浮物体或者进行未经依法批准的飞行、滑翔活动；
（六）擅自攀登架空电力线路的杆、塔等设施，或者在其杆、塔上架设线路、张贴广告、悬挂广告牌及其他物品；
（七）损坏、擅自占用地下电力电缆通道或者其他电力辅助线路通道铺设管线；
（八）在海洋、江河、湖泊、水库等水底电缆保护区内抛锚、拖锚、炸鱼、挖沙；
（九）烧窑、烧荒、烧田埂、烧稻草和燃放烟花爆竹等可能危及电力设施安全的野外用火；
（十）种植树木、竹子等高杆植物或者搭建棚屋、铁皮屋等建筑物、构筑物可能危及电力设施安全的；
（十一）堆放谷物、草料、垃圾、矿渣、帆布、塑料薄膜以及其他易燃物、易爆物、易飘挂物或者使用钓竿、钓线钓鱼等可能危及电力设施安全的物品；
（十二）损坏或者封堵发电厂专用的水、油、气、灰、渣、煤等输送管线及专用道路；
（十三）法律、法规规定的其他可能危及电力设施安全的行为。
-/

/- 第（十）项种植及搭建。适用范围内，种植高杆植物或者搭建列明建筑物构筑物并可能危害设施安全的行为被禁止。 -/
def powerZoneVegetationProhibited (withinCoveredArea plantsTallVegetation buildsCoveredStructure mayEndangerFacilities : Bool) : Bool :=
  withinCoveredArea && (plantsTallVegetation || buildsCoveredStructure) && mayEndangerFacilities

theorem powerZoneVegetationProhibited_requirements (withinCoveredArea plantsTallVegetation buildsCoveredStructure mayEndangerFacilities : Bool) :
    powerZoneVegetationProhibited withinCoveredArea plantsTallVegetation buildsCoveredStructure mayEndangerFacilities = true ↔ (withinCoveredArea && (plantsTallVegetation || buildsCoveredStructure) && mayEndangerFacilities) = true := Iff.rfl

example : powerZoneVegetationProhibited true true false true = true := by decide
example : powerZoneVegetationProhibited true true false false = false := by decide

/- 原文
第三十七条　用户应当按照用电计量装置的计量值及时足额缴纳电费，不得危害供用电安全和扰乱供用电秩序。
禁止下列窃电行为：
（一）在供电企业的电力设施上，擅自接线用电；
（二）绕越供电企业的用电计量装置用电；
（三）伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印用电；
（四）故意损坏供电企业用电计量装置用电；
（五）故意使供电企业的用电计量装置计量不准或者失效用电；
（六）采取非法技术手段给电费充值卡充值并使用；
（七）使用特制窃电装置用电；
（八）私自变更变压器铭牌参数用电；
（九）私自调整分时用电计量装置的参数少交电费；
（十）采用其他方法窃电的。
供电企业发现存在前款规定行为的，可以采取录像、摄影、现场封存非法用电装置和保存负荷监控、用电信息采集终端及其他监测装置记录等手段保留证据，及时向公安机关、电力行政主管部门报告，并配合处理。
-/

/- 第一款电费缴纳。按计量值缴纳电费，缴纳须及时、足额。 -/
def powerBillPaymentCompliant (basedOnMeter paidOnTime paidInFull : Bool) : Bool :=
  basedOnMeter && paidOnTime && paidInFull

theorem powerBillPaymentCompliant_requirements (basedOnMeter paidOnTime paidInFull : Bool) :
    powerBillPaymentCompliant basedOnMeter paidOnTime paidInFull = true ↔ (basedOnMeter && paidOnTime && paidInFull) = true := Iff.rfl

example : powerBillPaymentCompliant true true true = true := by decide
example : powerBillPaymentCompliant true true false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市电力设施保护和供用电秩序保护条例»
