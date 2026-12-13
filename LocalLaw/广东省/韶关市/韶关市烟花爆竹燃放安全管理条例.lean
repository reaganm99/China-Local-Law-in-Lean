import Std

/- 《韶关市烟花爆竹燃放安全管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2018-12-10
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市烟花爆竹燃放安全管理条例»

/- 原文
第二条　本市行政区域内烟花爆竹的经营、运输、燃放等活动，适用本条例。
本市行政区域内禁止生产烟花爆竹。
-/

/- 行政区域内经营、运输、燃放和生产。在本市地域内，经营、运输、燃放适用本条例，生产另受禁止。 -/
inductive Art2Activity where
  | trade | transport | discharge | manufacture

def art2Rule (inCity : Bool) (activity : Art2Activity) : Option Bool :=
  if inCity then
    match activity with
    | .manufacture => some false
    | .trade | .transport | .discharge => some true
  else none

theorem localManufactureIsProhibited :
    art2Rule true .manufacture = some false ∧
      art2Rule true .transport = some true := by decide

example : art2Rule true .trade = some true := by decide
example : art2Rule false .manufacture = none := by decide

/- 原文
第四条　市、县(市、区)人民政府应当定期组织公安、安全生产监督管理、质量监督检验、工商行政管理、邮政管理和交通运输等部门开展烟花爆竹安全监督检查，对烟花爆竹安全隐患进行排查处理，打击非法经营、储存、运输烟花爆竹的行为。烟花爆竹相关行业协会应当积极配合有关部门开展烟花爆竹安全监督检查。
-/

/- 属地政府和行业协会的行政职责。市、县级政府定期组织检查、排查处理隐患、查处列明的非法行为，相关行业协会配合检查。 -/
def art4Complies (periodicInspection addressesHazards addressesIllegalActivity associationCooperates : Bool) : Bool :=
  periodicInspection && addressesHazards && addressesIllegalActivity && associationCooperates

theorem oversightRequiresPeriodicInspection (periodicInspection addressesHazards addressesIllegalActivity associationCooperates : Bool)
    (h : art4Complies periodicInspection addressesHazards addressesIllegalActivity associationCooperates = true) : periodicInspection = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1.1

example : art4Complies true true true true = true := by decide
example : art4Complies false true true true = false := by decide

/- 原文
第六条　安全生产监督管理部门应当建立烟花爆竹经营企业档案，公安部门应当建立烟花爆竹运输企业、运输车辆档案。
-/

/- 两部门分别建档。安全生产监督管理部门建立经营企业档案，公安部门建立运输企业与运输车辆档案。 -/
def art6Complies (businessRegister carrierRegister vehicleRegister : Bool) : Bool :=
  businessRegister && carrierRegister && vehicleRegister

