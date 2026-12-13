import Std

/- 《中山市工业固体废物污染环境防治条例》
中山市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
-/

namespace LocalLaw.«广东省».«中山市».«中山市工业固体废物污染环境防治条例»

/- 原文
第二条　本条例适用于本市行政区域内工业固体废物污染的防治及其监督管理。
工业固体废物污染海洋的防治和放射性工业固体废物污染的防治不适用本条例。
法律、法规对工业固体废物管理另有规定的，从其规定。
-/

/- 本市行政区域内污染防治与监督管理的适用范围。以已属工业固体废物的事项为前提，海洋污染、放射性污染和法律法规另有规定的对应管理事项排除在本模型的本条例通常适用路径之外。 -/
def ordinaryWasteScope (inCity marine radioactive separateRule : Bool) : Bool :=
  inCity && !marine && !radioactive && !separateRule

theorem marinePollutionOutsideOrdinaryScope (inCity radioactive separateRule : Bool) :
    ordinaryWasteScope inCity true radioactive separateRule = false := by
  cases inCity <;> cases radioactive <;> cases separateRule <;> decide

example : ordinaryWasteScope true false false false = true := by decide
example : ordinaryWasteScope true false false true = false := by decide

/- 原文
第十三条　运输工业固体废物，应当采取防扬散、防流失、防渗漏等措施防止污染环境。
运输工业危险废物的单位，除按照法律法规规定报送相关信息外，应当将运输轨迹实时数据传输至市固体废物信息管理平台。
运输一般工业污泥的单位或者其他经营者，应当安装车辆卫星定位设备，并将运输轨迹实时数据传输至市固体废物信息管理平台。
-/

/- 运输信息报送。工业危险废物运输单位和一般工业污泥运输经营者均应上传实时运输轨迹。模型单独记录轨迹传输这一要求。 -/
def requiresTrajectoryTransmission (hazardousWasteCarrier ordinarySludgeCarrier : Bool) :
    Bool :=
  hazardousWasteCarrier || ordinarySludgeCarrier

theorem eitherTransportCategoryRequiresTransmission (hazard sludge : Bool)
    (category : hazard = true ∨ sludge = true) :
    requiresTrajectoryTransmission hazard sludge = true := by
  cases category with
  | inl h => subst hazard; cases sludge <;> decide
  | inr h => subst sludge; cases hazard <;> decide

example : requiresTrajectoryTransmission false true = true := by decide
example : requiresTrajectoryTransmission false false = false := by decide

/- 原文
第十六条　小微企业、工业集聚区、环保共性产业园工业危险废物集中收集点的经营单位，应当申请取得危险废物经营许可证，按照危险废物经营许可证规定开展收集、贮存等经营活动，并对经营活动全过程采取相应的污染防治措施。
-/

/- 集中收集点经营单位的许可要求。在已确认属于条文所列集中收集点经营单位时，将申请取得危险废物经营许可证作为许可环节的要求。 -/
def centralizedOperatorPermitCheck (listedOperator permitObtained : Bool) : Bool :=
  !listedOperator || permitObtained

theorem unlicensedListedOperatorFailsPermitCheck :
    centralizedOperatorPermitCheck true false = false := by decide

example : centralizedOperatorPermitCheck true true = true := by decide
example : centralizedOperatorPermitCheck true false ≠ true := by decide

/- 原文
第三十二条　本条例下列用语的含义：
（一）工业固体废物，是指在工业生产活动中产生的固体废物；
（二）工业危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的工业固体废物；
（三）一般工业固体废物，是指不属于工业危险废物的工业固体废物；
（四）一般工业污泥，指污水处理设施处理工业废水过程中产生的不属于危险废物的半固态或固态物质；
（五）环保共性产业园，是指将同一产业或同一地区企业生产加工或设计等的某一个或某几个特定产污环节聚集，或提供集中式环境污染治理设施配套服务，实现集中生产、集中设计、集中治污、集中供热等，同时配套产业链上下游企业，形成产业聚集发展的产业生态圈；
（六）重点场所，是指重点单位的工业危险废物或者一般工业污泥贮存仓库、产生工业固体废物的重点环节设施处，以及收集、贮存、利用、处置工业固体废物单位的工业固体废物贮存仓库、产生和利用处置工业固体废物的重点环节设施、地磅处、出入厂处。
-/

/- 第（一）（二）（三）项分类定义。考虑工业生产产生的固体废物，依据危险废物名录或国家规定的鉴别结果区分工业危险废物与一般工业固体废物。 -/
def ordinaryIndustrialWaste (industrialSolid listed identifiedHazardous : Bool) : Bool :=
  industrialSolid && !(listed || identifiedHazardous)

theorem listedIndustrialWasteIsNotOrdinary (identifiedHazardous : Bool) :
    ordinaryIndustrialWaste true true identifiedHazardous = false := by cases identifiedHazardous <;> decide

example : ordinaryIndustrialWaste true false false = true := by decide
example : ordinaryIndustrialWaste true false true = false := by decide

end LocalLaw.«广东省».«中山市».«中山市工业固体废物污染环境防治条例»
