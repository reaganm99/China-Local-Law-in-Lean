import Std

/- 《来宾市公共消防设施管理条例》
来宾市人民代表大会常务委员会 · 索引公布日 2026-06-09，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市公共消防设施管理条例»

/- 原文
第二条　本市行政区域内下列公共消防设施的规划、建设、维护、使用和监督管理适用本条例：
（一）消防站、消防指挥中心、消防训练基地、灭火救援装备储备基地；
（二）市政消火栓、消防水池、消防取水平台、消防供水管网等消防供水设施；
（三）消防车通道；
（四）消防通信指挥系统、火警信号传输线路、消防指挥调度通信线路等消防通信设施；
（五）其他公共消防设施。
-/

/- 条例适用范围。本市行政区域内公共消防设施相关管理活动适用条例。 -/
def facilityOrdinanceApplies (inCity : Bool) (publicFacility : Bool) (coveredActivity : Bool) : Bool :=
  inCity && publicFacility && coveredActivity

theorem facilityOrdinanceAppliesRule (f a : Bool) : facilityOrdinanceApplies false f a = false := rfl

example : facilityOrdinanceApplies true true true = true := by decide
example : facilityOrdinanceApplies false true true = false := by decide

/- 原文
第六条　任何单位和个人都有保护公共消防设施的义务。发现损坏、挪用、妨害使用或者擅自拆除、迁移、停用公共消防设施的行为，任何单位和个人有权予以制止、举报。
鼓励、支持社会力量参与公共消防设施宣传、建设、维护和监督等工作。
-/

/- 发现违规后的举报资格。单位和个人发现所列违规行为均有权举报。 -/
def mayReportFacilityViolation (damage : Bool) (diversion : Bool) (obstruction : Bool) (unauthorizedRemoval : Bool) (unauthorizedMove : Bool) (unauthorizedShutdown : Bool) : Bool :=
  damage || diversion || obstruction || unauthorizedRemoval || unauthorizedMove || unauthorizedShutdown

theorem mayReportFacilityViolationRule : mayReportFacilityViolation false false false false false true = true := rfl

example : mayReportFacilityViolation false false false false false true = true := by decide
example : mayReportFacilityViolation false false false false false false = false := by decide

/- 原文
第七条　市、县（市、区）人民政府按照规定将公共消防设施建设纳入本级国民经济和社会发展规划、国土空间规划以及城乡消防规划、基础设施规划等专项规划。
市、县（市、区）人民政府发展改革、住房和城乡建设、自然资源、交通运输、水利、农业农村等部门和通信管理主管部门在编制基础设施相关规划时，对涉及公共消防设施布局的内容应当征求消防救援机构的意见。
公共消防设施应当与城乡基础设施同步规划、同步设计、同步建设、同步投入使用。
-/

/- 公共消防设施与城乡基础设施同步要求。规划、设计、建设和投入使用均须同步。 -/
def synchronizedFacilityLifecycle (planning : Bool) (design : Bool) (construction : Bool) (commissioning : Bool) : Bool :=
  planning && design && construction && commissioning

theorem synchronizedFacilityLifecycleRule : synchronizedFacilityLifecycle true true true false = false := rfl

example : synchronizedFacilityLifecycle true true true true = true := by decide
example : synchronizedFacilityLifecycle true true true false = false := by decide

/- 原文
第九条　市、县（市、区）消防救援机构应当依据城乡消防规划有关公共消防设施建设的内容，以及辖区公共消防设施建设不足或者不适应实际需要的情况等，提出公共消防设施建设的计划，报请同级人民政府批准。
相关部门应当依据各自职责组织落实经批准的公共消防设施建设计划。
-/

/- 经批准的建设计划落实。消防救援机构提出计划并报同级政府批准，相关部门按职责落实经批准计划。 -/
def mustImplementApprovedFacilityPlan (peerGovernmentApproved : Bool) (withinDepartmentDuties : Bool) : Bool :=
  peerGovernmentApproved && withinDepartmentDuties

theorem mustImplementApprovedFacilityPlanRule (d : Bool) : mustImplementApprovedFacilityPlan false d = false := rfl

example : mustImplementApprovedFacilityPlan true true = true := by decide
example : mustImplementApprovedFacilityPlan true false = false := by decide

/- 原文
第十六条　市、县（市）人民政府公安机关交通管理部门应当规范市政道路车辆停放，对道路交通范围内占用、堵塞、影响消防车通行的车辆依法处置，开展火灾扑救和应急救援现场及周边道路的交通管制、指挥、疏导工作，保障消防车通行。
市、县（市、区）人民政府城市管理主管部门应当对占用城市道路从事经营活动的行为严格管理，规范非机动车乱停乱放行为，疏通道路，保障消防车通行。
商业集中区、人流物流集中区的管理单位应当加强主要出入口管理，设置路障应为自动或者人工可移动路障，保障消防车通行。
-/

