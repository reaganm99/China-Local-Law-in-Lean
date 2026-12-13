import Std

/- 《湘潭市烟花爆竹管理若干规定》
湘潭市人民代表大会常务委员会 · 索引公布日 2026-08-28，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市烟花爆竹管理若干规定»

/- 原文
第一条　市、县（市、区）人民政府统一领导本行政区域内的烟花爆竹管理工作，建立健全协调、考核、经费保障机制，及时解决烟花爆竹管理中的重大事项。
乡镇人民政府、街道办事处应当履行下列烟花爆竹管理职责：
（一）将烟花爆竹管理纳入基层社会治理网格化工作；
（二）组织开展烟花爆竹安全和生态环境保护宣传教育工作；
（三）组织对辖区内烟花爆竹生产、经营、储存、运输、燃放等行为开展日常巡查；
（四）建立线索报告和快速响应机制，对群众举报或巡查发现的烟花爆竹违法行为，应当及时向负有监督管理职责的部门报告，并在二十四小时内移交经初步核查的线索。
-/

/- 基层线索移交时限。乡镇政府、街道办事处对举报或巡查发现的违法行为，须在二十四小时内移交经初步核查的线索。 -/
def timelyVerifiedTransfer (verified : Bool) (hoursElapsed : Nat) : Bool :=
  verified && decide (hoursElapsed ≤ 24)

theorem transferAtDeadline : timelyVerifiedTransfer true 24 = true := by decide

example : timelyVerifiedTransfer true 25 = false := by decide
example : timelyVerifiedTransfer false 12 = false := by decide
example : timelyVerifiedTransfer true 12 = true := by decide

/- 原文
第二条　市、县（市、区）人民政府工作部门除履行法律法规规定的职责外，还按照下列规定，对烟花爆竹实行全链条管理：
（一）应急管理部门负责烟花爆竹的生产、经营、储存等环节的安全生产监督管理；
（二）公安部门负责烟花爆竹的公共安全管理工作，包括道路运输许可、大型焰火燃放的许可、组织销毁等工作；
（三）交通运输主管部门负责烟花爆竹承运道路运输企业、载货汽车及驾驶员、装卸管理人员、押运人员的资质管理；
（四）市场监督管理部门负责烟花爆竹产品质量的监督管理；
（五）生态环境主管部门负责烟花爆竹燃放对环境影响的监测评估，并根据监测评估结果，提请本级人民政府划定和调整禁限燃区域；
（六）城市管理部门负责依法查处烟花爆竹燃放后影响市容和环境卫生的行为，并对流动摊贩非法销售烟花爆竹的行为进行劝导、处置或者线索移交；
（七）其他相关部门依照法律法规和本级人民政府确定的职责负责有关烟花爆竹管理工作。
-/

/- 市场监督管理职责。市场监督管理部门负责烟花爆竹产品质量监督管理。 -/
inductive Department
  | market | ecology | transport
  deriving DecidableEq

inductive Function
  | quality | environmentalAssessment
  deriving DecidableEq

def assignedByQualityClause (department : Department) (duty : Function) : Bool :=
  decide (department = .market ∧ duty = .quality)

theorem marketOverseesQuality : assignedByQualityClause .market .quality = true := by decide

example : assignedByQualityClause .ecology .quality = false := by decide
example : assignedByQualityClause .market .environmentalAssessment = false := by decide

/- 原文
第三条　村（居）民委员会、物业服务企业应当协助乡镇人民政府、街道办事处及相关部门做好下列工作：
（一）开展烟花爆竹的安全、生态环境知识宣传；
（二）对所在区域生产、经营、储存烟花爆竹等行为进行日常巡查；
（三）对巡查发现或者群众反映的烟花爆竹违法行为，应当及时劝阻；对劝阻无效或者无法劝阻的，立即向所在地乡镇人民政府、街道办事处或者负有监督管理职责的部门报告。
鼓励村（居）民委员会通过村规民约、居民公约等方式引导村（居）民做好烟花爆竹安全管理相关工作。
-/

/- 劝阻无效或无法劝阻时的报告。对发现或群众反映的违法行为，劝阻无效或者无法劝阻时应立即报告。 -/
def requiresImmediateReport (knownViolation failedDissuasion impossibleDissuasion : Bool) : Bool :=
  knownViolation && (failedDissuasion || impossibleDissuasion)

theorem unableToDissuadeRequiresReport :
    requiresImmediateReport true false true = true := by decide

example : requiresImmediateReport true true false = true := by decide
example : requiresImmediateReport true false false = false := by decide