theorem fireworksRegistersIncludeOperators (businessRegister carrierRegister vehicleRegister : Bool)
    (h : art6Complies businessRegister carrierRegister vehicleRegister = true) : businessRegister = true := by
  simp only [art6Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art6Complies true true true = true := by decide
example : art6Complies false true true = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市烟花爆竹燃放安全管理条例»


/- 《韶关市烟花爆竹燃放安全管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2018-12-10
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市烟花爆竹燃放安全管理条例».Extra8

/- 原文
第八条　烟花爆竹经营、运输、燃放的行政许可、行政处罚等有关重要信息，纳入本市公共信用信息服务平台。
-/

/- 本市公共信用信息服务平台的收录。烟花爆竹经营、运输、燃放的行政许可、行政处罚等有关重要信息纳入平台。 -/
inductive A8Activity where
  | business | transport | fireworksDisplay | unrelated

inductive A8Information where
  | permit | penalty | other

def a8PlatformInclusion (activity : A8Activity) (kind : A8Information) (otherImportant : Bool) : Bool :=
  match activity, kind with
  | .unrelated, _ => false
  | _, .permit | _, .penalty => true
  | _, .other => otherImportant

theorem a8PermitAndPenaltyInformationIncluded :
    a8PlatformInclusion .transport .penalty false = true ∧
    a8PlatformInclusion .business .permit false = true := by decide

example : a8PlatformInclusion .fireworksDisplay .other true = true := by decide
example : a8PlatformInclusion .unrelated .penalty true = false := by decide

/- 原文
第九条　烟花爆竹经营、储存、运输企业和大型焰火燃放活动主办单位的主要负责人，对本单位的烟花爆竹安全工作负责。
烟花爆竹经营、储存、运输企业和大型焰火燃放活动主办单位应当建立健全安全责任制，制定各项安全管理制度和操作规程，并对从业人员定期进行安全教育、法制教育和岗位技术培训。
-/

/- 企业、主办单位和主要负责人的安全管理义务。经营、储存、运输企业及大型焰火活动主办单位由主要负责人对安全工作负责，单位健全责任制、管理制度和规程并定期组织所列教育培训。 -/
def a9AdministrativeCompliance
    (coveredEntity principalResponsible responsibilitySystem managementRules procedures
      recurringSafetyEducation recurringLegalEducation recurringJobTraining : Bool) : Bool :=
  !coveredEntity || (principalResponsible && responsibilitySystem && managementRules &&
    procedures && recurringSafetyEducation && recurringLegalEducation && recurringJobTraining)

theorem a9LegalEducationRequired (principalResponsible responsibilitySystem managementRules
    procedures recurringSafetyEducation recurringJobTraining : Bool) :
    a9AdministrativeCompliance true principalResponsible responsibilitySystem managementRules
      procedures recurringSafetyEducation false recurringJobTraining = false := by
  simp [a9AdministrativeCompliance]

example : a9AdministrativeCompliance true true true true true true true true = true := by decide
example : a9AdministrativeCompliance true false true true true true true true = false := by decide

/- 原文
第十四条　从事烟花爆竹批发的企业，应当具备下列条件，并向市安全生产监督管理部门提出申请，依法取得相应的经营许可证，在许可经营范围、有效期和经营场所内经营：
（一）具有企业法人资格;
（二）符合本市的批发经营布点规划;
（三）具有与其经营规模和产品相适应的仓储设施，仓库的内外部安全距离、库房布局、建筑结构、疏散通道以及消防、防爆、防雷、防静电等安全设施和电气设施等，符合《烟花爆竹工程设计安全规范》等国家标准和行业标准的规定;
（四）有保管员、仓库守护员;
（五）依法进行了安全评价；
（六）有事故应急救援预案、应急救援组织和人员，并配备必要的应急救援器材、设备。
-/

/- 烟花爆竹批发的行政许可条件及经营边界。批发企业须具备所列资格和条件，向市安全生产监督管理部门申请许可，取得许可后仅在许可范围、有效期和场所经营。仓储标准和应急配置整体视为资料事实。 -/
def a14WholesaleCompliance
    (corporateEntity placementPlan compliantStorage keepersAndGuards safetyEvaluation
      emergencyReadiness appliedToCity licensed withinScope withinPeriod withinPlace : Bool) : Bool :=
  corporateEntity && placementPlan && compliantStorage && keepersAndGuards && safetyEvaluation &&
    emergencyReadiness && appliedToCity && licensed && withinScope && withinPeriod && withinPlace

theorem a14WholesalePermitPeriodRequired
    (corporateEntity placementPlan compliantStorage keepersAndGuards safetyEvaluation
      emergencyReadiness appliedToCity licensed withinScope withinPlace : Bool) :
    a14WholesaleCompliance corporateEntity placementPlan compliantStorage keepersAndGuards
      safetyEvaluation emergencyReadiness appliedToCity licensed withinScope false withinPlace =
      false := by simp [a14WholesaleCompliance]

example : a14WholesaleCompliance true true true true true true true true true true true = true := by decide
example : a14WholesaleCompliance true true true true true true true true true true false = false := by decide

/- 原文
第十五条　烟花爆竹零售点应当符合下列条件，并向县(市)安全生产监督管理部门提出申请，依法取得相应的经营许可证，在许可经营范围、有效期和经营场所内经营：
（一）符合零售经营布点规划;
（二）符合专店或者专柜销售标准，配备消防器材，张贴明显的安全警示标志;
（三）零售场所的面积应当不小于10平方米，与周边烟花爆竹零售点直线距离不小于50米，应当与学校、幼儿园、医院、加油站、加气站等重点建筑物直线距离不小于100米。
禁止将烟花爆竹零售点与居住场所设置在同一建筑物内。
-/

/- 零售点行政许可和选址边界。零售点须符合布点和专店或专柜要求，具备消防器材及明显警示，达到列明的面积、直线距离门槛，与居住场所分开设置，并在县（市）主管部门核发的许可范围、时段和场所内经营。 -/
def a15RetailSite (areaM2 retailDistanceM keyBuildingDistanceM : Nat) (sharesResidence : Bool) : Bool :=
  decide (10 ≤ areaM2 ∧ 50 ≤ retailDistanceM ∧ 100 ≤ keyBuildingDistanceM) && !sharesResidence

def a15RetailCompliance (areaM2 retailDistanceM keyBuildingDistanceM : Nat)
    (sharesResidence placementPlan dedicatedSales extinguisher warning appliedToCountyLevel licensed
      withinScope withinPeriod withinPlace : Bool) : Bool :=
  a15RetailSite areaM2 retailDistanceM keyBuildingDistanceM sharesResidence && placementPlan &&
    dedicatedSales && extinguisher && warning && appliedToCountyLevel && licensed &&
    withinScope && withinPeriod && withinPlace

theorem a15RetailSiteThresholdEquality :
    a15RetailSite 10 50 100 false = true ∧ a15RetailSite 10 50 100 true = false := by decide

example : a15RetailCompliance 10 50 100 false true true true true true true true true true = true := by decide
example : a15RetailCompliance 9 50 100 false true true true true true true true true true = false := by decide
example : a15RetailSite 10 49 100 false = false := by decide
example : a15RetailSite 10 50 99 false = false := by decide

/- 原文
第十六条　从事烟花爆竹批发的企业，应当向生产烟花爆竹的企业采购烟花爆竹，向从事烟花爆竹零售的经营者供应烟花爆竹。从事烟花爆竹零售的经营者应当向从事烟花爆竹批发的企业采购烟花爆竹。
从事烟花爆竹批发的企业、烟花爆竹零售的经营者不得采购和销售非法生产、经营的烟花爆竹。
从事烟花爆竹批发的企业,不得向从事烟花爆竹零售的经营者供应按照国家标准规定应当由专业人员燃放的烟花爆竹。从事烟花爆竹零售的经营者，不得销售按照国家标准规定应当由专业人员燃放的烟花爆竹。
-/

/- 批发、零售之间的购销合规。批发向生产企业采购并供应零售商，零售向批发企业采购。批发、零售禁止购销非法生产或经营的产品，批发不得向零售商供应专业燃放类，零售不得销售专业燃放类。 -/
inductive A16Transaction where
  | wholesalePurchase | wholesaleSupply | retailPurchase | retailSale

def a16TransactionCompliance (transaction : A16Transaction)
    (counterpartyProducer counterpartyWholesaler counterpartyRetailer
      illegallyProduced illegallyOperated professionalOnly : Bool) : Bool :=
  !(illegallyProduced || illegallyOperated) &&
    match transaction with
    | .wholesalePurchase => counterpartyProducer
    | .wholesaleSupply => counterpartyRetailer && !professionalOnly
    | .retailPurchase => counterpartyWholesaler
    | .retailSale => !professionalOnly

theorem a16ProfessionalOnlyCannotEnterRetailSale (producer wholesaler retailer : Bool) :
    a16TransactionCompliance .wholesaleSupply producer wholesaler retailer false false true = false ∧
    a16TransactionCompliance .retailSale producer wholesaler retailer false false true = false := by
  simp [a16TransactionCompliance]

example : a16TransactionCompliance .retailPurchase false true false false false false = true := by decide
example : a16TransactionCompliance .retailPurchase true false false false false false = false := by decide
example : a16TransactionCompliance .wholesalePurchase true false false false true false = false := by decide

/- 原文
第十七条　市、县(市)公安部门应当科学、合理规划本行政区域的烟花爆竹道路运输路线，保证烟花爆竹道路运输安全。
经由道路运输烟花爆竹的，托运人应当向运达地市和县(市)公安部门提出申请，依法取得烟花爆竹道路运输许可证，并提交下列有关材料：
（一）承运人从事危险货物运输的资质证明;
（二）驾驶员、押运员从事危险货物运输的资格证明;
（三）危险货物运输车辆的道路运输证明;
（四）托运人从事烟花爆竹生产、经营的资质证明;
（五）烟花爆竹的购销合同及运输烟花爆竹的种类、规格、数量;
（六）烟花爆竹的产品质量和包装合格证明;
（七）运输车辆牌号、运输时间、起始地点、行驶路线、经停地点。
-/

/- 烟花爆竹道路运输的行政手续。市、县（市）公安部门承担本区域道路运输路线规划职责。托运人向运达地市和县（市）公安部门申请取得道路运输许可，并提交七项列明材料。仅将材料作为已提交的事实。 -/
def a17RoutePlanningCompliance (scientificPlan reasonablePlan transportSafety : Bool) : Bool :=
  scientificPlan && reasonablePlan && transportSafety

def a17RoadTransportCompliance
    (appliedToDestinationCity appliedToDestinationCountyLevel licensed carrier driverAndEscort
      vehicle consignor contractAndGoods qualityAndPackaging transportDetails : Bool) : Bool :=
  appliedToDestinationCity && appliedToDestinationCountyLevel && licensed && carrier &&
    driverAndEscort && vehicle && consignor && contractAndGoods && qualityAndPackaging && transportDetails

theorem a17QualityAndPackagingEvidenceRequired
    (appliedToDestinationCity appliedToDestinationCountyLevel licensed carrier driverAndEscort
      vehicle consignor contractAndGoods transportDetails : Bool) :
    a17RoadTransportCompliance appliedToDestinationCity appliedToDestinationCountyLevel licensed
      carrier driverAndEscort vehicle consignor contractAndGoods false transportDetails = false := by
  simp [a17RoadTransportCompliance]

example : a17RoadTransportCompliance true true true true true true true true true true = true := by decide
example : a17RoadTransportCompliance true false true true true true true true true true = false := by decide
example : a17RoutePlanningCompliance true true true = true := by decide
example : a17RoutePlanningCompliance true false true = false := by decide

/- 原文
第十八条　禁止在下列地点燃放烟花爆竹：
（一）国家机关办公场所、军事管理区周边和《烟花爆竹安全管理条例》等法律法规规定的禁止燃放地点；
（二）韶关学院校区、韶关市技师学院校区、韶钢生产生活区、韶关冶炼厂生产生活区;
（三）市、县（市）人民政府规定的禁止燃放烟花爆竹的其他地点。
市、县(市)人民政府在划定和调整禁止燃放烟花爆竹地点时，应当科学论证，广泛征求群众意见，依照法定程序确定并向社会公布。
-/

/- 明文禁止的地点及政府划定程序。在明文列举地点、其他法律法规禁止地点和地方政府规定的其他地点禁止燃放。只按类别或命名区域判断，政府划定和调整须论证、征求意见、依法确定并公布。 -/
inductive A18Place where
  | agencyOffice | militaryAdministrationVicinity | otherwiseProhibitedByLaw
  | shaoguanUniversity | shaoguanTechnicianCollege | shaogangProductionLivingArea
  | smelterProductionLivingArea | locallyDesignated | outsideListedClasses

def a18PlaceProhibited : A18Place → Bool
  | .outsideListedClasses => false
  | _ => true

def a18DesignationProcedure (scientificReview publicConsultation lawfulDetermination announced : Bool) : Bool :=
  scientificReview && publicConsultation && lawfulDetermination && announced

theorem a18PublicAnnouncementRequired (scientificReview publicConsultation lawfulDetermination : Bool) :
    a18DesignationProcedure scientificReview publicConsultation lawfulDetermination false = false := by
  simp [a18DesignationProcedure]

example : a18PlaceProhibited .shaoguanUniversity = true := by decide
example : a18PlaceProhibited .outsideListedClasses = false := by decide
example : a18DesignationProcedure true true true true = true := by decide
example : a18DesignationProcedure true false true true = false := by decide

/- 原文
第十九条　下列区域除市人民政府划定的限制燃放点外禁止燃放烟花爆竹：
（一）浈江区：由北江河道经武江河道、S246省道、S248省道、X797县道、韶关北环高速、323国道、Y178乡道、五矿路、花寨路、X849县道、莲花大道、312县道、南韶高速至S248省道所围成的区域，其中福帝园除外；
（二）武江区：由十里亭大桥经武江河道、北江河道、京港澳高速、沐溪大道、沐溪一路、新323国道、武广高速至X313县道所围成的区域，莞韶园武江片区；
（三）曲江区：由六祖大道经六祖桥、狮岩三路、狮岩二路、狮岩一路、明珠桥、沿堤二路、沿堤一路、马坝大道南、站前西路、站前路、马坝大道中至马坝大道北所围成的区域。
市人民政府在确定烟花爆竹限制燃放点、燃放时间和种类时，应当科学论证，广泛征求周边群众的意见，并向社会公布。
-/

/- 条文规定区域及对限制燃放点的划定程序。按条文边界将地点归为浈江、武江或曲江所列区域，排除福帝园。市政府划定的限制燃放点在本条区域禁止之外。确定限制点、时间及种类须论证、征求周边群众意见并公布。 -/
def a19ZoneProhibition
    (zhenjiangPerimeter fudiGarden wujiangPerimeter wujiangIndustrialPark qujiangPerimeter
      cityRestrictedPoint : Bool) : Bool :=
  ((zhenjiangPerimeter && !fudiGarden) || wujiangPerimeter || wujiangIndustrialPark ||
    qujiangPerimeter) && !cityRestrictedPoint

def a19CityDeterminationProcedure (scientificReview nearbyPublicConsultation announced : Bool) : Bool :=
  scientificReview && nearbyPublicConsultation && announced

theorem a19RestrictedPointAndFudiGardenExceptions (a b c d e : Bool) :
    a19ZoneProhibition a b c d e true = false ∧
    a19ZoneProhibition true true false false false false = false := by
  simp [a19ZoneProhibition]

example : a19ZoneProhibition false false false true false false = true := by decide
example : a19ZoneProhibition true true false false false false = false := by decide
example : a19CityDeterminationProcedure true true true = true := by decide
example : a19CityDeterminationProcedure true false true = false := by decide

/- 原文
第二十五条　违反第十七条第二款规定，未经许可经由道路运输烟花爆竹的，由公安部门责令停止非法运输活动，没收非法运输的物品及违法所得，并按照下列规定处以罚款：
（一）按照烟花爆竹市场价值计算不满一万元的，处一万元罚款;
（二）按照烟花爆竹市场价值计算每增加一万元以下，处增加一万元罚款，最高处以五万元罚款。
-/

/- 未经许可道路运输的执法主体、措施及罚款基档和上限。公安部门责令停止并没收非法运输物品和违法所得，依货值规则处罚。货值不足一万元的罚款为一万元，增档时每档再加一万元，罚款上限五万元。增档数按法规认定后输入。 -/
def a25Fine (belowBaseValue : Bool) (additionalBands : Nat) : Nat :=
  if belowBaseValue then 10000 else min 50000 ((1 + additionalBands) * 10000)

def a25PoliceResponse (roadTransport permit policeStopped confiscatedItems confiscatedProceeds imposedFine : Bool) : Bool :=
  !(roadTransport && !permit) ||
    (policeStopped && confiscatedItems && confiscatedProceeds && imposedFine)

theorem a25FineBaseAndCap (additionalBands : Nat) :
    a25Fine true additionalBands = 10000 ∧ a25Fine false additionalBands ≤ 50000 := by
  constructor
  · rfl
  · exact Nat.min_le_left _ _

example : a25PoliceResponse true false true true true true = true := by decide
example : a25PoliceResponse true false true true false true = false := by decide
example : a25Fine false 2 = 30000 := by decide
example : a25Fine false 8 = 50000 := by decide

end LocalLaw.«广东省».«韶关市».«韶关市烟花爆竹燃放安全管理条例».Extra8
