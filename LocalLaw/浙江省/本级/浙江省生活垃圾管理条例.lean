import Std

/- 《浙江省生活垃圾管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
-/

namespace LocalLaw.«浙江省».«本级».«浙江省生活垃圾管理条例»

/- 原文
第二十七条　产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当按照规定将生活垃圾分类投放到对应的收集容器，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。
-/

/- 生活垃圾产生主体的分类投放。产生者应按规定分类投放至对应容器，并不得随意倾倒、堆放、丢弃、抛撒、遗撒或焚烧。 -/
def generatorDisposalCompliant
    (sortedAsRequired matchingContainer arbitraryDumping arbitraryPiling arbitraryDiscard
      arbitraryScattering arbitrarySpillage arbitraryBurning : Bool) : Bool :=
  sortedAsRequired && matchingContainer &&
    !(arbitraryDumping || arbitraryPiling || arbitraryDiscard ||
      arbitraryScattering || arbitrarySpillage || arbitraryBurning)

theorem sortedWasteRequiresMatchingContainer
    (dumping piling discard scattering spillage burning : Bool) :
    generatorDisposalCompliant true false dumping piling discard scattering spillage burning =
      false := rfl

example : generatorDisposalCompliant true true false false false false false false = true := rfl
example : generatorDisposalCompliant true true false false false false true false = false := rfl

/- 原文
第三十五条　生活垃圾按照下列规定分类处理：
（一）可回收物采用资源化回收、利用方式处理；
（二）易腐垃圾采用堆肥、厌氧产沼、生化处理等方式进行资源化利用或者无害化处理；
（三）有害垃圾按照国家和省有关规定进行无害化处理；其中属于危险废物的，按照危险废物处理；
（四）其他垃圾采用焚烧发电等方式进行资源化利用和无害化处理。
生活垃圾中的废弃电器电子产品按照有关法律、法规规定进行处理。
除应急处置外，不得以填埋方式处理生活垃圾。
-/

/- 分类处理、废弃电器电子产品及填埋例外。按垃圾类别适用相应处理要求，有害垃圾中的危险废物按危险废物处理，废弃电器电子产品按有关法律法规处理，填埋仅限应急处置。 -/
inductive WasteTreatment
  | recyclable (resourceRecoveryAndUse : Bool)
  | kitchen (resourceUse harmlessTreatment : Bool)
  | harmful (hazardousWaste harmlessUnderNationalAndProvincialRules hazardousWasteTreatment : Bool)
  | other (resourceUse harmlessTreatment : Bool)

def classifiedTreatmentCompliant : WasteTreatment → Bool
  | .recyclable recoveryAndUse => recoveryAndUse
  | .kitchen resourceUse harmless => resourceUse || harmless
  | .harmful hazardous harmlessAsRequired hazardousTreatment =>
      if hazardous then hazardousTreatment else harmlessAsRequired
  | .other resourceUse harmless => resourceUse && harmless

def wasteTreatmentCompliant (treatment : WasteTreatment)
    (containsDiscardedElectricalOrElectronicProducts productTreatmentComplies landfill emergency : Bool)
    : Bool :=
  (!landfill || emergency) && classifiedTreatmentCompliant treatment &&
    (!containsDiscardedElectricalOrElectronicProducts || productTreatmentComplies)

theorem nonEmergencyLandfillIsProhibited
    (treatment : WasteTreatment) (containsProducts productTreatmentComplies : Bool) :
    wasteTreatmentCompliant treatment containsProducts productTreatmentComplies true false =
      false := rfl

example : wasteTreatmentCompliant (.kitchen false true) false false true true = true := rfl
example : wasteTreatmentCompliant (.harmful true true false) false false false false = false := rfl
example : wasteTreatmentCompliant (.recyclable true) true false false false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省生活垃圾管理条例»
