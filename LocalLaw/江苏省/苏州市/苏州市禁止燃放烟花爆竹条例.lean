import Std

/- 《苏州市禁止燃放烟花爆竹条例》
苏州市人民代表大会常务委员会 · 索引公布日 2017-06-07，施行日 2017-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市禁止燃放烟花爆竹条例»

/- 原文
第六条　市、县级市（区）人民政府应当加强对禁止燃放烟花爆竹工作的组织领导，建立议事协调机构，统筹协调禁止燃放烟花爆竹工作中的重大事项。
镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理范围，加强组织协调和指导监督。
本市各级人民政府应当将禁止燃放烟花爆竹的相关经费列入本级财政预算。
-/

/- 政府组织协调及预算职责。市、县级市（区）政府负责设立议事协调机构和统筹重大事项，镇政府与街道办事处负责纳入基层综合治理和加强组织协调、指导监督，本市各级政府还须列入本级预算 -/
inductive CoordinationAuthority where
  | municipalGovernment
  | districtGovernment
  | townGovernment
  | subdistrictOffice

def fulfillsCoordinationDuties (authority : CoordinationAuthority)
    (coordinationBody majorIssues grassrootsGovernance guidanceAndSupervision
      ownBudget : Bool) : Bool :=
  match authority with
  | .municipalGovernment | .districtGovernment => coordinationBody && majorIssues && ownBudget
  | .townGovernment => grassrootsGovernance && guidanceAndSupervision && ownBudget
  | .subdistrictOffice => grassrootsGovernance && guidanceAndSupervision

theorem townshipBudgetRequired (body major grassroots supervision : Bool) :
    fulfillsCoordinationDuties .townGovernment body major grassroots supervision false = false := by
  simp [fulfillsCoordinationDuties]

example : fulfillsCoordinationDuties .districtGovernment true false true true true = false := by decide
example : fulfillsCoordinationDuties .townGovernment false false true true true = true := by decide
example : fulfillsCoordinationDuties .subdistrictOffice false false true true false = true := by decide

/- 原文
第八条　本市各级人民政府及其有关部门、派出机构应当定期组织开展禁止燃放烟花爆竹的宣传，并在重大节日期间加大宣传力度。
有关部门在办理工商注册登记、婚姻登记、户籍登记、产权登记等业务时，应当通过发放告知书、设立告知牌等形式，开展禁止燃放烟花爆竹的宣传。
市容市政（城市管理）部门应当将禁止燃放烟花爆竹要求纳入市容环境卫生责任书的内容。
环境保护、气象部门在重污染天气预警期间向社会发布空气质量、气象信息时，应当进行全面禁止燃放烟花爆竹提示。
-/

/- 第一款政府及其部门、派出机构的定期宣传和节日宣传。各级政府及其有关部门、派出机构应定期开展宣传，重大节日期间还应加大宣传力度 -/
def meetsPublicityDuties (majorFestival periodicPublicity increasedEffort : Bool) : Bool :=
  periodicPublicity && (!majorFestival || increasedEffort)

theorem festivalPublicityNeedsExtraEffort (periodicPublicity : Bool) :
    meetsPublicityDuties true periodicPublicity false = false := by
  simp [meetsPublicityDuties]

example : meetsPublicityDuties false true false = true := by decide
example : meetsPublicityDuties true true true = true := by decide
example : meetsPublicityDuties true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市禁止燃放烟花爆竹条例»


/- 《苏州市禁止燃放烟花爆竹条例》
苏州市人民代表大会常务委员会 · 索引公布日 2017-06-07，施行日 2017-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市禁止燃放烟花爆竹条例».Extra4

/- 原文
第四条　在禁止燃放烟花爆竹区域、地点，任何单位和个人不得燃放烟花爆竹。
在禁止燃放烟花爆竹区域、地点，任何单位和个人不得销售烟花爆竹。
本市行政区域内禁止生产烟花爆竹。
烟花爆竹的储存、运输，依照国务院《烟花爆竹安全管理条例》执行。
-/

/- 禁止范围及储运合规。禁放地点禁燃放、禁销售，全市禁止生产，储存运输依国务院条例。 -/
inductive FireworksActivity where
  | discharge | sale | manufacture | storage | transport
  deriving DecidableEq

def municipalFireworksProhibited (inCity bannedSite : Bool) : FireworksActivity → Bool
  | .discharge | .sale => bannedSite
  | .manufacture => inCity
  | .storage | .transport => false

def followsNationalStorageTransportRule (activity : FireworksActivity) (compliesWithNationalRegulation : Bool) : Bool :=
  match activity with
  | .storage | .transport => compliesWithNationalRegulation
  | _ => true

