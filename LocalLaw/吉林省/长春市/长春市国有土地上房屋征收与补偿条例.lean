import Std

/- 《长春市国有土地上房屋征收与补偿条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-06-03，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市国有土地上房屋征收与补偿条例»

/- 原文
第十九条　在依法拆除被征收房屋的过程中，供水、供电、供气、供热、排水、通信、有线电视等有关单位依法予以配合。
-/

/- 全文。依法拆除被征收房屋中有关公用服务单位依法配合。 -/
def utilityDemolitionCooperation19 (lawfulDemolition expropriatedHouse relevantUtility : Bool) : Bool := lawfulDemolition && expropriatedHouse && relevantUtility
theorem utilityDemolitionCooperation19Positive : utilityDemolitionCooperation19 true true true = true := rfl
example : utilityDemolitionCooperation19 true true true = true := rfl
example : utilityDemolitionCooperation19 false true true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市国有土地上房屋征收与补偿条例»
