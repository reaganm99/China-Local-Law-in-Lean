import Std

/- 《山西省小杂粮保护促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-07-22，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
-/

namespace LocalLaw.«山西省».«本级».«山西省小杂粮保护促进条例»

/- 原文
第二十六条　县级以上人民政府商务、农业农村、粮食和储备、供销等部门和单位应当通过举办或者组织小杂粮生产经营主体参加展销会、交易会、博览会、品牌发布会、专题推介会等形式，展示推介小杂粮产品。
-/

/- 县级以上有关部门和单位的展示推介义务。可以自行举办或组织生产经营主体参加展销会、交易会等活动，展示推介产品 -/
def usesListedPromotionAction (holdsEvent arrangesProducerParticipation : Bool) : Bool :=
  holdsEvent || arrangesProducerParticipation

theorem promotionNeedsListedAction :
    usesListedPromotionAction false false = false := rfl

example : usesListedPromotionAction true false = true := rfl
example : usesListedPromotionAction false true = true := rfl
example : usesListedPromotionAction false false = false := rfl

/- 原文
第二十九条　县级以上人民政府对参加小杂粮种植保险的投保人给予财政补贴。
-/

/- 县级以上人民政府对投保人的财政补贴。本条补贴以参加小杂粮种植保险为依据 -/
def subsidyApplies (participates isMinorGrainPlantingInsurance : Bool) : Bool :=
  participates && isMinorGrainPlantingInsurance

theorem otherInsuranceDoesNotTriggerSubsidy (participates : Bool) :
    subsidyApplies participates false = false := by
  cases participates <;> rfl

example : subsidyApplies true true = true := rfl
example : subsidyApplies true false = false := rfl
example : subsidyApplies false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省小杂粮保护促进条例»
