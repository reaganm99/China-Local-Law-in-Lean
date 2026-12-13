import Std

/- 《海东市城市地下综合管廊管理条例》
海东市人民代表大会常务委员会 · 索引公布日 2022-10-27，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
-/

namespace LocalLaw.«青海省».«海东市».«海东市城市地下综合管廊管理条例»

/- 原文
第三条　本条例所称城市地下综合管廊（以下简称管廊），是指建于城市地下空间用于容纳两类及以上城市工程管线的构筑物及其附属设施，属于城市公共基础设施。
本条例所称城市工程管线（以下简称管线），是指城市公共空间范围内为满足生活、生产需要的给水、排水、燃气、热力、电力、通信、有线广播电视等市政公用设施管线。
本条例所称附属设施，包括用于维护管廊正常运行的消防、排水、通风、照明、供电、通信、监控与报警系统等设施。
-/

/- 城市地下构筑物容纳的工程管线类别。符合其余定义条件时，管廊容纳的城市工程管线应有两类及以上。 -/
def meetsPipelineClassMinimum (classes : Nat) : Bool :=
  decide (2 ≤ classes)

theorem twoClassesMeetMinimum : meetsPipelineClassMinimum 2 = true := by decide

example : meetsPipelineClassMinimum 3 = true := by decide
example : meetsPipelineClassMinimum 1 = false := by decide

/- 原文
第十条　管廊专项规划应当与地下空间开发利用、道路交通、城市排水防涝、文物保护、人民防空等专项规划相衔接，合理确定管廊建设布局、管线种类、断面形式、平面位置、竖向控制以及建设规模和时序，综合考虑城市发展和安全。
-/

/- 专项规划与道路交通、文物保护规划的衔接。管廊专项规划应与道路交通和文物保护等相关专项规划衔接。 -/
def coordinatesWithRoadAndHeritagePlans (roadPlanAligned heritagePlanAligned : Bool) : Bool :=
  roadPlanAligned && heritagePlanAligned

theorem coordinationRequiresHeritagePlanAlignment (roadPlanAligned : Bool) : coordinatesWithRoadAndHeritagePlans roadPlanAligned false = false := by
  cases roadPlanAligned <;> rfl

example : coordinatesWithRoadAndHeritagePlans true true = true := rfl
example : coordinatesWithRoadAndHeritagePlans true false = false := rfl

/- 原文
第十三条　管廊建设单位应当按照建设程序办理管廊建设工程手续，涉及人民防空、河道及堤防设施或者消防安全、文物保护、林木保护、军事用地等情况的，应当依法办理相关手续。
管廊建设应当符合国家相关标准、规范要求和管廊工程设计方案，并采取污染防治和生态保护措施。
-/

/- 工程一般手续与文物保护手续。建设单位应按建设程序办理工程手续，涉及文物保护时依法办理相关手续。 -/
def compliesWithHeritageProjectProcedures (constructionProceduresCompleted heritageProceduresCompleted : Bool) : Bool :=
  constructionProceduresCompleted && heritageProceduresCompleted

theorem heritageProjectRequiresHeritageProcedures (constructionProceduresCompleted : Bool) : compliesWithHeritageProjectProcedures constructionProceduresCompleted false = false := by
  cases constructionProceduresCompleted <;> rfl

example : compliesWithHeritageProjectProcedures true true = true := rfl
example : compliesWithHeritageProjectProcedures true false = false := rfl

/- 原文
第二十条　管廊运营单位负责管廊及附属设施的维护管理，履行以下职责：
（一）保持管廊整洁、照明和通风良好，养护和维修管廊共用设施设备与附属设施，建立养护和维修档案，保障设施设备正常运转；
（二）建立健全值班制度，与管线单位共享安全监控管理数据，对管廊运行情况进行实时监控，配合管线单位进行巡查、养护和维修，排查、排除可能影响管线安全和威胁公众生命财产安全的隐患；
（三）建立健全安全生产的规章制度和操作规程，配备相应的专业技术人员，并进行安全生产教育和培训；
（四）制定应急预案，配备相应的应急救援人员和设备物资，定期组织应急演练，及时、妥善处置影响管廊安全的危险情形；
（五）建立管线安全监测预警机制，重点监控可能产生危险情形的管线，及时处置安全隐患，制止影响管廊安全的施工行为；
（六）加强管廊安全保护宣传，在管廊及其周边区域的有关设施、设备上设置明显的安全警示标识；
（七）保障管廊安全运行应当履行的其他职责。
-/

/- 养护与维修档案职责。运营单位应建立养护和维修档案。 -/
def maintenanceRecordsComplete (upkeepRecordsEstablished repairRecordsEstablished : Bool) : Bool :=
  upkeepRecordsEstablished && repairRecordsEstablished

theorem recordkeepingRequiresRepairRecords (upkeepRecordsEstablished : Bool) : maintenanceRecordsComplete upkeepRecordsEstablished false = false := by
  cases upkeepRecordsEstablished <;> rfl

example : maintenanceRecordsComplete true true = true := rfl
example : maintenanceRecordsComplete true false = false := rfl

/- 原文
第二十九条　在管廊安全保护区内从事下列活动，施工单位应当事先向市住房和城乡建设行政主管部门报告，并提供管廊运营单位认可的施工安全保护方案。
（一）新建、改建、扩建或者拆除建筑物和构筑物；
（二）敷设管线、地面堆载、基坑开挖、爆破、桩基础施工、灌浆、钻探；
（三）挖掘城市道路、河道水渠；
（四）可能危害管廊安全的其他行为。
管廊紧急抢修需要挖掘城市道路的，管廊运营单位应当及时报告相关主管部门，并按照规定补办道路挖掘手续。
管廊运营单位在挖掘城市道路施工或者其他破土施工完成后，应按规定进行修复并通过相关主管部门的验收。
-/

/- 运营单位挖掘城市道路施工后的修复和验收。施工完成后应按规定修复并通过相关主管部门验收。 -/
def postExcavationDutiesFulfilled (restoredAsRequired passedAcceptanceInspection : Bool) : Bool :=
  restoredAsRequired && passedAcceptanceInspection

theorem postExcavationRequiresAcceptance (restoredAsRequired : Bool) : postExcavationDutiesFulfilled restoredAsRequired false = false := by
  cases restoredAsRequired <;> rfl

example : postExcavationDutiesFulfilled true true = true := rfl
example : postExcavationDutiesFulfilled true false = false := rfl

end LocalLaw.«青海省».«海东市».«海东市城市地下综合管廊管理条例»
