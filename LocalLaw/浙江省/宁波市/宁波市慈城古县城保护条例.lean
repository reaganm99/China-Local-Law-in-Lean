import Std

/- 《宁波市慈城古县城保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市慈城古县城保护条例»

/- 原文
第十一条　在核心保护区内不得进行与古县城保护无关的新建、改建、扩建活动；但是，新建、改建、扩建必要的基础设施和公共服务设施除外。
在风貌协调区内新建、改建、扩建建（构）筑物，其高度、体量、外观形象及色彩应当与古县城风貌相协调。现有与古县城风貌不相协调的建（构）筑物应当予以逐步改造或者拆除。
在建设控制区内的各项建设，应当与古县城风貌相协调。
-/

/- 核心保护区内新建、改建与扩建活动。与古县城保护无关的活动原则上禁止，必要基础设施和公共服务设施属于例外 -/
def coreConstructionProhibited (inCore coveredActivity relatedToProtection
    necessaryInfrastructure necessaryPublicServiceFacility : Bool) : Bool :=
  inCore && coveredActivity && !relatedToProtection &&
    !(necessaryInfrastructure || necessaryPublicServiceFacility)

theorem necessaryFacilityException (inCore coveredActivity relatedToProtection
    necessaryInfrastructure necessaryPublicServiceFacility : Bool)
    (h : (necessaryInfrastructure || necessaryPublicServiceFacility) = true) :
    coreConstructionProhibited inCore coveredActivity relatedToProtection
      necessaryInfrastructure necessaryPublicServiceFacility = false := by
  simp [coreConstructionProhibited, h]

example : coreConstructionProhibited true true false false false = true := rfl
example : coreConstructionProhibited true true false false true = false := rfl

/- 原文
第三十一条　 利用慈城古县城开展大型群众性活动、影视拍摄活动应当依法报有关部门批准，有关部门在批准前应当征求慈城古县城保护管理机构的意见。
-/

/- 利用古县城开展大型群众性活动和影视拍摄。符合活动条件时须依法报有关部门批准，批准前须征求保护管理机构意见 -/
def heritageEventRequirements (usesAncientCounty largePublicEvent filming : Bool) :
    Bool × Bool :=
  let covered := usesAncientCounty && (largePublicEvent || filming)
  (covered, covered)

theorem coveredActivityRequiresBothSteps (largePublicEvent filming : Bool)
    (h : (largePublicEvent || filming) = true) :
    heritageEventRequirements true largePublicEvent filming = (true, true) := by
  simp [heritageEventRequirements, h]

example : heritageEventRequirements true false true = (true, true) := rfl
example : heritageEventRequirements false true true = (false, false) := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市慈城古县城保护条例»
