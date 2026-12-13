import Std

/- 《山西省消费者权益保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
-/

namespace LocalLaw.«山西省».«本级».«山西省消费者权益保护条例»

/- 原文
第三十三条　县级以上人民政府有关部门应当与消费者协会和其他消费者组织加强沟通，对反映的消费者合法权益受到损害的问题，应当及时处理并反馈处理结果。
-/

/- 消费者权益问题处理和反馈。县级以上人民政府有关部门应及时处理消费者协会或其他消费者组织反映的消费者合法权益受损问题，并反馈处理结果 -/
def completesResponse (countyOrAbove relevantDepartment fromConsumerOrganization
    rightsHarmed timelyHandling resultReturned : Bool) : Bool :=
  !(countyOrAbove && relevantDepartment && fromConsumerOrganization && rightsHarmed) ||
    (timelyHandling && resultReturned)

theorem timelyHandlingAloneInsufficient :
    completesResponse true true true true true false = false := by decide

example : completesResponse true true true true true true = true := by decide
example : completesResponse true true true true false true = false := by decide

/- 原文
第三十四条　对侵害众多消费者合法权益的行为，省消费者协会可以依法向人民法院提起诉讼，设区的市、县（市、区）消费者协会和其他消费者组织可以向省消费者协会提出提起诉讼的建议。
-/

/- 提起诉讼与提出建议。侵害众多消费者合法权益时，省消费者协会可以依法起诉，设区的市、县级消费者协会及其他消费者组织可向省消费者协会提出起诉建议 -/
inductive ConsumerBody where
  | provincialAssociation | districtCityAssociation | countyAssociation | otherOrganization

def mayFile (body : ConsumerBody) (manyConsumersHarmed : Bool) : Bool :=
  match body with
  | .provincialAssociation => manyConsumersHarmed
  | _ => false

def mayRecommend (body : ConsumerBody) (manyConsumersHarmed : Bool) : Bool :=
  match body with
  | .provincialAssociation => false
  | _ => manyConsumersHarmed

theorem cityAssociationMayRecommend :
    mayRecommend .districtCityAssociation true = true ∧
      mayFile .districtCityAssociation true = false := by decide

example : mayFile .provincialAssociation true = true := by decide
example : mayRecommend .countyAssociation false = false := by decide

end LocalLaw.«山西省».«本级».«山西省消费者权益保护条例»
