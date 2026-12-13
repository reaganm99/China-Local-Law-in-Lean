import Std

/- 《聊城市古树名木保护条例》
聊城市人民代表大会常务委员会 · 索引公布日 2024-11-25，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市古树名木保护条例»

/- 原文
第三条　古树名木以及古树后备资源的保护，坚持政府主导、社会参与、分级保护、原地保护、科学管护的原则。
-/

/- 古树名木及古树后备资源的保护原则。保护工作应体现条文列举的五项原则。 -/
def meetsTreeProtectionPrinciples
    (governmentLed publicParticipation graded inPlace scientific : Bool) : Bool :=
  governmentLed && publicParticipation && graded && inPlace && scientific

theorem missingInPlaceProtectionFails (g p l s : Bool) :
    meetsTreeProtectionPrinciples g p l false s = false := by
  cases g <;> cases p <;> cases l <;> rfl

example : meetsTreeProtectionPrinciples true true true true true = true := rfl
example : meetsTreeProtectionPrinciples true true true false true = false := rfl

/- 原文
第十一条　县（市、区）人民政府古树名木主管部门应当根据每株古树名木的立地条件和生长现状，制定可行性保护方案，根据差异性保护需要为古树名木设置固定支撑架、防护围栏、排水沟渠等保护设施以及必要的安全警示标识；发现古树名木遭受损伤、病虫害或者出现明显的生长衰弱、濒危症状的，应当及时救治。
-/

/- 县级主管部门对单株古树名木拟定保护方案。方案依据涵盖立地条件及生长现状。 -/
def coversPlanFactors (siteConditions currentGrowth : Bool) : Bool :=
  siteConditions && currentGrowth

theorem siteConditionsAloneInsufficient :
    coversPlanFactors true false = false := rfl

example : coversPlanFactors true true = true := rfl
example : coversPlanFactors false true = false := rfl

end LocalLaw.«山东省».«聊城市».«聊城市古树名木保护条例»