theorem prohibitionAtDesignatedSite (inCity bannedSite : Bool) :
    (municipalFireworksProhibited inCity bannedSite .discharge = true ∧
      municipalFireworksProhibited inCity bannedSite .sale = true) ↔ bannedSite = true := by
  simp [municipalFireworksProhibited]

example : municipalFireworksProhibited true false .manufacture = true := by decide
example : municipalFireworksProhibited true false .sale = false := by decide
example : followsNationalStorageTransportRule .transport false = false := by decide

/- 原文
第五条　在重污染天气预警期间，本市行政区域全面禁止燃放烟花爆竹。
重污染天气预警信息由市人民政府按照规定程序向社会发布。
-/

/- 重污染天气预警。重污染天气预警期间全市禁放，预警信息由市政府按程序向社会发布。 -/
def citywideWarningBan (inCity duringHeavyPollutionWarning : Bool) : Bool :=
  inCity && duringHeavyPollutionWarning

def heavyPollutionWarningPublication (publishedByMunicipalGovernment followedProcedure publiclyPublished : Bool) : Bool :=
  publishedByMunicipalGovernment && followedProcedure && publiclyPublished

theorem citywideWarningBanIff (inCity duringHeavyPollutionWarning : Bool) :
    citywideWarningBan inCity duringHeavyPollutionWarning = true ↔
    inCity = true ∧ duringHeavyPollutionWarning = true := by
  simp [citywideWarningBan, Bool.and_eq_true]

example : citywideWarningBan true true = true := by decide
example : citywideWarningBan true false = false := by decide
example : heavyPollutionWarningPublication true false true = false := by decide

/- 原文
第十条　在本市行政区域内不得新增烟花爆竹批发企业和零售网点，现有的烟花爆竹批发企业和零售网点应当逐步减少。
在禁止燃放烟花爆竹区域内，本条例施行前已经核发、尚在有效期内的《烟花爆竹经营（批发）许可证》、《烟花爆竹经营（零售）许可证》，烟花爆竹批发企业和零售经营者主动上交、提前终止经营的，由原发证的安全生产监督管理部门依法补偿并给予奖励；烟花爆竹批发企业和零售经营者未主动上交的，由原发证的安全生产监督管理部门依法撤回，给烟花爆竹批发企业和零售经营者造成财产损失的，依法给予补偿。
在禁止燃放烟花爆竹区域内，当地人民政府应当组织公安机关等部门设立烟花爆竹临时回收点，并向社会公布。鼓励持有人将尚未燃放的烟花爆竹上交到临时回收点，并给予物质奖励或者适当补偿。
对临时回收点回收的烟花爆竹，公安机关应当按照规定组织销毁、处置，其他单位和个人不得擅自处置。
-/

/- 网点、许可证及回收行政程序。全市禁新增批发企业及零售网点并逐步减少现有网点；禁放区施行前有效许可证区分自愿交回提前终止和未自愿交回，后者撤回所致财产损失应补偿；政府组织设点和公告，鼓励交回并奖励或补偿，回收物由公安机关依法组织处置。 -/
inductive PermitDisposition where
  | outsideSpecialProcedure | compensateAndReward | withdrawAndCompensate | withdraw | voluntaryEarlyTerminationNotEstablished
  deriving DecidableEq

def fireworksPermitDisposition (bannedZone issuedBeforeEffective stillValid voluntarilyReturned
    terminatedEarly propertyLoss : Bool) : PermitDisposition :=
  if bannedZone && issuedBeforeEffective && stillValid then
    if voluntarilyReturned then
      if terminatedEarly then .compensateAndReward else .voluntaryEarlyTerminationNotEstablished
    else if propertyLoss then .withdrawAndCompensate else .withdraw
  else .outsideSpecialProcedure

def fireworksOutletPlan (inCity addsWholesaleBusiness addsRetailOutlet reducesExisting : Bool) : Bool :=
  !inCity || (!addsWholesaleBusiness && !addsRetailOutlet && reducesExisting)

def fireworksRecoveryArrangement (bannedZone governmentEstablishes publiclyAnnounced
    encouragesHoldersToReturn materialReward appropriateCompensation policeOrganizesLawfully
    unauthorizedDisposal : Bool) : Bool :=
  !bannedZone || (governmentEstablishes && publiclyAnnounced && encouragesHoldersToReturn &&
    (materialReward || appropriateCompensation) && policeOrganizesLawfully && !unauthorizedDisposal)