/- 商业及人流物流集中区出入口管理。集中区的管理单位设置路障时应采用自动或人工可移动路障。 -/
def concentratedAreaBarrierCompliant (installed : Bool) (automaticallyMovable : Bool) (manuallyMovable : Bool) : Bool :=
  !installed || automaticallyMovable || manuallyMovable

theorem concentratedAreaBarrierCompliantRule : concentratedAreaBarrierCompliant true false true = true := rfl

example : concentratedAreaBarrierCompliant true false true = true := by decide
example : concentratedAreaBarrierCompliant true false false = false := by decide

/- 原文
第二十条　市、县（市、区）人民政府住房和城乡建设、交通运输、城市管理、公安机关交通管理等部门应当将公路和城市道路等限高限宽设施的位置、权属信息与本级消防救援机构数据交换和共享，对违规设置的限高限宽设施依法处置。
县（市、区）人民政府交通运输主管部门或者乡镇人民政府应当将其批准的乡道、村道上的限高限宽设施信息通报当地消防救援机构。
公路和城乡道路限高限宽等设施的设置单位或者道路管理单位，应当制定并落实保障灾害发生后消防车能够顺畅通过的应急措施。
-/

/- 乡道村道设施信息通报程序。县级交通运输主管部门或乡镇人民政府应将其批准的乡道、村道限高限宽设施信息通报当地消防救援机构。 -/
def localFacilityNoticeRequired (coveredApprovingAuthority : Bool) (approvedByAuthority : Bool) (onTownshipOrVillageRoad : Bool) (heightOrWidthFacility : Bool) : Bool :=
  coveredApprovingAuthority && approvedByAuthority && onTownshipOrVillageRoad && heightOrWidthFacility

theorem localFacilityNoticeRequiredRule (a r f : Bool) : localFacilityNoticeRequired a false r f = false := by simp [localFacilityNoticeRequired]

example : localFacilityNoticeRequired true true true true = true := by decide
example : localFacilityNoticeRequired true false true true = false := by decide

/- 原文
第二十二条　历史文化街区、名镇、名村核心保护范围内的公共消防设施，应当按照有关的消防技术标准和规范设置。确因保护需要，无法按照标准和规范设置的，由所在地市、县（市）消防救援机构会同同级住房和城乡建设主管部门制定相应的防火安全保障方案。
-/

/- 核心保护范围的消防设施设置程序。核心保护范围内确因保护需要无法按标准设置时，由消防救援机构会同同级住建主管部门制定保障方案。 -/
def jointAlternativePlanRequired (coreProtection : Bool) (conservationNecessity : Bool) (cannotMeetStandards : Bool) : Bool :=
  coreProtection && conservationNecessity && cannotMeetStandards

theorem jointAlternativePlanRequiredRule (c n : Bool) : jointAlternativePlanRequired c n false = false := by cases c <;> cases n <;> rfl

example : jointAlternativePlanRequired true true true = true := by decide
example : jointAlternativePlanRequired true true false = false := by decide

/- 原文
第二十六条　国家综合性消防救援队、专职消防队应当熟悉责任区内的消防水源、消防通信、消防车通道等公共消防设施的基本情况，提高消防演练的针对性和灭火救援实战能力。有关部门和单位应当配合国家综合性消防救援队、专职消防队开展工作。
-/

/- 消防队所需的单位配合。有关部门和单位应当配合国家综合性消防救援队、专职消防队开展本条规定工作。 -/
def facilityWorkCooperationRequired (relevantOrganization : Bool) (coveredWork : Bool) (nationalTeam : Bool) (fullTimeTeam : Bool) : Bool :=
  relevantOrganization && coveredWork && (nationalTeam || fullTimeTeam)

theorem facilityWorkCooperationRequiredRule : facilityWorkCooperationRequired true true true false = true ∧ facilityWorkCooperationRequired true true false true = true := by decide

example : facilityWorkCooperationRequired true true false true = true := by decide
example : facilityWorkCooperationRequired true false true false = false := by decide

/- 原文
第二十七条　鼓励将物联网、云计算、大数据以及人工智能等现代信息技术运用于公共消防设施的建设和管理，将“智慧消防”融入“智慧城市”建设，提升火灾预防、火灾扑救和应急救援数字化管理水平。
-/

/- 现代信息技术的鼓励应用环节。鼓励将现代信息技术应用于公共消防设施建设与管理，两个环节均在鼓励范围内。 -/
def encouragedFacilityTechnologyUse (modernIT : Bool) (publicFacility : Bool) (construction : Bool) (management : Bool) : Bool :=
  modernIT && publicFacility && (construction || management)

theorem encouragedFacilityTechnologyUseRule : encouragedFacilityTechnologyUse true true false true = true := rfl

example : encouragedFacilityTechnologyUse true true false true = true := by decide
example : encouragedFacilityTechnologyUse true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市公共消防设施管理条例»
