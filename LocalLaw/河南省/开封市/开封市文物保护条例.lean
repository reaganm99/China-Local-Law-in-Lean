import Std

/- 《开封市文物保护条例》
开封市人民代表大会常务委员会 · 索引公布日 2018-10-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
-/

namespace LocalLaw.«河南省».«开封市».«开封市文物保护条例»

/- 原文
第十四条　市、县（区）人民政府及其行政主管部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政主管部门的意见:
（一）组织编制城乡规划、土地利用规划;
（二）确定旧城区、棚户区改建范围;
（三）征收国有土地上的房屋;
（四）进行土地储备、出让；
（五）法律法规规定的其他情况。
-/

/- 涉及不可移动文物的指定行政职责。编制规划、确定改建范围、征收房屋、储备出让土地或其他法定情况，涉及不可移动文物时须征询同级文物部门 -/
def relicConsultationRequired
    (involvesImmovableRelic planning redevelopment expropriation landTransaction
      otherStatutoryCase : Bool) : Bool :=
  involvesImmovableRelic &&
    (planning || redevelopment || expropriation || landTransaction || otherStatutoryCase)

theorem redevelopment_scope_requires_relic_consultation :
    relicConsultationRequired true false true false false false = true := by decide

example : relicConsultationRequired true false false false true false = true := by decide
example : relicConsultationRequired false true true true true true = false := by decide

/- 原文
第二十三条　禁止国有博物馆、图书馆、纪念馆、陈列馆、文化馆、文物保护管理所等文物收藏单位将馆藏文物赠与、出租或者出售给其他单位和个人。
-/

/- 国有文物收藏单位处分馆藏文物。禁止向其他单位和个人赠与、出租或者出售馆藏文物 -/
def collectionDispositionProhibited
    (stateOwnedCollectingInstitution collectionItem outsideRecipient gift lease sale : Bool) :
    Bool :=
  stateOwnedCollectingInstitution && collectionItem && outsideRecipient && (gift || lease || sale)

theorem state_collection_lease_is_prohibited :
    collectionDispositionProhibited true true true false true false = true := by decide

example : collectionDispositionProhibited true true true true false false = true := by decide
example : collectionDispositionProhibited true false true false true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市文物保护条例»
