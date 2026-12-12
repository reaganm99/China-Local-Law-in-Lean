import Std

/- 《常州市儿童友好城市建设条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-06-07，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
-/

namespace LocalLaw.«江苏省».«常州市».«常州市儿童友好城市建设条例»

/- 原文
第十三条　编制儿童友好城市建设规划，制定儿童友好建设标准、导则，应当坚持城乡统筹，并广泛听取有关单位、专家、儿童以及其他公众的意见。
-/

/- 规划、标准和导则制定中的意见征集。制定时广泛听取有关单位、专家、儿童和其他公众意见，并坚持城乡统筹 -/
def satisfiesPlanningProcess (urbanRuralCoordination relevantUnits experts
    children otherPublic : Bool) : Bool :=
  urbanRuralCoordination && relevantUnits && experts && children && otherPublic

theorem children_must_be_consulted
    (urbanRuralCoordination relevantUnits experts otherPublic : Bool) :
    satisfiesPlanningProcess urbanRuralCoordination relevantUnits experts
      false otherPublic = false := by
  simp [satisfiesPlanningProcess]

example : satisfiesPlanningProcess true true true true true = true := by decide
example : satisfiesPlanningProcess true true true false true = false := by decide

/- 原文
第二十三条　任何单位和个人不得侵占儿童公共服务设施建设用地或者擅自改变其用途；不得损坏、擅自拆除儿童公共服务设施、标识标牌和安全防护设施，或者改变其功能、用途；不得将儿童公共服务设施用于与儿童公共服务无关的商业经营活动。
-/

/- 儿童公共服务设施的商业用途限制。禁止利用儿童公共服务设施进行与儿童公共服务无关的商业经营 -/
def violatesCommercialUseBan (childPublicServiceFacility commercialUse
    relatedToChildPublicService : Bool) : Bool :=
  childPublicServiceFacility && commercialUse && !relatedToChildPublicService

theorem unrelated_commerce_requires_facility :
    violatesCommercialUseBan false true false = false := by decide

example : violatesCommercialUseBan true true false = true := by decide
example : violatesCommercialUseBan true true true = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市儿童友好城市建设条例»
