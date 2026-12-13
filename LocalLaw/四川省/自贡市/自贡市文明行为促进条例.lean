import Std

/- 《自贡市文明行为促进条例》
自贡市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市文明行为促进条例»

/- 原文
第十五条　鼓励和引导村（居）民委员会美化人居环境、繁荣乡村文化、提升文明程度：
（一）开展城乡环境综合整治，推进农村改厕，治理污水，垃圾分类治理，保护自然、历史、人文风貌；
（二）制定完善村规民约、居民公约，将喜事新办、丧事简办、文明祭祀、弘扬孝道、尊老爱幼、扶残助残、邻里互助等内容纳入村规民约、居民公约；
（三）建立监督执行机制，鼓励成立村（居）民议事会、道德评议会、红白理事会等组织；
（四）推进家庭文明建设，培育孝老爱亲、男女平等、夫妻和睦、勤俭持家的良好家风；
（五）设置文明宣传专栏，组建城乡本土特色文化队伍，选树当代新乡贤。
-/

/- 鼓励村（居）民委员会制定完善公约的事项。本款第（二）项明确列举文明祭祀、尊老爱幼和邻里互助等纳入村规民约或居民公约的内容。 -/
inductive CovenantTopic where
  | newWeddingCustoms | simpleFunerals | civilMemorials | filialPiety
  | careForOldAndYoung | disabilitySupport | neighborlyAid | other

def explicitlyListedCovenantTopic : CovenantTopic → Bool
  | .other => false
  | _ => true

theorem neighborlyAidExplicitlyListed :
    explicitlyListedCovenantTopic .neighborlyAid = true := by decide

example : explicitlyListedCovenantTopic .civilMemorials = true := by decide
example : explicitlyListedCovenantTopic .other = false := by decide

/- 原文
第三十五条　在道路上的免费停车泊位持续停放机动车超过三十日，由公安机关交通管理部门责令其驶离；经三十日后仍不驶离的，公安机关交通管理部门将机动车拖移至指定地点，并对其所涉及的交通违法行为依法予以处罚。
-/

/- 超过三十日停车与责令驶离后的拖移。道路免费泊位持续停放机动车超过三十日，公安交管部门责令驶离。责令后经三十日仍未驶离的，拖移至指定地点。 -/
def departureOrderDue (freeRoadSpace : Bool) (parkingDays : Nat) : Bool :=
  freeRoadSpace && decide (30 < parkingDays)

def relocationDue (orderedToLeave stillParked : Bool) (daysSinceOrder : Nat) : Bool :=
  orderedToLeave && stillParked && decide (30 ≤ daysSinceOrder)

theorem exactlyThirtyDaysDoesNotTriggerOrder (freeRoadSpace : Bool) :
    departureOrderDue freeRoadSpace 30 = false := by
  cases freeRoadSpace <;> decide

example : departureOrderDue true 31 = true := by decide
example : departureOrderDue false 31 = false := by decide
example : relocationDue true true 30 = true := by decide
example : relocationDue true true 29 = false := by decide

end LocalLaw.«四川省».«自贡市».«自贡市文明行为促进条例»
