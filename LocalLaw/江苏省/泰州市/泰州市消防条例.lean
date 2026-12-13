import Std

/- 《泰州市消防条例》
泰州市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市消防条例»

/- 原文
第十八条　对城中村、老旧小区等区域进行更新、改造，应当同步规划、建设公共消防设施。暂未列入改造且公共消防设施不能满足消防安全需要的区域，市、县级市（区）人民政府应当采取下列消防安全措施，改善消防安全条件，提高火灾预防和扑救能力：
（一）开辟消防车通道并保持畅通；
（二）设置消防水源，配备轻便型消防车辆，配置消防水枪、水带和灭火器等消防设施、器材；
（三）更新、改造老旧电气线路、燃气管道，并安装相关安全保护装置；
（四）其他改善消防安全条件的措施。
-/

/- 第二句政府改善职责。对于条文所指暂未列入改造且公共消防设施不足的区域，市、县级市（区）人民政府应当采取改善消防安全条件的措施 -/
def requiresGovernmentFireSafetyImprovements
    (listedGovernment listedArea includedInRenewal facilitiesInsufficient : Bool) : Bool :=
  listedGovernment && listedArea && !includedInRenewal && facilitiesInsufficient

theorem governmentImprovementRequiresBothAreaConditions
    (includedInRenewal facilitiesInsufficient : Bool) :
    requiresGovernmentFireSafetyImprovements true true includedInRenewal facilitiesInsufficient
      = true ↔ includedInRenewal = false ∧ facilitiesInsufficient = true := by
  cases includedInRenewal <;> cases facilitiesInsufficient <;> decide

example : requiresGovernmentFireSafetyImprovements true true false true = true := by decide
example : requiresGovernmentFireSafetyImprovements true true true true = false := by decide

/- 原文
第三十八条　开发区、工业园区、风景名胜区等各类园区的管理机构依照本级人民政府赋予的职责，做好管理区域内的消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
-/

/- 园区管理机构依法履行消防监督管理职责的授权分支。各类园区管理机构依照本级政府赋予的职责开展辖区消防工作，条文另规定按照授权依法履行消防监督管理职责 -/
def satisfiesAuthorizedParkSupervisionBranch
    (parkManagementBody authorized actsLawfully : Bool) : Bool :=
  parkManagementBody && authorized && actsLawfully

theorem parkSupervisionRequiresAuthorizationAndLegality (authorized actsLawfully : Bool) :
    satisfiesAuthorizedParkSupervisionBranch true authorized actsLawfully = true ↔
      authorized = true ∧ actsLawfully = true := by
  cases authorized <;> cases actsLawfully <;> decide

example : satisfiesAuthorizedParkSupervisionBranch true true true = true := by decide
example : satisfiesAuthorizedParkSupervisionBranch true false true = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市消防条例»


/- 《泰州市消防条例》
泰州市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市消防条例».Extra27

/- 原文
第二十七条　生产、经营、储存易燃易爆危险品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的有关人员兼职承担专业处置工作，设置辅助应急救援指挥决策的专用资料箱，根据需要配备专用灭火器材、储备专用灭火药剂并保持完好有效；发生事故时，应当立即启动应急救援预案，调派专业处置人员及时采取措施，防止引发爆炸、中毒、环境污染等其他事故，并为消防救援提供技术支持，协助做好堵漏、关阀、输转等应急处置工作。
-/

/- 重点单位人员指定职责。生产、经营、储存相关危险品的重点单位应指定具备所要求资格的兼职处置人员 -/
def designationRequired (keyUnit produces trades stores : Bool) : Bool :=
  keyUnit && (produces || trades || stores)

def designationDutyMet (keyUnit produces trades stores designatedQualifiedPerson : Bool) : Bool :=
  !designationRequired keyUnit produces trades stores || designatedQualifiedPerson

theorem keyStorageUnitMustDesignate :
    designationRequired true false false true = true := by decide

example : designationDutyMet true false false true false = false := by decide
example : designationDutyMet true false false true true = true := by decide

/- 原文
第二十八条　大型商业综合体和生产、经营、储存易燃易爆危险品场所的集中区域组建的消防安全区域联防互助组织，应当建立完善区域联防制度和通讯联络、应急响应机制，共同开展消防安全检查、火灾隐患整改等活动，及时处置初起火灾。
-/

/- 联防组织机制及协作职责。适用的联防互助组织应建立联防制度、联络及应急响应机制，并共同开展检查及整改 -/
def mutualAidGovernanceMet (regionalRules communication response jointInspections jointRemediation :
    Bool) : Bool :=
  regionalRules && communication && response && jointInspections && jointRemediation

theorem communicationMechanismRequired (rules response inspections remediation : Bool) :
    mutualAidGovernanceMet rules false response inspections remediation = false := by
  simp [mutualAidGovernanceMet]

example : mutualAidGovernanceMet true true true true true = true := by decide
example : mutualAidGovernanceMet true true true true false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市消防条例».Extra27
