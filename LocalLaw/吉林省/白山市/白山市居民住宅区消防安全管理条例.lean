import Std

/- 《白山市居民住宅区消防安全管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
-/

namespace LocalLaw.«吉林省».«白山市».«白山市居民住宅区消防安全管理条例»

/- 原文
第六条　村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下，开展下列工作：
（一）确定消防安全管理人，建立消防档案，制定防火安全公约，开展防火宣传教育、防火安全检查巡查、消防演练等工作；
（二）按照规定建立微型消防站，配备消防器材；
（三）协助保护火灾现场，配合火灾事故调查处理；
（四）对空巢老人和独居残疾人、瘫痪病人等特殊群体开展信息登记、消防安全提醒，协助排查整改火灾隐患，必要时提请有关部门和机构予以专业处置；
（五）法律、法规规定的其他职责。
-/

/- 基层管理工作。村民委员会、居民委员会在指导下确定管理人并建立档案。 -/
def meetsCommitteeRecordsDuties (managerDesignated fileEstablished : Bool) : Bool :=
  managerDesignated && fileEstablished
theorem meetsCommitteeRecordsDutiesCheck (fileEstablished : Bool) : meetsCommitteeRecordsDuties false fileEstablished = false := by rfl
example : meetsCommitteeRecordsDuties true true = true := by decide
example : meetsCommitteeRecordsDuties false false = false := by decide

/- 原文
第七条　物业服务人应当履行下列消防安全责任：
（一）制定消防安全制度，确定消防安全管理人，对物业服务人员进行消防安全培训；
（二）按照规定开展防火巡查，及时劝阻制止消防安全违法行为并留存巡查记录，发现初起火灾立即组织扑救、疏散人员；
（三）按照规定每月至少进行一次防火检查，及时发现和消除火灾隐患，并做好记录；
（四）对共用消防设施、器材和消防安全标志进行定期检测、维护保养，确保其完好有效，并做好记录；
（五）制定灭火和应急疏散预案，定期开展消防演练；
（六）按照规定在物业管理区域显著位置定期公示消防安全管理相关信息，设置消防知识宣传设施，开展消防安全宣传教育，定期向业主委员会和业主、物业使用人通报消防安全情况、提示消防安全风险；
（七）高层住宅建筑的物业服务人应当按照规定建立微型消防站，配备必要的消防器材；
（八）督促业主、物业使用人履行消防安全义务，及时劝阻制止占用消防车通道、电动车不当充电或者其他妨碍居民住宅区消防安全的行为，劝阻制止无效的，应当及时向消防救援机构等有关行政管理部门或者乡镇人民政府、街道办事处报告；
（九）法律、法规规定的其他责任。
未委托物业服务人，也未成立业主委员会的居民住宅区，村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下组织业主或者物业使用人做好消防安全管理工作。
-/

/- 物业检查记录。物业服务人每月至少检查一次并记录。 -/
def meetsMonthlyInspectionDocumentation (inspectedAtLeastOnce documented : Bool) : Bool :=
  inspectedAtLeastOnce && documented
theorem meetsMonthlyInspectionDocumentationCheck (documented : Bool) : meetsMonthlyInspectionDocumentation false documented = false := by rfl
example : meetsMonthlyInspectionDocumentation true true = true := by decide
example : meetsMonthlyInspectionDocumentation false false = false := by decide

/- 原文
第十条　物业服务人应当在消防救援机构指导下按照相关标准，在居民住宅区的消防车通道、消防车登高操作场地、出入口、电梯口、防火门等醒目位置，设置明显标志和警示标语；在疏散通道以及消火栓、灭火器、防火门、防火卷帘等消防设施器材附近，设置禁止占用、遮挡的明显标志；设有外墙保温的建筑，应当设立明显提示警示标志。
-/

/- 标志设置程序。物业服务人在消防救援机构指导下按照相关标准设置标志。 -/
def meetsSignageProcedure (underAgencyGuidance followsApplicableStandards : Bool) : Bool :=
  underAgencyGuidance && followsApplicableStandards
theorem meetsSignageProcedureCheck (followsApplicableStandards : Bool) : meetsSignageProcedure false followsApplicableStandards = false := by rfl
example : meetsSignageProcedure true true = true := by decide
example : meetsSignageProcedure false false = false := by decide

/- 原文
第十二条　按照规定设置消防控制室的居民住宅区，其管理单位应当实行二十四小时专人值班制度，每班不应少于二名值班人员。
消防控制室值班操作人员应当依法取得相应等级的消防行业特有工种职业资格证书，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。
-/

/- 人员规则。每班至少两人，操作人员依法取得相应职业资格。 -/
def meetsStaffingAndQualification (atLeastTwoOnShift operatorsQualified : Bool) : Bool :=
  atLeastTwoOnShift && operatorsQualified
theorem meetsStaffingAndQualificationCheck (operatorsQualified : Bool) : meetsStaffingAndQualification false operatorsQualified = false := by rfl
example : meetsStaffingAndQualification true true = true := by decide
example : meetsStaffingAndQualification false false = false := by decide

