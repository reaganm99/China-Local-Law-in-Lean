import Std

/- 《淮南市消防安全管理规定》
淮南市人民代表大会常务委员会 · 索引公布日 2021-12-29，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市消防安全管理规定»

/- 原文
第四条　各级消防安全委员会定期召开会议，协调解决本行政区域消防工作中的重大问题，督促成员单位落实消防安全管理责任，组织开展消防安全专项治理、消防工作考核等工作。
-/

/- 委员会会议与协调督促。消防安全委员会定期召开会议，并承担重大问题协调和责任落实督促工作 -/
def committeeCoordination (isCommittee regularMeetings coordinatesMajorIssues supervisesMembers : Bool) : Bool :=
  isCommittee && regularMeetings && coordinatesMajorIssues && supervisesMembers

theorem committeeCoordinationAccepts : committeeCoordination true true true true = true := by decide

example : committeeCoordination true true true true = true := by decide
example : committeeCoordination true false true true = false := by decide

/- 原文
第九条　任何单位和个人都有依法维护消防安全、保护消防设施、预防火灾、报告火警的义务；有权投诉、举报消防安全违法行为，有权检举、控告负有消防安全管理职责的部门及其工作人员的违法失职行为。
-/

/- 投诉举报和检举控告。单位或个人可投诉举报消防安全违法，亦可检举控告主管部门或工作人员的违法失职 -/
def reportingRight (unitOrPerson fireSafetyViolation regulatorMisconduct : Bool) : Bool :=
  unitOrPerson && (fireSafetyViolation || regulatorMisconduct)

theorem reportingRightAccepts : reportingRight true false true = true := by decide

example : reportingRight true false true = true := by decide
example : reportingRight true false false = false := by decide

/- 原文
第十条　县、区人民政府改造老旧小区、城中村等区域时，应当同步建设公共消防设施。暂未列入改造且公共消防设施不能满足消防安全需要的，应当采取下列消防安全措施：
（一）开辟消防通道并保持畅通；
（二）设置消防水源，配置消防水枪、水带和灭火器等消防设备；
（三）更新、改造老旧电气线路，安装电气安全保护装置；
建立微型消防站，并逐步配备小型消防车或者消防摩托车；
（五）新建、改建电动车集中停放场所，完善配套充电设施。
前款规定区域的村（居）民委员会应当组织开展消防安全区域联防工作。
-/

/- 改造项目的同步建设责任。县区人民政府改造条文所列区域时应当同步安排公共消防设施建设 -/
def simultaneousConstructionDuty (countyOrDistrictGovernment coveredArea renovation : Bool) : Bool :=
  countyOrDistrictGovernment && coveredArea && renovation

theorem simultaneousConstructionDutyAccepts : simultaneousConstructionDuty true true true = true := by decide

example : simultaneousConstructionDuty true true true = true := by decide
example : simultaneousConstructionDuty true true false = false := by decide

/- 原文
第十二条　住宿与生产、储存、经营合用场所住宿部分与其他部分应当按照规定采取必要的防火分隔和设置消防设施，不符合消防安全要求的不得居住。
禁止在住宿与生产、储存、经营合用场所生产、储存、使用易燃易爆物品。
-/

/- 合用场所的居住限制。仅取住宿与生产、储存、经营合用时的居住限制。消防安全要求是否满足由外部核实。 -/
def residenceRestriction (mixedUse meetsFireRequirements : Bool) : Bool :=
  mixedUse && !meetsFireRequirements

theorem residenceRestrictionIff (m f : Bool) :
    residenceRestriction m f = true ↔ m = true ∧ f = false := by
  cases m <;> cases f <;> decide

example : residenceRestriction true false = true := rfl
example : residenceRestriction true true = false := rfl
example : residenceRestriction false false = false := rfl

/- 原文
第十五条　物业服务企业发现管理区域内共用消防设施损坏，需要动用专项维修资金进行维修、更新和改造的，按照相关规定办理。
-/

/- 专项维修资金办理程序。物业服务企业发现共用消防设施损坏并需专项维修资金维修更新改造时，依相关规定办理 -/
def maintenanceFundProcedure (propertyServiceProvider sharedFacilitiesDamaged needsSpecialFunds : Bool) : Bool :=
  propertyServiceProvider && sharedFacilitiesDamaged && needsSpecialFunds

theorem maintenanceFundProcedureAccepts : maintenanceFundProcedure true true true = true := by decide

example : maintenanceFundProcedure true true true = true := by decide
example : maintenanceFundProcedure true true false = false := by decide

/- 原文
第十六条　未实行物业服务的住宅小区，应当由其所在地的乡镇人民政府、街道办事处负责组织落实消防安全管理责任。
-/

/- 无物业住宅小区的组织责任。住宅小区未实行物业服务时，其所在地乡镇人民政府或街道办事处负责组织落实管理责任 -/
def localOrganizationDuty (residential propertyService competentLocalOffice : Bool) : Bool :=
  residential && !propertyService && competentLocalOffice

theorem localOrganizationDutyAccepts : localOrganizationDuty true false true = true := by decide

example : localOrganizationDuty true false true = true := by decide
example : localOrganizationDuty true true true = false := by decide

/- 原文
第二十六条　本规定所称电动车，是指以电池为能量来源或者辅助能量来源，将电能转化为机械能的车辆，包括电动自行车、电动摩托车以及低速电动三轮、四轮车，电动汽车除外。
-/

/- 电动车定义和电动汽车例外。以电池作动力或辅助动力并将电能转化为机械能的车辆纳入定义，排除电动汽车 -/
def electricVehicleDefinition (vehicle usesBattery convertsEnergy electricCar : Bool) : Bool :=
  vehicle && usesBattery && convertsEnergy && !electricCar

theorem electricVehicleDefinitionAccepts : electricVehicleDefinition true true true false = true := by decide

example : electricVehicleDefinition true true true false = true := by decide
example : electricVehicleDefinition true true true true = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市消防安全管理规定»
