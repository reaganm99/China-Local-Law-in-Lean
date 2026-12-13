import Std

/- 《长春高新技术产业开发区条例》
长春市人民代表大会常务委员会 · 索引公布日 2003-08-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
-/

namespace LocalLaw.«吉林省».«长春市».«长春高新技术产业开发区条例»

/- 原文
第四十四条　高新区管委会负责高新区内国有土地使用权出让、划拨、登记的前期工作，以及国土资源监督检查和行政处罚工作。
-/

/- 全文。管委会负责辖区国有土地出让划拨登记前期工作及监管行政处罚。 -/
def developmentZoneLandAuthority44 (managementCommittee withinZone allocationPreparation conveyancePreparation registrationPreparation oversight punishment : Bool) : Bool := managementCommittee && withinZone && (allocationPreparation || conveyancePreparation || registrationPreparation || oversight || punishment)
theorem developmentZoneLandAuthority44Positive : developmentZoneLandAuthority44 true true false false false true false = true := rfl
example : developmentZoneLandAuthority44 true true false false false true false = true := rfl
example : developmentZoneLandAuthority44 true false false false false true false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春高新技术产业开发区条例»