theorem voluntaryPermitReturnRelief (propertyLoss : Bool) :
    fireworksPermitDisposition true true true true true propertyLoss = .compensateAndReward := by
  rfl

example : fireworksPermitDisposition true true true false false true = .withdrawAndCompensate := by decide
example : fireworksPermitDisposition true true false true true false = .outsideSpecialProcedure := by decide
example : fireworksOutletPlan true false false true = true := by decide
example : fireworksOutletPlan true false true true = false := by decide
example : fireworksRecoveryArrangement true true true true true false true false = true := by decide
example : fireworksRecoveryArrangement true true false true true false true false = false := by decide

/- 原文
第十二条　从事婚丧喜庆服务的单位和个人，在禁止燃放烟花爆竹区域内不得提供代为购买、燃放烟花爆竹的相关服务。
从事婚丧喜庆服务的单位和个人应当告知服务对象禁止燃放烟花爆竹的相关规定。
-/

/- 婚丧喜庆服务。相关服务提供者应告知服务对象禁放规定，禁放区内不得代购或代放。 -/
def ceremonialServicesCompliance (bannedZone informsCustomers buysOnBehalf dischargesOnBehalf : Bool) : Bool :=
  informsCustomers && (!bannedZone || (!buysOnBehalf && !dischargesOnBehalf))

theorem ceremonialServicesInBannedZone (informsCustomers buysOnBehalf dischargesOnBehalf : Bool) :
    ceremonialServicesCompliance true informsCustomers buysOnBehalf dischargesOnBehalf = true ↔
    informsCustomers = true ∧ buysOnBehalf = false ∧ dischargesOnBehalf = false := by
  cases buysOnBehalf <;> cases dischargesOnBehalf <;> simp [ceremonialServicesCompliance]

example : ceremonialServicesCompliance true true false false = true := by decide
example : ceremonialServicesCompliance true true true false = false := by decide
example : ceremonialServicesCompliance false false false false = false := by decide

/- 原文
第十四条　有关部门在日常巡查、执法检查中发现违法燃放、销售烟花爆竹的，应当及时进行劝阻，对不听劝阻的，应当依法查处或者及时告知公安机关、安全生产监督管理部门。
物业服务企业在日常巡查中发现违法燃放、销售烟花爆竹的，应当及时进行劝阻，对不听劝阻的，应当及时向公安机关、安全生产监督管理部门报告。
-/

/- 劝阻和后续报告程序。部门与物业在所述场合发现违法燃放、销售须及时劝阻，拒不听从时部门依法查处或及时告知主管机关，物业须及时报告。 -/
def fireworksEnforcementResponse (isPropertyCompany discoversViolation ignoresWarning warnedPromptly
    lawfullyInvestigates notifiedOrReportedPromptly : Bool) : Bool :=
  !discoversViolation || (warnedPromptly && (!ignoresWarning ||
    notifiedOrReportedPromptly || (!isPropertyCompany && lawfullyInvestigates)))

theorem propertyCompanyMustDisclose (warnedPromptly lawfullyInvestigates notifiedOrReportedPromptly : Bool) :
    fireworksEnforcementResponse true true true warnedPromptly lawfullyInvestigates notifiedOrReportedPromptly = true ↔
    warnedPromptly = true ∧ notifiedOrReportedPromptly = true := by
  simp [fireworksEnforcementResponse, Bool.and_eq_true]

example : fireworksEnforcementResponse false true true true true false = true := by decide
example : fireworksEnforcementResponse true true true true true false = false := by decide

/- 原文
第二十一条　公安机关、安全生产监督管理等部门及其工作人员违反本条例规定，有违法实施行政许可，未依法查处违法生产、销售、燃放烟花爆竹等玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分。
-/

/- 依法处分。相关部门及工作人员违规，发生违法许可、未依法查处等失职、滥权或徇私舞弊行为的依法处分。 -/
def fireworksDisciplineRequired (coveredActor violatesRegulation unlawfulLicense
    failureToEnforce otherNeglect abuseOfPower favoritism : Bool) : Bool :=
  coveredActor && violatesRegulation &&
    (unlawfulLicense || failureToEnforce || otherNeglect || abuseOfPower || favoritism)

theorem unlawfulPermitTriggersDiscipline (failureToEnforce otherNeglect abuseOfPower favoritism : Bool) :
    fireworksDisciplineRequired true true true failureToEnforce otherNeglect abuseOfPower favoritism = true := by
  simp [fireworksDisciplineRequired]

example : fireworksDisciplineRequired true true false true false false false = true := by decide
example : fireworksDisciplineRequired true true false false false false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市禁止燃放烟花爆竹条例».Extra4