/- 原文
第十四条　住宅局部改造或者内部装修，应当符合消防技术标准和消防安全管理规定，不得影响其他区域消防设施的使用，并事先告知物业服务人。
-/

/- 装修告知和设施使用。事先告知物业服务人并维持其他区域消防设施可用。 -/
def satisfiesRenovationNoticeAndAccess (providerNotifiedBeforehand otherFacilitiesUsable : Bool) : Bool :=
  providerNotifiedBeforehand && otherFacilitiesUsable
theorem satisfiesRenovationNoticeAndAccessCheck (otherFacilitiesUsable : Bool) : satisfiesRenovationNoticeAndAccess false otherFacilitiesUsable = false := by rfl
example : satisfiesRenovationNoticeAndAccess true true = true := by decide
example : satisfiesRenovationNoticeAndAccess false false = false := by decide

/- 原文
第十五条　供水、供电、供气、供热、通信、有线电视等专业运营单位，应当保持由其管理的公共消防设施的完好有效，定期进行检查和维护，及时消除火灾隐患；因设备安装、线路敷设、维修作业，需临时占用、挖掘消防车通道、消防车登高操作场地等，有可能影响灭火救援的，有关单位必须事先通知当地消防救援机构、居民住宅区的物业服务人，并及时恢复原状。
-/

/- 临时作业事前通知。触发通知义务时须事先通知当地消防救援机构和物业服务人。 -/
def completesPriorNotice (rescueAgencyNotified propertyProviderNotified : Bool) : Bool :=
  rescueAgencyNotified && propertyProviderNotified
theorem completesPriorNoticeCheck (propertyProviderNotified : Bool) : completesPriorNotice false propertyProviderNotified = false := by rfl
example : completesPriorNotice true true = true := by decide
example : completesPriorNotice false false = false := by decide

/- 原文
第十六条　对存在影响居民住宅区消防安全的区域性火灾隐患，当地人民政府应当制定并组织实施整治工作规划，及时督促消除火灾隐患。对存在严重威胁公共消防安全隐患的单位和场所，当地人民政府统筹督促责任主体采取改造、搬迁等措施消除火灾隐患；依法责令停产、停用的，按照有关法律法规执行。火灾隐患短期内难以消除的，应当增设消防水源、增配消防器材、规范管线敷设、开辟消防疏散通道等防控措施，确保消防安全。对整改难度大、涉及面广的重大火灾隐患，应当实行挂牌督办。
-/

/- 挂牌督办。重大火灾隐患整改难度大且涉及面广时实行挂牌督办。 -/
def requiresListedSupervision (difficultToRemedy wideImpact : Bool) : Bool :=
  difficultToRemedy && wideImpact
theorem requiresListedSupervisionCheck (wideImpact : Bool) : requiresListedSupervision false wideImpact = false := by rfl
example : requiresListedSupervision true true = true := by decide
example : requiresListedSupervision false false = false := by decide

/- 原文
第十八条　任何单位和个人不得在居民住宅区实施下列行为：
（一）遮挡、覆盖疏散指示标志，占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高操作场地，不得在消防车通道上方、登高作业面设置妨碍消防车作业的障碍物；
（二）在建筑的公共门厅、疏散走道、楼梯间、安全出口等公共区域停放电动车、电动车畜电池，或者对其充电；擅自外接电线、插座为电动车、畜电池充电；携带电动车或者其畜电池进入电梯轿厢；
（三）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓；
（四）占用防火间距，妨碍防火门、防火卷帘正常启闭使用，擅自拆除防火门、防火卷帘；
（五）损坏建筑内电缆井、管道井等竖向管井的防火分隔、防火封堵，或者在电缆井、管道井内堆放杂物；
（六）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备用具，造成火灾隐患；
（七）违反规定进行电焊、气焊、气割等具有火灾危险的作业；
（八）违反消防安全管理规定，对建筑外立面进行装修、装饰，破坏建筑防火、防烟性能，妨碍灭火救援；
（九）在居民住宅区窗户、阳台、外墙面安装影响逃生、灭火救援的防盗网、户外广告、大型显示屏等障碍物；
（十）擅自改变住宅用途，用于餐饮、生产、加工、仓储、歌舞娱乐、经营性培训等经营活动；
（十一）法律、法规规定的其他影响居民住宅区消防安全的行为。
-/

/- 疏散通道与安全出口。居民住宅区禁止占用疏散通道或安全出口。 -/
def prohibitsBlockedEgress (occupiesPassage occupiesExit : Bool) : Bool :=
  occupiesPassage || occupiesExit
theorem prohibitsBlockedEgressCheck (occupiesExit : Bool) : prohibitsBlockedEgress true occupiesExit = true := by rfl
example : prohibitsBlockedEgress true true = true := by decide
example : prohibitsBlockedEgress false false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市居民住宅区消防安全管理条例»
