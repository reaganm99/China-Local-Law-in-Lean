import Std

/- 《梅州市农村生活垃圾管理条例》
梅州市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市农村生活垃圾管理条例»

/- 原文
第三条　农村生活垃圾的管理遵循政府推动、公众参与、分类管理、综合利用、属地管理、社会监督的原则。
-/

/- 管理原则。农村生活垃圾管理遵循政府推动和公众参与等原则。 -/
def includesGovernmentAndPublicPrinciples (governmentPromotion publicParticipation : Bool) : Bool :=
  governmentPromotion && publicParticipation

theorem includesGovernmentAndPublicPrinciples_when_both_principles_present :
    includesGovernmentAndPublicPrinciples true true = true := by decide

example : includesGovernmentAndPublicPrinciples true true = true := by decide
example : includesGovernmentAndPublicPrinciples false true = false := by decide

/- 原文
第九条　镇人民政府、街道办事处以及村民委员会可以通过树立先进典型、积分兑换等方式，采取配送家用分类袋、上门指导，建立积分兑换超市和村民委员会有害垃圾、再生资源便民回收中心等做法，鼓励单位和个人积极开展农村生活垃圾管理工作。
-/

/- 积分兑换措施。镇人民政府、街道办事处及村民委员会可以通过积分兑换鼓励农村生活垃圾管理。 -/
def mayUsePointsIncentive (listedAuthority encouragesRuralWasteManagement : Bool) : Bool :=
  listedAuthority && encouragesRuralWasteManagement

theorem mayUsePointsIncentive_when_listed_body_encourages_management :
    mayUsePointsIncentive true true = true := by decide

example : mayUsePointsIncentive true true = true := by decide
example : mayUsePointsIncentive false true = false := by decide

/- 原文
第十一条　农村生活垃圾应当进行分类，生活垃圾收集点、收集容器应当按照垃圾分类的要求，标明易识标记。
农村生活垃圾分为以下四类：
（一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
（三）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品及电池等；
（四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
市人民政府应当根据本地区实际情况以及生活垃圾的特性、处理方式，按照有利于减量化、资源化和便于识别、便于分类投放的原则，组织制定农村生活垃圾分类指导目录，并向社会公布。
-/

/- 投放设施分类标识。农村生活垃圾收集点和收集容器均应按分类要求标明易识标记。 -/
def hasRequiredClassificationLabels (collectionPointsLabeled collectionContainersLabeled : Bool) : Bool :=
  collectionPointsLabeled && collectionContainersLabeled

theorem hasRequiredClassificationLabels_when_both_facilities_labeled :
    hasRequiredClassificationLabels true true = true := by decide

example : hasRequiredClassificationLabels true true = true := by decide
example : hasRequiredClassificationLabels true false = false := by decide

/- 原文
第十九条　农村生活垃圾分类后按照以下方式处理：
（一）可回收物由资源化利用企业或者回收经营者进行回收利用；
（二）厨余垃圾采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理，鼓励纳入农业有机废弃物资源化利用体系或者村民自行堆肥；
（三）有害垃圾应当集中收集、存放至有害垃圾贮存点，有害垃圾中属于危险废物的应当交由具有相应处理资质的单位按照国家危险废物管理等有关规定进行资源化利用或者无害化处理；
（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
-/

/- 家庭有害垃圾中危险废物的资质要求。有害垃圾中属于危险废物的应交有相应处理资质的单位依法处理。 -/
def meetsHazardousWasteHandoff (givenToQualifiedEntity handledUnderApplicableRules : Bool) : Bool :=
  givenToQualifiedEntity && handledUnderApplicableRules

theorem meetsHazardousWasteHandoff_when_qualified_and_compliant :
    meetsHazardousWasteHandoff true true = true := by decide

example : meetsHazardousWasteHandoff true true = true := by decide
example : meetsHazardousWasteHandoff false true = false := by decide

/- 原文
第三十九条　本条例所称农村生活垃圾，是指农村日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为农村生活垃圾的固体废物。
-/

/- 农村生活垃圾定义。农村日常生活中、为该生活提供服务的活动中产生的固体废物，或依法视为农村生活垃圾的固体废物，属于定义范围。 -/
def isRuralDomesticWaste (solid fromDailyLife fromDailyLifeService deemedByLaw : Bool) : Bool :=
  solid && (fromDailyLife || fromDailyLifeService || deemedByLaw)

theorem rural_service_solid_waste_in_scope :
    isRuralDomesticWaste true false true false = true := by decide

example : isRuralDomesticWaste true false false true = true := by decide
example : isRuralDomesticWaste true false false false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市农村生活垃圾管理条例»