/- 原文
第四条　鼓励和支持高校、科研院所研发绿色环保型烟花爆竹新产品。
倡导市民在传统节日、婚丧嫁娶、开业庆典等活动使用电子鞭炮、礼花筒等环保绿色产品。
-/

/- 市民使用绿色替代品的倡导。在传统节日等活动中倡导市民使用电子鞭炮等绿色产品。 -/
inductive Occasion
  | traditionalFestival | weddingOrFuneral | openingCeremony | other

def greenAlternativeEncouragedAtListedOccasion (occasion : Occasion) (greenProduct : Bool) : Bool :=
  match occasion with
  | .traditionalFestival | .weddingOrFuneral | .openingCeremony => greenProduct
  | .other => false

theorem holidayAlternativeEncouraged :
    greenAlternativeEncouragedAtListedOccasion .traditionalFestival true = true := by decide

example : greenAlternativeEncouragedAtListedOccasion .openingCeremony true = true := by decide
example : greenAlternativeEncouragedAtListedOccasion .traditionalFestival false = false := by decide

/- 原文
第五条　市、县（市、区）人民政府应当建立跨区域烟花爆竹联合监管机制，协同开展以下工作：
（一）明确跨区域监管的牵头单位、协作义务与信息通报标准；
（二）共享非法生产、经营、运输、储存烟花爆竹的线索与证据信息；
（三）查处跨行政区域的烟花爆竹非法行为；
（四）针对突出问题，必要时联合组织专项整治行动。
市、县（市、区）应急管理部门应当协同公安、交通运输、市场监管、城市管理、消防救援等部门和机构建立联合执法机制，开展常态化执法检查，依法查处非法生产、经营、运输、储存、燃放烟花爆竹行为。
乡镇人民政府、街道办事处依法接受应急管理等部门的委托，对烟花爆竹违法行为实施行政处罚。
-/

/- 基层受托处罚。乡镇政府、街道办事处依法接受委托实施行政处罚。 -/
inductive LocalBody
  | townshipGovernment | subdistrictOffice | residentsCommittee

def eligibleUnderDelegationClause (body : LocalBody) (lawfulDelegation : Bool) : Bool :=
  match body with
  | .townshipGovernment | .subdistrictOffice => lawfulDelegation
  | .residentsCommittee => false

theorem entrustedOfficeEligible : eligibleUnderDelegationClause .subdistrictOffice true = true := by decide

example : eligibleUnderDelegationClause .townshipGovernment false = false := by decide
example : eligibleUnderDelegationClause .residentsCommittee true = false := by decide

/- 原文
第十二条　市、县（市）人民政府划定的禁燃区，全年禁止燃放烟花爆竹，但经市、县（市）人民政府批准的大型焰火燃放活动除外。
禁燃区外的区域，县（市、区）人民政府可以根据公共安全、环境保护需要和群众需求，划定限燃区，明确限燃时段和要求，并提前向社会公布。
市、县（市、区）人民政府可以根据重污染天气预警等级，在本行政区域内采取禁止燃放烟花爆竹的临时性管理措施，并及时向社会公布。
-/

/- 限燃区提前公布。禁燃区外划定的限燃区须明确限燃时段和要求，并提前向社会公布。 -/
def satisfiesRestrictionNotice (periodSpecified requirementsSpecified announcedInAdvance : Bool) : Bool :=
  periodSpecified && requirementsSpecified && announcedInAdvance

theorem requirementsCannotBeOmitted :
    satisfiesRestrictionNotice true false true = false := by decide

example : satisfiesRestrictionNotice true true true = true := by decide
example : satisfiesRestrictionNotice true true false = false := by decide

/- 原文
第十三条　燃放烟花爆竹的单位和个人，应当从具有烟花爆竹经营（零售）许可证的经营者购买合格产品，并遵守安全燃放规定：
（一）不得在建筑物内部、公共楼道、阳台、窗台等区域燃放或者向外抛掷；
（二）不得向行人、动物、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井盖、地下管网、易燃易爆物品等投射、抛掷；
（三）不得妨碍行人、车辆正常、安全通行；
（四）不得在电力设施保护范围或者保护区内燃放；
（五）不得采用其他危害公共安全以及人身、财产安全的方式。
-/

/- 采购的许可和质量要求。购买者应从持零售许可证的经营者购买合格产品。 -/
def meetsPurchaseRequirements (licensedRetailer qualifiedProduct : Bool) : Bool :=
  licensedRetailer && qualifiedProduct

theorem unlicensedSellerFails : meetsPurchaseRequirements false true = false := by decide

example : meetsPurchaseRequirements true true = true := by decide
example : meetsPurchaseRequirements true false = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市烟花爆竹管理若干规定»
